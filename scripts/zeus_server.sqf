// ============================================================================
// Tam Yetkili & Cokmesiz Zeus Yonetim Sistemi (Sunucu)
// - Hem resmi Arma 3 Zeus (Curator) arayuzunu tek tusla acar/atar, hem de
//   hizli birim/arac spawn, hava destegi, temizlik ve kontrol araclarini yonetir.
// ============================================================================

if (!isServer) exitWith {};

ZEUS_CuratorModules = createHashMap;

// Zeus'a sadece AGDA KAYITLI nesneler verilir. createVehicleLocal ile olusturulan yerel nesneler
// (ACE arsenal yardimci helipad'i vb.) netId "0:0" dondurur; bunlar curator'a eklenince RPT'de
// "Ref to nonnetwork object ... Land_HelipadEmpty_F" satirlari her ~8 sn'de bir tekrar yaziliyordu.
fnc_srvZeusEditableObjects = {
    (allMissionObjects "All") select { !isNull _x && {(netId _x) != "0:0"} }
};

// Oyuncuya tam yetkili Curator (Zeus) modulu ata ve arayuzu acmasini sagla
fnc_srvAssignZeusToPlayer = {
    params ["_caller", ["_openInterface", true]];
    if (isNull _caller || {!isPlayer _caller}) exitWith {};

    private _uid = getPlayerUID _caller;
    if (_uid == "") then { _uid = name _caller; };

    private _curator = ZEUS_CuratorModules getOrDefault [_uid, objNull];
    if (isNull _curator) then {
        private _logicGrp = createGroup [sideLogic, true];
        _curator = _logicGrp createUnit ["ModuleCurator_F", [0, 0, 0], [], 0, "NONE"];
        _curator setVariable ["Addons", 3, true];
        _curator setVariable ["Owner", _uid, true];
        _curator setVariable ["Forced", 0, true];
        _curator setVariable ["Name", format ["Zeus_%1", name _caller], true];
        _curator setVariable ["showNotification", false, true];

        // Tum addonlari Zeus'a ac
        private _allAddons = [];
        private _cfgPatches = configFile >> "CfgPatches";
        for "_i" from 0 to (count _cfgPatches - 1) do {
            private _entry = _cfgPatches select _i;
            if (isClass _entry) then {
                _allAddons pushBack (configName _entry);
            };
        };
        _curator addCuratorAddons _allAddons;

        // Haritadaki mevcut tum objeleri Zeus duzenlemesine ac
        _curator addCuratorEditableObjects [[] call fnc_srvZeusEditableObjects, true];

        // Sinirsiz puan & hizli duzenleme
        _curator setCuratorCoef ["place", 0];
        _curator setCuratorCoef ["edit", 0];
        _curator setCuratorCoef ["delete", 0];
        _curator setCuratorCoef ["destroy", 0];
        _curator setCuratorCoef ["group", 0];
        _curator setCuratorCoef ["synchronize", 0];

        ZEUS_CuratorModules set [_uid, _curator];
    };

    // Mevcut atamayi sifirlayip yeniden bagla (JIP/Respawn sonrasi garanti)
    unassignCurator _curator;
    _caller assignCurator _curator;
    _curator addCuratorEditableObjects [[] call fnc_srvZeusEditableObjects, true];

    if (_openInterface) then {
        [_curator] remoteExec ["fnc_cltOpenZeusCamera", _caller];
    } else {
        ["[ZEUS] Tam yetkili Zeus modulu karakterinize atandi! [Y] tusu veya [Num 0] Zeus Menusunden acabilirsiniz."] remoteExec ["hint", _caller];
    };
};

