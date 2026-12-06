// ============================================================================
// Sefrou-Ramal Dinamik ABD (BLUFOR) & OPFOR Devriyeleri, Catisma Noktalari & OPFOR Yardim Kuvveti (Sunucu)
// - Mission.sqm gerektirmez; tamamen script tabanli ve FPS dostu (performans limitli) calisir.
// ============================================================================

if (!isServer) exitWith {};

WAR_ActiveSkirmishes = [];
publicVariable "WAR_ActiveSkirmishes";
WAR_SkirmishCounter = 0;

WAR_UsPatrolGroups = [];
WAR_OpforPatrolGroups = [];

// Western Sahara DLC ABD / BLUFOR Birlik Havuzu (Fallback korumali)
WAR_UsInfPool = [
    "B_ION_Soldier_lxWS",
    "B_ION_Soldier_AR_lxWS",
    "B_ION_Soldier_GL_lxWS",
    "B_ION_Soldier_LAT_lxWS",
    "B_ION_marksman_lxWS",
    "B_ION_medic_lxWS",
    "B_Soldier_SL_F",
    "B_Soldier_F",
    "B_Soldier_AR_F",
    "B_Soldier_LAT_F"
] select { isClass (configFile >> "CfgVehicles" >> _x) };
if (count WAR_UsInfPool == 0) then { WAR_UsInfPool = ["B_Soldier_SL_F", "B_Soldier_F", "B_Soldier_AR_F", "B_Soldier_LAT_F"]; };

// Western Sahara DLC OPFOR (Tura / SFIA) Birlik Havuzu
WAR_OpforInfPool = [
    "O_Tura_deserter_lxWS",
    "O_Tura_watcher_lxWS",
    "O_Tura_scout_lxWS",
    "O_Tura_enforcer_lxWS",
    "O_Tura_HeavyGunner_lxWS",
    "O_SFIA_soldier_lxWS",
    "O_SFIA_Soldier_AR_lxWS",
    "O_SFIA_soldier_at_lxWS"
] select { isClass (configFile >> "CfgVehicles" >> _x) };
if (count WAR_OpforInfPool == 0) then { WAR_OpforInfPool = ["O_G_Soldier_SL_F", "O_G_Soldier_F", "O_G_Soldier_AR_F", "O_G_Soldier_LAT_F"]; };

// Meskun mahal veya yol uzerinde guvenli devriye noktasi bul
fnc_warPickUrbanOrRoadPos = {
    params ["_refPos", ["_minDist", 350], ["_maxDist", 1600]];
    private _locs = nearestLocations [_refPos, ["NameCityCapital", "NameCity", "NameVillage", "NameLocal"], _maxDist];
    private _validLocs = _locs select {
        private _lp = locationPosition _x;
        (_lp distance2D _refPos) >= _minDist
    };

    private _targetPos = [];
    if (count _validLocs > 0) then {
        _targetPos = locationPosition (selectRandom _validLocs);
    } else {
        _targetPos = _refPos getPos [_minDist + random (_maxDist - _minDist), random 360];
    };
    _targetPos set [2, 0];

    private _safe = [_targetPos, 0, 90, 3, 0, 0.5, 0] call BIS_fnc_findSafePos;
    if (count _safe < 2) then { _safe = _targetPos; };
    _safe set [2, 0];
    _safe
};

// Tek bir rastgele ABD (BLUFOR) devriye mangasi olustur (4-5 asker, FPS dostu)
fnc_warSpawnRandomUsPatrol = {
    params ["_refPos"];
    private _spawnPos = [_refPos, 350, 1500] call fnc_warPickUrbanOrRoadPos;
    private _grp = createGroup [west, true];
    _grp enableDynamicSimulation true;

    private _size = 4 + floor (random 2);
    for "_i" from 1 to _size do {
        private _u = _grp createUnit [selectRandom WAR_UsInfPool, _spawnPos, [], 6, "FORM"];
        _u setSkill 0.55;
    };

    // Meskun mahaller arasi devriye rotasi
    for "_w" from 1 to 3 do {
        private _wpPos = [_spawnPos, 200, 900] call fnc_warPickUrbanOrRoadPos;
        private _wp = _grp addWaypoint [_wpPos, 15];
        _wp setWaypointType "MOVE";
        _wp setWaypointBehaviour "AWARE";
        _wp setWaypointSpeed "LIMITED";
    };
    private _wpCycle = _grp addWaypoint [_spawnPos, 15];
    _wpCycle setWaypointType "CYCLE";

    WAR_UsPatrolGroups pushBack _grp;
    _grp
};

