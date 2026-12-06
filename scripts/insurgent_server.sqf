// ============================================================================
// Gelismis Gerilla / Orgut & Sivil Yaptirim Sunucu Altyapisi (v10)
// ============================================================================

if (!isServer) exitWith {};

// Sivil yaptirim / ceza uygulama
fnc_srvApplyCivilianSanction = {
    params ["_sanctionType", "_civ", "_commander"];
    if (isNull _civ || {!alive _civ}) exitWith {};

    private _cName = name _civ;

    switch (_sanctionType) do {
        case "TAX": {
            [format ["[ASAYIS / VERGI] %1 adli sivilden bolge vergisi/harac ($350) tahsil edildi.", _cName]] remoteExec ["systemChat", 0];
        };
        case "DETAIN": {
            _civ setCaptive true;
            _civ disableAI "MOVE";
            _civ switchMove "AmovPercMstpSnonWnonDnon_Ease";
            [format ["[GOZALTI] %1 adli sivil elleri baglanarak meydanda diz cokturuldu.", _cName]] remoteExec ["systemChat", 0];
        };
        case "SHAME": {
            _civ setCaptive true;
            _civ disableAI "MOVE";
            _civ switchMove "AmovPercMstpSsurWnonDnon";
            private _sign = createVehicle ["Land_Noticeboard_F", _civ getPos [1.2, getDir _civ], [], 0, "CAN_COLLIDE"];
            _sign setDir (getDir _civ);
            [format ["[TESHIR & UYARI] %1 adli sahis kural ihlali nedeniyle sokak ortasinda ibret icin bekletiliyor.", _cName]] remoteExec ["systemChat", 0];
        };
        case "EXILE": {
            _civ setCaptive false;
            _civ enableAI "MOVE";
            _civ switchMove "";
            private _awayPos = _civ getPos [900, random 360];
            _civ doMove _awayPos;
            _civ setSpeedMode "FULL";
            [format ["[SURGUN] %1 adli sivil kasabadan sinir disi edildi ve bolgeyi terk ediyor.", _cName]] remoteExec ["systemChat", 0];
        };
        case "PUNISH_BEAT": {
            _civ setCaptive true;
            _civ switchMove "AinjPpneMstpSnonWnonDnon";
            _civ setDamage ((damage _civ + 0.35) min 0.75);
            [format ["[MEYDAN CEZASI] %1 adli sahsa bolge kurallarini ihlal ettigi icin meydan cezasi uygulandi.", _cName]] remoteExec ["systemChat", 0];
            [_civ] spawn {
                params ["_u"];
                sleep 12;
                if (!isNull _u && {alive _u}) then {
                    _u switchMove "AmovPercMstpSsurWnonDnon";
                };
            };
        };
        case "EXECUTE": {
            _civ setCaptive true;
            _civ disableAI "MOVE";
            _civ switchMove "AmovPercMstpSsurWnonDnon";
            [format ["[INFAZ KARARI] %1 adli sahis ajanlik ve ihanet sucundan meydanda kursuna diziliyor!", _cName]] remoteExec ["systemChat", 0];
            [_civ, _commander] spawn {
                params ["_targetCiv", "_cmd"];
                sleep 2.5;
                if (!isNull _targetCiv && {alive _targetCiv}) then {
                    // Yakinda milis varsa ates etsin, yoksa infaz gerceklessin
                    private _guards = (nearestObjects [_targetCiv, ["Man"], 25]) select { alive _x && side _x != civilian && !isPlayer _x };
                    if (count _guards > 0) then {
                        (_guards select 0) doTarget _targetCiv;
                        (_guards select 0) fire (currentWeapon (_guards select 0));
                    };
                    sleep 0.6;
                    if (alive _targetCiv) then { _targetCiv setDamage 1; };
                };
            };
        };
    };
};

