// ============================================================================
// RADYO KULESI ELE GECIRME GOREV SISTEMI & DRONE PANELI KILIT ACMA ALTYAPISI
// - Haritada gercek radyo/iletisim kulelerini (veya stratejik tepe/karakol kulelerini)
//   bulur; yoksa kule objesi insa edip etrafina karsi taraf (BLUFOR/OPFOR) garnizonu yerlestirir.
// - Her Radyo Kulesi ele gecirildiginde TOWER_DroneCharges +1 artar ve oyuncu Drone
//   kamerasini acabilir.
// ============================================================================

if (!isServer) exitWith {};

TOWER_DroneCharges = 0;
publicVariable "TOWER_DroneCharges";

TOWER_ActiveTowers = [];
publicVariable "TOWER_ActiveTowers";

TOWER_CapturedObjects = [];
TOWER_TaskCounter = 0;

fnc_srvSpawnRadioTowerMission = {
    params [["_caller", objNull]];

    private _friendlySide = if (!isNull _caller) then { side group _caller } else {
        if (count allPlayers > 0) then { side group (allPlayers select 0) } else { west }
    };
    if !(_friendlySide in [west, east]) then { _friendlySide = west; };
    private _enemySide = if (_friendlySide == west) then { east } else { west };

    private _refPos = if (!isNull _caller) then { getPosATL _caller } else {
        if (count allPlayers > 0) then { getPosATL (allPlayers select 0) } else { [worldSize / 2, worldSize / 2, 0] }
    };

    // Haritadaki mevcut iletisim/radyo kulelerini ara
    private _towerTypes = [
        "Land_TTowerBig_1_F",
        "Land_TTowerBig_2_F",
        "Land_TTowerSmall_1_F",
        "Land_TTowerSmall_2_F",
        "Land_Communication_F",
        "Land_Vysilac_FM",
        "Land_MobileRadar_01_radar_F"
    ];
    private _allMapTowers = nearestObjects [[worldSize / 2, worldSize / 2, 0], _towerTypes, worldSize];
    private _availableTowers = _allMapTowers select {
        !(_x in TOWER_CapturedObjects) &&
        { (_x distance2D _refPos) > 220 }
    };

    // Mesafeye gore sirala (en yakin uygun kuleyi sec)
    _availableTowers = [_availableTowers, [], { _x distance2D _refPos }, "ASCEND"] call BIS_fnc_sortBy;

    private _towerObj = objNull;
    private _towerPos = [];
    private _spawnedCustomTower = false;

    if (count _availableTowers > 0) then {
        _towerObj = _availableTowers select 0;
        _towerPos = getPosATL _towerObj;
        TOWER_CapturedObjects pushBack _towerObj;
    } else {
        // Haritada bosta kule kalmadiysa uygun bir tepede/kasaba kenarinda yeni Radyo Kulesi kur
        private _candPos = _refPos getPos [450 + random 650, random 360];
        _candPos set [2, 0];
        private _safe = [_candPos, 0, 120, 6, 0, 0.35, 0] call BIS_fnc_findSafePos;
        if (count _safe < 2) then { _safe = _candPos; };
        _towerPos = [_safe select 0, _safe select 1, 0];

        _towerObj = createVehicle ["Land_TTowerBig_2_F", _towerPos, [], 0, "CAN_COLLIDE"];
        if (isNull _towerObj) then {
            _towerObj = createVehicle ["Land_Communication_F", _towerPos, [], 0, "CAN_COLLIDE"];
        };
        _spawnedCustomTower = true;
        TOWER_CapturedObjects pushBack _towerObj;
    };
    _towerPos set [2, 0];

    TOWER_TaskCounter = TOWER_TaskCounter + 1;
    private _tId = format ["RADIO_TOWER_%1", TOWER_TaskCounter];
    private _taskId = format ["TASK_%1", _tId];

    private _locs = nearestLocations [_towerPos, ["NameCityCapital", "NameCity", "NameVillage", "NameLocal"], 800];
    private _locName = if (count _locs > 0 && {text (_locs select 0) != ""}) then { text (_locs select 0) } else { format ["Grid %1", mapGridPosition _towerPos] };

    // Kule etrafina kum torbasi tahkimati ve dusman radyo terminali yerlestir
    private _props = [];
    if (_spawnedCustomTower && {!isNull _towerObj}) then { _props pushBack _towerObj; };

    private _terminal = createVehicle ["Land_DataTerminal_01_F", _towerPos getPos [4, 0], [], 0, "CAN_COLLIDE"];
    if (!isNull _terminal) then {
        _props pushBack _terminal;
    };

    for "_b" from 0 to 3 do {
        private _bPos = _towerPos getPos [11, _b * 90];
        private _bf = createVehicle ["Land_BagFence_Long_F", _bPos, [], 0, "CAN_COLLIDE"];
        if (!isNull _bf) then {
            _bf setDir (_b * 90);
            _props pushBack _bf;
        };
    };

    // Kule koruma garnizonu (FPS dostu 7 dusman askeri)
    private _defGrp = createGroup [_enemySide, true];
    _defGrp enableDynamicSimulation true;
    private _pools = [_enemySide] call fnc_srvGetEnemyPoolsForSide;
    _pools params ["_infPool", "_vehPool"];

    for "_i" from 1 to 7 do {
        private _sp = _towerPos getPos [5 + random 24, random 360];
        private _u = _defGrp createUnit [selectRandom _infPool, _sp, [], 2, "FORM"];
        if (!isNull _u) then {
            _u setSkill 0.42;
            if (_i <= 3) then { doStop _u; _u setUnitPos "MIDDLE"; };
        };
    };

    private _mkrName = format ["MKR_TOWER_%1", TOWER_TaskCounter];
    private _mkr = createMarker [_mkrName, _towerPos];
    _mkr setMarkerShape "ICON";
    _mkr setMarkerType "loc_Transmitter";
    _mkr setMarkerColor "ColorOrange";
    _mkr setMarkerText format ["RADYO KULESI #%1 (%2 - Drone Kilidi)", TOWER_TaskCounter, _locName];

    private _mkrZone = format ["MKR_TOWER_Z_%1", TOWER_TaskCounter];
    private _mkrZ = createMarker [_mkrZone, _towerPos];
    _mkrZ setMarkerShape "ELLIPSE";
    _mkrZ setMarkerSize [45, 45];
    _mkrZ setMarkerColor "ColorOrange";
    _mkrZ setMarkerBrush "Border";

    private _title = format ["RADYO KULESI #%1 ELE GECIR (%2)", TOWER_TaskCounter, _locName];
    private _desc = format ["%1 bolgesindeki Radyo Kulesini dusmanlardan temizleyin ve kuleye yaklasarak ele gecirin. Kule ele gecirildiginde Silahli Drone Kamerasi aktif olacaktir!", _locName];
    [_taskId, _title, _desc, _towerPos, "radio"] remoteExec ["fnc_cltRegisterSafeTask", 0];

    TOWER_ActiveTowers pushBack [_tId, _towerPos, _defGrp, _mkrName, _mkrZone];
    publicVariable "TOWER_ActiveTowers";

    // Kule ele gecirme kontrol dongusu
    [_tId, _taskId, _towerPos, _locName, _defGrp, _mkrName, _mkrZone, _props, _friendlySide, _enemySide] spawn {
        params ["_tId", "_taskId", "_tPos", "_lName", "_dGrp", "_mName", "_mZone", "_props", "_fSide", "_eSide"];

        private _captured = false;
        while {!_captured} do {
            sleep 2.5;
            private _aliveGuards = { alive _x && {(_x distance2D _tPos) < 55} } count (units _dGrp);
            private _friendlyNear = { alive _x && {side group _x == _fSide} && {(_x distance2D _tPos) <= 28} } count allUnits;

            if (_aliveGuards == 0 && {_friendlyNear > 0}) then {
                _captured = true;
            };
        };

        TOWER_DroneCharges = (missionNamespace getVariable ["TOWER_DroneCharges", 0]) + 1;
        publicVariable "TOWER_DroneCharges";

        _mName setMarkerColor "ColorGreen";
        _mName setMarkerText format ["ELE GECIRILDI: Radyo Kulesi (%1)", _lName];
        _mZone setMarkerColor "ColorGreen";

        [_taskId, "Succeeded", []] remoteExec ["fnc_cltUpdateSafeTaskState", 0];

        [format [
            "RADYO KULESI ELE GECIRILDI (%1)!

Silahli Drone Kamerasi baglantisi kuruldu (+1 Drone Acma Hakki).
[Num /] tusuna basarak Drone Panelini acabilirsiniz!",
            _lName
        ]] remoteExec ["hint", 0];
        [format ["[RADYO KULESI] %1 kulesi ele gecirildi! Kullanilabilir Drone Kamerasi hakki: %2", _lName, TOWER_DroneCharges]] remoteExec ["systemChat", 0];

        TOWER_ActiveTowers = TOWER_ActiveTowers select { (_x select 0) != _tId };
        publicVariable "TOWER_ActiveTowers";

        // Bir sonraki radyo kulesi gorevini otomatik hazirla (her kule ele gecirildiginde yeni kule ciksin)
        sleep 4;
        [] call fnc_srvSpawnRadioTowerMission;

        sleep 25;
        deleteMarker _mName;
        deleteMarker _mZone;
    };
};

// Istemci kilitli panele bastiginda haritada aktif kule yoksa hemen yeni radyo kulesi olustur
fnc_srvEnsureRadioTowerTask = {
    params [["_caller", objNull]];
    if (count TOWER_ActiveTowers == 0) then {
        [_caller] call fnc_srvSpawnRadioTowerMission;
    };
};

// Gorev basladiginda haritada ilk 2 Radyo Kulesi gorevini otomatik olustur
[] spawn {
    waitUntil { sleep 1; count allPlayers > 0 };
    sleep 2.5;
    private _p = allPlayers select 0;
    [_p] call fnc_srvSpawnRadioTowerMission;
    sleep 1.0;
    [_p] call fnc_srvSpawnRadioTowerMission;
};