// Tek bir rastgele OPFOR devriye mangasi olustur (4-5 asker, FPS dostu)
fnc_warSpawnRandomOpforPatrol = {
    params ["_refPos"];
    private _spawnPos = [_refPos, 350, 1500] call fnc_warPickUrbanOrRoadPos;
    private _grp = createGroup [east, true];
    _grp enableDynamicSimulation true;

    private _size = 4 + floor (random 2);
    for "_i" from 1 to _size do {
        private _u = _grp createUnit [selectRandom WAR_OpforInfPool, _spawnPos, [], 6, "FORM"];
        _u setSkill 0.55;
    };

    for "_w" from 1 to 3 do {
        private _wpPos = [_spawnPos, 200, 900] call fnc_warPickUrbanOrRoadPos;
        private _wp = _grp addWaypoint [_wpPos, 15];
        _wp setWaypointType "MOVE";
        _wp setWaypointBehaviour "AWARE";
        _wp setWaypointSpeed "LIMITED";
    };
    private _wpCycle = _grp addWaypoint [_spawnPos, 15];
    _wpCycle setWaypointType "CYCLE";

    WAR_OpforPatrolGroups pushBack _grp;
    _grp
};

// ABD ve OPFOR Birliklerinin Meskun Mahalde Rastgele Catisma Noktasi Olustur (Oyunu kastirmaz: 6 ABD vs 6 OPFOR)
fnc_warStartRandomSkirmish = {
    params [["_caller", objNull]];

    // En fazla 2 aktif catisma noktasi izin ver (FPS koruma kilidi)
    WAR_ActiveSkirmishes = WAR_ActiveSkirmishes select {
        _x params ["_sId", "_sTitle", "_sPos", "_uGrp", "_oGrp", "_mkr"];
        private _uAlive = { alive _x } count (units _uGrp);
        private _oAlive = { alive _x } count (units _oGrp);
        if (_uAlive == 0 || _oAlive == 0) then {
            deleteMarker _mkr;
            false
        } else {
            true
        };
    };

    if (count WAR_ActiveSkirmishes >= 2) exitWith {
        publicVariable "WAR_ActiveSkirmishes";
        if (!isNull _caller) then {
            ["Haritada zaten 2 aktif ABD-OPFOR catisma cephesi var! FPS korumasi icin once mevcut cephelere destege gidin."] remoteExec ["hint", _caller];
        };
    };

    private _refPos = if (!isNull _caller) then { getPosATL _caller } else { [worldSize / 2, worldSize / 2, 0] };
    private _clashPos = [_refPos, 400, 1400] call fnc_warPickUrbanOrRoadPos;

    private _locs = nearestLocations [_clashPos, ["NameCityCapital", "NameCity", "NameVillage", "NameLocal"], 600];
    private _townName = if (count _locs > 0 && {text (_locs select 0) != ""}) then { text (_locs select 0) } else { format ["Grid %1", mapGridPosition _clashPos] };

    WAR_SkirmishCounter = WAR_SkirmishCounter + 1;
    private _sId = format ["CEPHE_%1", WAR_SkirmishCounter];
    private _sTitle = format ["%1 Meskun Mahal Catismasi", _townName];

    private _usPos = [_clashPos getPos [95, 0], 0, 35, 2, 0, 0.5, 0] call BIS_fnc_findSafePos;
    private _opPos = [_clashPos getPos [95, 180], 0, 35, 2, 0, 0.5, 0] call BIS_fnc_findSafePos;
    if (count _usPos < 2) then { _usPos = _clashPos getPos [95, 0]; };
    if (count _opPos < 2) then { _opPos = _clashPos getPos [95, 180]; };

    private _uGrp = createGroup [west, true];
    private _oGrp = createGroup [east, true];

    // 6 ABD Askeri vs 6 OPFOR Askeri (Dengeli ve akici FPS catismasi)
    for "_i" from 1 to 6 do {
        private _uu = _uGrp createUnit [selectRandom WAR_UsInfPool, _usPos, [], 8, "FORM"];
        _uu setSkill 0.55;
        private _ou = _oGrp createUnit [selectRandom WAR_OpforInfPool, _opPos, [], 8, "FORM"];
        _ou setSkill 0.55;
    };

    private _wpU = _uGrp addWaypoint [_clashPos, 15];
    _wpU setWaypointType "SAD";
    _wpU setWaypointBehaviour "COMBAT";
    _wpU setWaypointSpeed "NORMAL";

    private _wpO = _oGrp addWaypoint [_clashPos, 15];
    _wpO setWaypointType "SAD";
    _wpO setWaypointBehaviour "COMBAT";
    _wpO setWaypointSpeed "NORMAL";

    private _mkrName = format ["WAR_SkirmishMkr_%1", WAR_SkirmishCounter];
    private _mkr = createMarker [_mkrName, _clashPos];
    _mkr setMarkerType "mil_warning";
    _mkr setMarkerColor "ColorOrange";
    _mkr setMarkerText format ["CATISMA CEPHESI: %1 (OPFOR Destek Bekliyor)", _townName];

    WAR_ActiveSkirmishes pushBack [_sId, _sTitle, _clashPos, _uGrp, _oGrp, _mkrName];
    publicVariable "WAR_ActiveSkirmishes";

    [format ["[CEPHE HABERI] %1 bolgesinde ABD devriyesi ile OPFOR birlikleri catismaya girdi! [Num 6] panelinden yardim kuvveti gonderebilir veya destege gidebilirsiniz.", _townName]] remoteExec ["systemChat", 0];

    // Catisma sonuc takip dongusu
    [_sId, _sTitle, _clashPos, _uGrp, _oGrp, _mkrName] spawn {
        params ["_id", "_title", "_pos", "_ug", "_og", "_mName"];
        while {true} do {
            sleep 5;
            private _uCnt = { alive _x } count (units _ug);
            private _oCnt = { alive _x } count (units _og);
            if (_uCnt == 0 || _oCnt == 0) exitWith {
                if (_uCnt == 0) then {
                    _mName setMarkerColor "ColorOPFOR";
                    _mName setMarkerText format ["OPFOR KAZANDI: %1", _title];
                    // Yakindaki oyunculara destek odulu ver
                    {
                        if ((_x distance2D _pos) < 350 && {side group _x == east || side group _x == independent}) then {
                            private _curM = _x getVariable ["RP_Money", 2500];
                            _x setVariable ["RP_Money", _curM + 1500, true];
                            [format ["[CEPHE ZAFERI] %1 bolgesinde OPFOR takimina verdiginiz destek basarili oldu! Odul: +$1500", _title]] remoteExec ["hint", _x];
                        };
                    } forEach allPlayers;
                    [format ["[CEPHE SONUCU] %1 catismasini OPFOR birlikleri kazandi!", _title]] remoteExec ["systemChat", 0];
                } else {
                    _mName setMarkerColor "ColorBLUFOR";
                    _mName setMarkerText format ["ABD KAZANDI: %1", _title];
                    [format ["[CEPHE SONUCU] %1 catismasinda OPFOR birligi yenildi!", _title]] remoteExec ["systemChat", 0];
                };
                sleep 25;
                deleteMarker _mName;
                WAR_ActiveSkirmishes = WAR_ActiveSkirmishes select { (_x select 0) != _id };
                publicVariable "WAR_ActiveSkirmishes";
            };
        };
    };
};