// Gerilla Taktiksel Operasyonlari (Yol Kontrol Noktasi, EYP, VBIED, Kalabalik)
fnc_srvExecuteInsurgentOp = {
    params ["_opType", "_pos", "_dir", "_commander"];
    private _grp = group _commander;

    switch (_opType) do {
        case "CHECKPOINT": {
            private _b1 = createVehicle ["Land_BagFence_Long_F", _pos getPos [4, _dir - 35], [], 0, "CAN_COLLIDE"];
            _b1 setDir _dir;
            private _b2 = createVehicle ["Land_BagFence_Long_F", _pos getPos [4, _dir + 35], [], 0, "CAN_COLLIDE"];
            _b2 setDir _dir;
            private _bar = createVehicle ["RoadBarrier_F", _pos getPos [5, _dir], [], 0, "CAN_COLLIDE"];
            _bar setDir _dir;

            for "_i" from 1 to 4 do {
                private _cls = ["RIFLEMAN"] call fnc_srvResolveSaharaMilitiaClass;
                private _u = _grp createUnit [_cls, _pos getPos [3 + _i, _dir + 90], [], 2, "FORM"];
                [_u] joinSilent _grp;
                [_u, 3.0, format ["Kontrol Noktasi Milisi #%1 (300 HP)", _i]] call fnc_srvEquipTalibanMilitia;
            };
            ["Yol kontrol noktasi ve 4 Sahara milisi mevzilendi!"] remoteExec ["hint", _commander];
        };
        case "IED_PLANT": {
            private _iedCls = if (isClass (configFile >> "CfgVehicles" >> "IEDLandBig_F")) then { "IEDLandBig_F" } else { "DemoCharge_Remote_Ammo_Scripted" };
            private _ied = createVehicle [_iedCls, _pos, [], 0, "CAN_COLLIDE"];
            _ied setVariable ["INS_PlantedIED", true, true];
            ["Yola uzaktan kumandali EYP (IED) gizlendi! [Num 4] menusunden patlatabilirsiniz."] remoteExec ["hint", _commander];
        };
        case "IED_DETONATE": {
            private _count = 0;
            {
                if (_x getVariable ["INS_PlantedIED", false]) then {
                    private _p = getPosATL _x;
                    deleteVehicle _x;
                    createVehicle ["Bo_GBU12_LGB", _p, [], 0, "CAN_COLLIDE"];
                    _count = _count + 1;
                };
            } forEach allMissionObjects "All";
            [format ["%1 adet doseli EYP uzaktan kumanda ile patlatildi!", _count]] remoteExec ["hint", _commander];
        };
        case "VBIED_SPAWN": {
            private _vCls = if (isClass (configFile >> "CfgVehicles" >> "C_Offroad_01_F")) then { "C_Offroad_01_F" } else { "B_G_Offroad_01_F" };
            private _veh = createVehicle [_vCls, _pos getPos [6, _dir], [], 0, "NONE"];
            _veh setDir _dir;
            _veh setVariable ["INS_IsVBIED", true, true];
            [_veh] remoteExec ["fnc_cltAddVbiedAction", 0, true];
            ["Bomba yuklu arac (VBIED) hazirlandi! Araca binip hedefe surun ve patlatma aksiyonunu kullanin."] remoteExec ["hint", _commander];
        };
        case "GATHER_CROWD": {
            private _civGrp = createGroup [civilian, true];
            private _civPool = ["C_Takistani_01_A_lxWS", "C_Takistani_02_A_lxWS", "C_Takistani_03_A_lxWS", "C_man_1", "C_man_polo_2_F"];
            for "_i" from 1 to 6 do {
                private _cPos = _pos getPos [6 + random 6, (_i * 55)];
                private _cls = "C_man_1";
                { if (isClass (configFile >> "CfgVehicles" >> _x)) exitWith { _cls = _x; }; } forEach _civPool;
                private _c = _civGrp createUnit [_cls, _cPos, [], 1, "FORM"];
                _c doWatch _commander;
                _c disableAI "PATH";
            };
            ["Meydana 6 kisilik sivil kalabalik toplandi! [Num 4] menusunden sivil yaptirimlarini uygulayabilirsiniz."] remoteExec ["hint", _commander];
        };
        case "CURFEW_ANNOUNCE": {
            ["[ORGUT ANONSU - HOPARLOR] Dikkat! Bolgede sokaga cikma yasagi ilan edilmistir. Tum siviller evlerine cekilsin, uymayanlar cezalandirilacaktir!"] remoteExec ["systemChat", 0];
            {
                if (side _x == civilian && {!isPlayer _x} && {(_x distance _pos) < 300}) then {
                    _x enableAI "PATH";
                    _x doMove (_x getPos [120, random 360]);
                    _x setSpeedMode "FULL";
                };
            } forEach allUnits;
        };
    };
};