// Zeus Hizli Aksiyonlari (Konuma Dusman/Dost Manga, Arac, Hava Saldirisi, Temizlik)
fnc_srvZeusQuickAction = {
    params ["_actionType", "_pos", "_caller", ["_extraParam", ""]];
    if (isNull _caller) exitWith {};
    if (count _pos < 2) then { _pos = getPosATL _caller; };
    _pos set [2, 0];

    switch (_actionType) do {
        case "SPAWN_OPFOR_SQUAD": {
            private _grp = createGroup [east, true];
            private _pool = ["O_Tura_deserter_lxWS", "O_Tura_watcher_lxWS", "O_Tura_HeavyGunner_lxWS", "O_SFIA_soldier_lxWS", "O_SFIA_Soldier_AR_lxWS"] select { isClass (configFile >> "CfgVehicles" >> _x) };
            if (count _pool == 0) then { _pool = ["O_G_Soldier_SL_F", "O_G_Soldier_F", "O_G_Soldier_AR_F", "O_G_Soldier_LAT_F"]; };
            for "_i" from 1 to 6 do {
                private _u = _grp createUnit [selectRandom _pool, _pos, [], 6, "FORM"];
                if (!isNull _u) then { _u setSkill 0.45; };
            };
            private _wp = _grp addWaypoint [_pos, 30];
            _wp setWaypointType "SAD";
            _wp setWaypointBehaviour "AWARE";
            { _x addCuratorEditableObjects [units _grp, true]; } forEach allCurators;
            ["[ZEUS] Secili konuma 6 kisilik OPFOR mangasi indirildi!"] remoteExec ["hint", _caller];
        };

        case "SPAWN_BLUFOR_SQUAD": {
            private _grp = createGroup [west, true];
            private _pool = ["B_ION_Soldier_lxWS", "B_ION_Soldier_AR_lxWS", "B_ION_Soldier_GL_lxWS", "B_ION_Soldier_LAT_lxWS"] select { isClass (configFile >> "CfgVehicles" >> _x) };
            if (count _pool == 0) then { _pool = ["B_Soldier_SL_F", "B_Soldier_F", "B_Soldier_AR_F", "B_Soldier_LAT_F"]; };
            for "_i" from 1 to 6 do {
                private _u = _grp createUnit [selectRandom _pool, _pos, [], 6, "FORM"];
                if (!isNull _u) then { _u setSkill 0.50; };
            };
            private _wp = _grp addWaypoint [_pos, 30];
            _wp setWaypointType "SAD";
            _wp setWaypointBehaviour "AWARE";
            { _x addCuratorEditableObjects [units _grp, true]; } forEach allCurators;
            ["[ZEUS] Secili konuma 6 kisilik BLUFOR (ABD) mangasi indirildi!"] remoteExec ["hint", _caller];
        };

        case "SPAWN_OPFOR_ARMOR": {
            private _vCls = if (isClass (configFile >> "CfgVehicles" >> "O_Tura_Offroad_armor_armed_lxWS")) then { "O_Tura_Offroad_armor_armed_lxWS" } else { "O_G_Offroad_01_armed_F" };
            private _veh = createVehicle [_vCls, _pos, [], 0, "NONE"];
            if (!isNull _veh) then {
                createVehicleCrew _veh;
                { _x addCuratorEditableObjects [[_veh] + (crew _veh), true]; } forEach allCurators;
            };
            ["[ZEUS] Secili konuma silahli OPFOR araci indirildi!"] remoteExec ["hint", _caller];
        };

        case "SPAWN_BLUFOR_ARMOR": {
            private _vCls = if (isClass (configFile >> "CfgVehicles" >> "B_MRAP_01_hmg_F")) then { "B_MRAP_01_hmg_F" } else { "B_LSV_01_armed_F" };
            private _veh = createVehicle [_vCls, _pos, [], 0, "NONE"];
            if (!isNull _veh) then {
                createVehicleCrew _veh;
                { _x addCuratorEditableObjects [[_veh] + (crew _veh), true]; } forEach allCurators;
            };
            ["[ZEUS] Secili konuma zirhli BLUFOR (ABD) araci indirildi!"] remoteExec ["hint", _caller];
        };

        case "ZEUS_AIRSTRIKE": {
            [_pos, _caller] call fnc_srvCallAirStrike;
        };

        case "CLEAR_AREA_ENEMIES": {
            private _cnt = 0;
            {
                if (!isPlayer _x && {(_x distance2D _pos) <= 250}) then {
                    deleteVehicle _x;
                    _cnt = _cnt + 1;
                };
            } forEach allUnits;
            [format ["[ZEUS] Secili bolgedeki (250m) %1 adet AI birim temizlendi.", _cnt]] remoteExec ["hint", _caller];
        };

        case "SET_TIME_DAY": {
            setDate [2026, 6, 15, 12, 0];
            ["[ZEUS] Hava saati oglen 12:00 olarak ayarlandi."] remoteExec ["hint", _caller];
        };

        case "SET_TIME_NIGHT": {
            setDate [2026, 6, 15, 23, 30];
            ["[ZEUS] Hava saati gece 23:30 olarak ayarlandi."] remoteExec ["hint", _caller];
        };
    };
};

// Yeni olusturulan birimleri periyodik olarak tum Zeus modullerine tanit
// (eskiden her 8 sn'de tum nesneler tekrar tekrar gonderiliyordu -> gereksiz CPU / ag yuku + RPT spam'i)
[] spawn {
    while {true} do {
        sleep 15;
        if (count allCurators > 0) then {
            private _objs = [] call fnc_srvZeusEditableObjects;
            {
                private _new = _objs - (curatorEditableObjects _x);
                if (count _new > 0) then {
                    _x addCuratorEditableObjects [_new, true];
                };
            } forEach allCurators;
        };
    };
};