// Oyuncu kendi OPFOR takimina yardim kuvveti / takviye mangasi gonderir veya yanina alir
fnc_srvSendOpforReinforcements = {
    params ["_mode", "_targetPos", "_caller"];
    if (isNull _caller) exitWith {};
    // Gecersiz hedef: fonksiyondan cik (else blogu icindeki exitWith sadece o blogdan cikardi)
    if (_mode != "PLAYER_SQUAD" && {count _targetPos < 2}) exitWith {};

    private _spawnPos = [];
    if (_mode == "PLAYER_SQUAD") then {
        _spawnPos = (getPosATL _caller) getPos [12, (getDir _caller) + 180];
    } else {
        _spawnPos = [_targetPos getPos [140, random 360], 0, 40, 2, 0, 0.5, 0] call BIS_fnc_findSafePos;
        if (count _spawnPos < 2) then { _spawnPos = _targetPos getPos [140, random 360]; };
    };
    _spawnPos set [2, 0];

    if (_mode == "PLAYER_SQUAD") then {
        private _grp = group _caller;
        if ((count units _grp) >= 14) exitWith {
            ["Grubunuzda zaten 14 asker var (FPS korumasi). Once mevcut ekibinizle ilerleyin."] remoteExec ["hint", _caller];
        };
        for "_i" from 1 to 4 do {
            private _u = _grp createUnit [selectRandom WAR_OpforInfPool, _spawnPos, [], 4, "FORM"];
            [_u] joinSilent _grp;
            _u setSkill 0.60;
        };
        ["4 kisilik OPFOR Yardim Kuvveti mangasi emrinize verildi ve yaniniza intikal etti!"] remoteExec ["hint", _caller];
    } else {
        private _rGrp = createGroup [east, true];
        for "_i" from 1 to 5 do {
            private _u = _rGrp createUnit [selectRandom WAR_OpforInfPool, _spawnPos, [], 6, "FORM"];
            _u setSkill 0.60;
        };
        private _wp = _rGrp addWaypoint [_targetPos, 15];
        _wp setWaypointType "SAD";
        _wp setWaypointBehaviour "COMBAT";
        _wp setWaypointSpeed "FULL";

        WAR_OpforPatrolGroups pushBack _rGrp;
        ["5 kisilik OPFOR Takviye Kuvveti secili catisma cephesine taarruz emriyle sevk edildi!"] remoteExec ["hint", _caller];
    };
};

// ============================================================================
// SABIT KARAKOL TABANLI TAKVIYE & PANEL KONTROLLU CATISMA SISTEMI
// (Rastgele arka plan spawn tamamen kapatilmistir; yalnizca panelden tetiklenir)
// ============================================================================
fnc_warDispatchFixedEnemyReinforcement = {
    params ["_targetPos", ["_caller", objNull]];
    if (!isNull _caller) then {
        ["Dusman devriye sistemi kapali. Yalnizca Bolge Ele Gecirme gorevleri aktif."] remoteExec ["hint", _caller];
    };
};
