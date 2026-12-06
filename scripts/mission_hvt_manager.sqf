// ============================================================================
// Catisma Bolge Ele Gecirme (Combat Sector Capture) & Dinamik Operasyon Altyapisi (v33)
// - VIP kurtarma/avlama gorevleri kaldirildi; yerine meskun mahal ve taktik
//   catisma bolgesi ele gecirme (Sector Capture) gorevleri eklendi.
// - Oyuncu kendi tarafina (BLUFOR / OPFOR) gore otomatik karsi taraf dusman
//   garnizonu ve takviye dalgalariyla catisir, bolge hakimiyeti %100'e ulasinca
//   bolgeyi ele gecirir.
// ============================================================================

if (!isServer) exitWith {};

SBX_ActiveMissions = [];
publicVariable "SBX_ActiveMissions";
SBX_MissionCounter = 0;

// Catisma Bolge Ele Gecirme Senaryo Katalogu: [KodAdi, BolgeBasligi, AltBaslik, Zorluk, GarnizonSayisi, ZirhliDestek, OdulPuan]
SBX_Sector_Catalog = [
    ["SEC_01", "Merkez Kasaba Meydani", "Meskun Mahal CQB Bolge Ele Gecirme", "ORTA", 12, false, 1500],
    ["SEC_02", "Kuzey Karakol & Kontrol Noktasi", "Taktik Us & Tahkimat Ele Gecirme", "YUKSEK", 16, true, 2200],
    ["SEC_03", "Guney Vadi Ikmal Deposu", "Muhimmat & Lojistik Bolge Kontrolu", "ORTA", 14, false, 1800],
    ["SEC_04", "Bati Mahalle Komuta Merkezi", "Agir Meskun Mahal & Zirhli Catisma", "COK YUKSEK", 20, true, 3000],
    ["SEC_05", "Dogu Tepe Radar & Gozlem Mevzi", "Yuksek Rakim Stratejik Mevzi Ele Gecirme", "YUKSEK", 16, true, 2400],
    ["SEC_06", "Eski Pazar & Cami Cevresi", "Yakin Mesafe (CQB) Sokak Catismasi", "ORTA", 12, false, 1600],
    ["SEC_07", "Sinir Hatti Ileri Karargahi", "Cok Yonlu Taarruz & Bolge Savunmasi", "COK YUKSEK", 22, true, 3200],
    ["SEC_08", "Col Kavsagi Zirhli Tabur Noktasi", "Mekanize & Piyade Ortak Catisma Bolgesi", "COK YUKSEK", 20, true, 3000]
];
publicVariable "SBX_Sector_Catalog";

// Istemci Tarafinda Cokmesiz Native Gorev Olusturma & Guncelleme Fonksiyonlari
fnc_cltRegisterSafeTask = {
    params ["_taskId", "_title", "_desc", "_pos", ["_taskType", "attack"]];
    if (!hasInterface || {isNull player}) exitWith {};

    if (isNil "SBX_ClientTasks") then {
        SBX_ClientTasks = createHashMap;
    };

    private _oldTask = SBX_ClientTasks getOrDefault [_taskId, taskNull];
    if (!isNull _oldTask) then {
        player removeSimpleTask _oldTask;
    };

    private _safePos = [_pos select 0, _pos select 1, 0];
    private _t = player createSimpleTask [_title];
    _t setSimpleTaskDescription [_desc, _title, _title];
    _t setSimpleTaskDestination _safePos;
    _t setSimpleTaskType _taskType;
    _t setTaskState "Assigned";
    player setCurrentTask _t;

    SBX_ClientTasks set [_taskId, _t];
};
publicVariable "fnc_cltRegisterSafeTask";

fnc_cltUpdateSafeTaskState = {
    params ["_taskId", "_state", ["_newPos", []]];
    if (!hasInterface || {isNull player}) exitWith {};
    if (isNil "SBX_ClientTasks") exitWith {};

    private _t = SBX_ClientTasks getOrDefault [_taskId, taskNull];
    if (isNull _t) exitWith {};

    if (count _newPos >= 2) then {
        _t setSimpleTaskDestination [_newPos select 0, _newPos select 1, 0];
    };

    if (_state != "") then {
        _t setTaskState _state;
        if (_state in ["Succeeded", "Failed", "Canceled"]) then {
            [_t] spawn {
                params ["_tsk"];
                sleep 8;
                if (!isNull player && {!isNull _tsk}) then {
                    player removeSimpleTask _tsk;
                };
            };
        };
    };
};
publicVariable "fnc_cltUpdateSafeTaskState";

// Meskun Mahal (Kasaba/Koy + Girilebilir Bina Ici Odalar) Konum Bulucu
fnc_srvFindUrbanBuildingPos = {
    params [["_nearPlayer", objNull], ["_customCenter", []]];

    private _searchCenter = [];
    if (count _customCenter >= 2) then {
        private _snapLocs = nearestLocations [_customCenter, ["NameCityCapital", "NameCity", "NameVillage", "NameLocal"], 450];
        if (count _snapLocs > 0) then {
            _searchCenter = locationPosition (_snapLocs select 0);
        } else {
            _searchCenter = [_customCenter select 0, _customCenter select 1, 0];
        };
    } else {
        private _pPos = if (!isNull _nearPlayer) then { getPosATL _nearPlayer } else { [worldSize / 2, worldSize / 2, 0] };
        private _locs = nearestLocations [_pPos, ["NameCityCapital", "NameCity", "NameVillage", "NameLocal"], worldSize];
        private _validLocs = _locs select { ((locationPosition _x) distance2D _pPos) >= 350 };
        if (count _validLocs > 0) then {
            _searchCenter = locationPosition (selectRandom _validLocs);
        } else {
            if (count _locs > 0) then {
                _searchCenter = locationPosition (selectRandom _locs);
            } else {
                _searchCenter = _pPos getPos [500, random 360];
            };
        };
    };
    _searchCenter = [_searchCenter select 0, _searchCenter select 1, 0];

    private _buildings = nearestObjects [_searchCenter, ["House", "Building"], 160];
    private _enterable = [];
    private _checked = 0;
    {
        if (_checked >= 35) exitWith {};
        if (damage _x < 0.8) then {
            _checked = _checked + 1;
            private _bPosList = _x buildingPos -1;
            if (count _bPosList >= 2) then {
                _enterable pushBack [_x, _bPosList];
            };
        };
    } forEach _buildings;

    if (count _enterable > 0) then {
        private _picked = selectRandom _enterable;
        _picked params ["_bld", "_positions"];
        private _insidePos = selectRandom _positions;
        [_bld, _insidePos, _positions]
    } else {
        private _safe = [_searchCenter, 0, 80, 4, 0, 0.4, 0] call BIS_fnc_findSafePos;
        if (count _safe < 2) then { _safe = _searchCenter; };
        _safe = [_safe select 0, _safe select 1, 0];
        [objNull, _safe, [_safe]]
    };
};

// Tarafa gore dusman birlik havuzu dondurur
fnc_srvGetEnemyPoolsForSide = {
    params ["_enemySide"];
    private _infPool = [];
    private _vehPool = [];

    if (_enemySide == west) then {
        _infPool = [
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
        if (count _infPool == 0) then { _infPool = ["B_Soldier_SL_F", "B_Soldier_F", "B_Soldier_AR_F", "B_Soldier_LAT_F"]; };

        _vehPool = [
            "B_ION_Offroad_armed_lxWS",
            "B_MRAP_01_hmg_F",
            "B_APC_Wheeled_01_cannon_F"
        ] select { isClass (configFile >> "CfgVehicles" >> _x) };
        if (count _vehPool == 0) then { _vehPool = ["B_MRAP_01_hmg_F"]; };
    } else {
        _infPool = [
            "O_Tura_deserter_lxWS",
            "O_Tura_watcher_lxWS",
            "O_Tura_HeavyGunner_lxWS",
            "O_Tura_scout_lxWS",
            "O_Tura_enforcer_lxWS",
            "O_SFIA_soldier_lxWS",
            "O_SFIA_Soldier_AR_lxWS",
            "O_SFIA_soldier_at_lxWS"
        ] select { isClass (configFile >> "CfgVehicles" >> _x) };
        if (count _infPool == 0) then { _infPool = ["O_G_Soldier_F", "O_G_Soldier_AR_F", "O_G_Soldier_GL_F", "O_G_Soldier_LAT_F"]; };

        _vehPool = [
            "O_Tura_Offroad_armor_armed_lxWS",
            "O_Tura_Offroad_armor_AT_lxWS",
            "O_G_Offroad_01_armed_F"
        ] select { isClass (configFile >> "CfgVehicles" >> _x) };
        if (count _vehPool == 0) then { _vehPool = ["O_G_Offroad_01_armed_F"]; };
    };

    [_infPool, _vehPool]
};

// Meskun Mahal Bina Ici ve Cevresi Savunma Garnizonu Yerlestirme
fnc_srvPopulateSectorDefenders = {
    params ["_grp", "_centerPos", "_guardCount", "_enemySide"];

    private _pools = [_enemySide] call fnc_srvGetEnemyPoolsForSide;
    _pools params ["_guardPool", "_vehPool"];

    private _nearBlds = nearestObjects [_centerPos, ["House", "Building"], 90];
    private _indoorSpots = [];
    private _bScan = 0;
    {
        if (_bScan >= 25) exitWith {};
        if (damage _x < 0.8) then {
            _bScan = _bScan + 1;
            private _pts = _x buildingPos -1;
            if (count _pts > 0) then {
                _indoorSpots append _pts;
            };
        };
    } forEach _nearBlds;

    private _indoorCount = (floor (_guardCount * 0.55)) min (count _indoorSpots);
    for "_i" from 1 to _indoorCount do {
        private _spot = selectRandom _indoorSpots;
        _indoorSpots = _indoorSpots - [_spot];
        private _u = _grp createUnit [selectRandom _guardPool, _spot, [], 0, "CAN_COLLIDE"];
        if (!isNull _u) then {
            _u setPosATL _spot;
            _u setUnitPos "UP";
            doStop _u;
            _u setSkill ["aimingAccuracy", 0.36];
            _u setSkill ["spotDistance", 0.75];
        };
    };

    private _outdoorCount = (_guardCount - _indoorCount) max 0;
    for "_j" from 1 to _outdoorCount do {
        private _spawnP = _centerPos getPos [10 + random 45, random 360];
        private _u = _grp createUnit [selectRandom _guardPool, _spawnP, [], 5, "FORM"];
        if (!isNull _u) then {
            _u setSkill ["aimingAccuracy", 0.34];
        };
    };

    if (_outdoorCount > 0) then {
        private _wp = _grp addWaypoint [_centerPos, 45];
        _wp setWaypointType "SAD";
        _wp setWaypointBehaviour "AWARE";
    };
};

// ANA FONKSIYON: CATISMA BOLGE ELE GECIRME (COMBAT SECTOR CAPTURE) GOREVI BASLAT
fnc_srvStartSectorCaptureMission = {
    params ["_sectorId", ["_caller", objNull], ["_customPos", []]];

    [_sectorId, _caller, _customPos] spawn {
        params ["_sectorId", "_caller", "_customPos"];

        private _secData = [];
        {
            if ((_x select 0) == _sectorId) exitWith { _secData = _x; };
        } forEach SBX_Sector_Catalog;

        if (count _secData == 0) then {
            _secData = SBX_Sector_Catalog select 0;
        };

        _secData params ["_id", "_secName", "_subTitle", "_diff", "_guardCount", "_hasArmor", "_reward"];

        // Oyuncunun tarafini algila; dusman tarafini karsi taraf yap
        private _friendlySide = if (!isNull _caller) then { side group _caller } else { west };
        if !(_friendlySide in [west, east]) then { _friendlySide = west; };
        private _enemySide = if (_friendlySide == west) then { east } else { west };

        private _urbanData = [_caller, _customPos] call fnc_srvFindUrbanBuildingPos;
        _urbanData params ["_bld", "_pos", "_bPositions"];
        _pos set [2, 0];

        private _locs = nearestLocations [_pos, ["NameCityCapital", "NameCity", "NameVillage", "NameLocal"], 650];
        private _townName = if (count _locs > 0 && {text (_locs select 0) != ""}) then { text (_locs select 0) } else { format ["Grid %1", mapGridPosition _pos] };

        SBX_MissionCounter = SBX_MissionCounter + 1;
        private _mId = format ["SEC_%1", SBX_MissionCounter];
        private _taskId = format ["TASK_%1", _mId];

        private _defGrp = createGroup [_enemySide, true];
        [_defGrp, _pos, _guardCount, _enemySide] call fnc_srvPopulateSectorDefenders;

        // Bolge merkezine bayrak diregi ve kum torbasi tahkimati kur
        private _objs = [];
        private _flagTex = if (_enemySide == west) then { "\A3\Data_F\Flags\Flag_us_CO.paa" } else { "\A3\Data_F\Flags\Flag_red_CO.paa" };
        private _flag = createVehicle ["FlagPole_F", _pos, [], 0, "CAN_COLLIDE"];
        if (!isNull _flag) then {
            _flag setFlagTexture _flagTex;
            _objs pushBack _flag;
        };

        for "_b" from 0 to 3 do {
            private _wPos = _pos getPos [12, _b * 90];
            private _wall = createVehicle ["Land_BagFence_Long_F", _wPos, [], 0, "CAN_COLLIDE"];
            if (!isNull _wall) then {
                _wall setDir (_b * 90);
                _objs pushBack _wall;
            };
        };

        // Zirhli / Silahli Arac Destegi
        private _veh = objNull;
        if (_hasArmor) then {
            private _pools = [_enemySide] call fnc_srvGetEnemyPoolsForSide;
            _pools params ["_infP", "_vehP"];
            private _roadPos = [_pos, 15, 55, 4, 0, 0.4, 0] call BIS_fnc_findSafePos;
            if (count _roadPos >= 2) then {
                _veh = createVehicle [selectRandom _vehP, [_roadPos select 0, _roadPos select 1, 0], [], 0, "NONE"];
                if (!isNull _veh) then {
                    createVehicleCrew _veh;
                    (crew _veh) joinSilent _defGrp;
                    _objs pushBack _veh;
                };
            };
        };

        // Oyuncunun takimina (BLUFOR veya OPFOR) gore otomatik dost yapay zeka taarruz takviyesi
        private _allyGrp = [_pos, _caller, format ["%1 (%2)", _secName, _townName]] call fnc_srvDispatchAutoFriendlyAttack;

        private _mkrColor = if (_enemySide == west) then { "ColorBLUFOR" } else { "ColorRed" };
        private _mkrName = format ["MKR_%1", _mId];
        private _mkr = createMarker [_mkrName, _pos];
        _mkr setMarkerShape "ELLIPSE";
        _mkr setMarkerSize [135, 135];
        _mkr setMarkerColor _mkrColor;
        _mkr setMarkerBrush "SolidBorder";
        _mkr setMarkerAlpha 0.35;

        private _mkrIcon = format ["MKR_ICON_%1", _mId];
        private _mkr2 = createMarker [_mkrIcon, _pos];
        _mkr2 setMarkerShape "ICON";
        _mkr2 setMarkerType "mil_flag";
        _mkr2 setMarkerColor _mkrColor;
        _mkr2 setMarkerText format ["CATISMA BOLGESI (%1 - %%0)", _townName];

        private _taskTitle = format ["CATISMA BOLGE ELE GECIRME: %1 (%2)", _secName, _townName];
        private _taskDesc = format ["%1 (%2) bolgesindeki dusman tahkimatlarini ve bina ici savunma birliklerini temizleyin. Bolge icinde kalarak hakimiyeti %%100'e cikarin! Zorluk: %3 | Odul: $%4", _secName, _townName, _diff, _reward];
        [_taskId, _taskTitle, _taskDesc, _pos, "attack"] remoteExec ["fnc_cltRegisterSafeTask", 0];

        private _entry = [_mId, "SECTOR_CAPTURE", format ["BOLGE ELE GECIR: %1 (%2)", _secName, _townName], _pos, _taskId, _mkrName, _mkrIcon, _defGrp, _flag, _veh, "ASSIGNED"];
        SBX_ActiveMissions pushBack _entry;
        publicVariable "SBX_ActiveMissions";

        if (!isNull _caller) then {
            [format ["CATISMA BOLGESI AKTIF: %1 (%2)
Haritadaki bayrak bolgesine taarruz edip ele gecirin!", _secName, _townName]] remoteExec ["hint", _caller];
        };

        // Bolge Hakimiyet (%) ve Karsit Takviye Dalgasi Dongusu
        private _captureProgress = 0;
        private _reinfSent = false;

        while {({ (_x select 0) == _mId } count SBX_ActiveMissions) > 0} do {
            sleep 3;

            private _enemyInZone = { alive _x && {(_x distance2D _pos) <= 135} } count (units _defGrp);
            private _friendlyInZone = { alive _x && {side group _x == _friendlySide} && {(_x distance2D _pos) <= 135} } count allUnits;

            // Hakimiyet %50'ye ulasinca dusman karsi taarruz takviyesi gonder
            if (!_reinfSent && {_captureProgress >= 45}) then {
                _reinfSent = true;
                private _reinfPos = _pos getPos [280, random 360];
                _reinfPos set [2, 0];
                private _pools = [_enemySide] call fnc_srvGetEnemyPoolsForSide;
                _pools params ["_rInfPool", "_rVehPool"];
                for "_r" from 1 to 5 do {
                    private _ru = _defGrp createUnit [selectRandom _rInfPool, _reinfPos, [], 8, "FORM"];
                    if (!isNull _ru) then { _ru setSkill 0.45; };
                };
                private _rWp = _defGrp addWaypoint [_pos, 15];
                _rWp setWaypointType "SAD";
                _rWp setWaypointBehaviour "COMBAT";
                _rWp setWaypointSpeed "FULL";
                [format ["[BOLGE UYARISI] %1 bolgesine dusman karsi taarruz takviye mangasi sevk edildi!", _townName]] remoteExec ["systemChat", 0];
            };

            if (_friendlyInZone > 0 && {_enemyInZone <= 2}) then {
                private _step = if (_enemyInZone == 0) then { 15 } else { 8 };
                _captureProgress = (_captureProgress + _step) min 100;
                _mkr setMarkerColor "ColorYellow";
                _mkr2 setMarkerText format ["ELE GECIRILIYOR (%1): %%%2", _townName, _captureProgress];
            } else {
                if (_enemyInZone > 2 && {_friendlyInZone == 0} && {_captureProgress > 0}) then {
                    _captureProgress = (_captureProgress - 5) max 0;
                };
                _mkr setMarkerColor _mkrColor;
                _mkr2 setMarkerText format ["CATISMA BOLGESI (%1 - %%%2 | Dusman: %3)", _townName, _captureProgress, _enemyInZone];
            };

            if (_captureProgress >= 100 && {_enemyInZone == 0}) exitWith {
                if (!isNull _flag) then {
                    private _winTex = if (_friendlySide == west) then { "\A3\Data_F\Flags\Flag_us_CO.paa" } else { "\A3\Data_F\Flags\Flag_green_CO.paa" };
                    _flag setFlagTexture _winTex;
                };
                private _winColor = if (_friendlySide == west) then { "ColorBLUFOR" } else { "ColorOPFOR" };
                _mkr setMarkerColor _winColor;
                _mkr2 setMarkerColor _winColor;
                _mkr2 setMarkerText format ["ELE GECIRILDI: %1", _townName];

                [_taskId, "Succeeded", []] remoteExec ["fnc_cltUpdateSafeTaskState", 0];

                {
                    if (side group _x == _friendlySide) then {
                        private _curM = _x getVariable ["RP_Money", 2500];
                        _x setVariable ["RP_Money", _curM + _reward, true];
                    };
                } forEach allPlayers;

                [format ["[ZAFER] %1 (%2) catisma bolgesi basariyla ele gecirildi! Odul: +$%3", _secName, _townName, _reward]] remoteExec ["systemChat", 0];

                sleep 20;
                deleteMarker _mkrName;
                deleteMarker _mkrIcon;
                { if (!isNull _x) then { deleteVehicle _x; }; } forEach (units _allyGrp);
                SBX_ActiveMissions = SBX_ActiveMissions select { (_x select 0) != _mId };
                publicVariable "SBX_ActiveMissions";
            };
        };
    };
};

// Dinamik Bolge Ele Gecirme / CQB Temizlik Gorevi Olusturucu
fnc_srvGenerateDynamicMission = {
    params ["_missionType", ["_caller", objNull], ["_customPos", []]];

    if (_missionType == "SECTOR_CAPTURE") exitWith {
        private _randSec = (selectRandom SBX_Sector_Catalog) select 0;
        [_randSec, _caller, _customPos] call fnc_srvStartSectorCaptureMission;
    };

    [_missionType, _caller, _customPos] spawn {
        params ["_missionType", "_caller", "_customPos"];

        private _friendlySide = if (!isNull _caller) then { side group _caller } else { west };
        if !(_friendlySide in [west, east]) then { _friendlySide = west; };
        private _enemySide = if (_friendlySide == west) then { east } else { west };

        private _urbanData = [_caller, _customPos] call fnc_srvFindUrbanBuildingPos;
        _urbanData params ["_bld", "_pos", "_bPositions"];

        SBX_MissionCounter = SBX_MissionCounter + 1;
        private _mId = format ["MSN_%1", SBX_MissionCounter];
        private _taskId = format ["TASK_%1", _mId];

        private _grp = createGroup [_enemySide, true];
        [_grp, _pos, 12, _enemySide] call fnc_srvPopulateSectorDefenders;

        private _pools = [_enemySide] call fnc_srvGetEnemyPoolsForSide;
        _pools params ["_infP", "_vehP"];
        private _roadPos = [_pos, 15, 50, 4, 0, 0.4, 0] call BIS_fnc_findSafePos;
        private _veh = objNull;
        if (count _roadPos >= 2) then {
            _veh = createVehicle [selectRandom _vehP, [_roadPos select 0, _roadPos select 1, 0], [], 0, "NONE"];
            if (!isNull _veh) then {
                createVehicleCrew _veh;
                (crew _veh) joinSilent _grp;
            };
        };

        private _mkrColor = if (_enemySide == west) then { "ColorBLUFOR" } else { "ColorOrange" };
        private _mkrName = format ["MKR_%1", _mId];
        private _mkr = createMarker [_mkrName, _pos];
        _mkr setMarkerShape "ELLIPSE";
        _mkr setMarkerSize [130, 130];
        _mkr setMarkerColor _mkrColor;
        _mkr setMarkerBrush "DiagGrid";

        private _mkrIcon = format ["MKR_ICON_%1", _mId];
        private _mkr2 = createMarker [_mkrIcon, _pos];
        _mkr2 setMarkerShape "ICON";
        _mkr2 setMarkerType "o_installation";
        _mkr2 setMarkerColor _mkrColor;

        private _targetObj = objNull;
        private _title = "";
        private _desc = "";
        private _taskIcon = "attack";

        if (_missionType == "CACHE_DESTROY") then {
            _title = "CATISMA BOLGESI MUHIMMAT DEPOSU IMHA";
            _desc = "Catisma bolgesindeki binanin icinde gizlenen silah ve patlayici deposunu imha edin.";
            _taskIcon = "destroy";
            _mkr2 setMarkerText "GOREV: Muhimmat Deposu Imha";
            _targetObj = createVehicle ["Box_FIA_Wps_F", _pos, [], 0, "CAN_COLLIDE"];
            if (!isNull _targetObj) then {
                _targetObj setPosATL _pos;
                private _c2 = createVehicle ["Box_FIA_Ammo_F", _pos, [], 0, "CAN_COLLIDE"];
                if (!isNull _c2) then { _c2 attachTo [_targetObj, [1.2, 0, 0]]; };
            };
        } else {
            _title = "MESKUN MAHAL CATISMA TEMIZLIGI";
            _desc = "Isaretli meskun mahal bolgesindeki tum binalari ve dusman savunma hatlarini temizleyin.";
            _taskIcon = "attack";
            _mkr2 setMarkerText "GOREV: Meskun Mahal Catisma Bolgesi";
        };

        [_taskId, _title, _desc, _pos, _taskIcon] remoteExec ["fnc_cltRegisterSafeTask", 0];
        [_pos, _caller, _title] call fnc_srvDispatchAutoFriendlyAttack;

        private _entry = [_mId, _missionType, _title, _pos, _taskId, _mkrName, _mkrIcon, _grp, _targetObj, _veh, "ASSIGNED"];
        SBX_ActiveMissions pushBack _entry;
        publicVariable "SBX_ActiveMissions";

        if (!isNull _caller) then {
            [format ["YENI CATISMA GOREVI: %1 haritada isaretlendi!", _title]] remoteExec ["hint", _caller];
        };

        private _done = false;
        while {!_done && {({ (_x select 0) == _mId } count SBX_ActiveMissions) > 0}} do {
            sleep 3;
            if (_missionType == "CACHE_DESTROY") then {
                if (!alive _targetObj || {damage _targetObj >= 0.9}) then { _done = true; };
            } else {
                private _aliveEnemies = {alive _x} count (units _grp);
                if (_aliveEnemies == 0) then { _done = true; };
            };
        };

        if (({ (_x select 0) == _mId } count SBX_ActiveMissions) > 0) then {
            [_taskId, "Succeeded", []] remoteExec ["fnc_cltUpdateSafeTaskState", 0];
            [format ["[OPERASYON] '%1' gorevi BASARIYLA tamamlandi!", _title]] remoteExec ["systemChat", 0];
        };

        deleteMarker _mkrName;
        deleteMarker _mkrIcon;
        SBX_ActiveMissions = SBX_ActiveMissions select { (_x select 0) != _mId };
        publicVariable "SBX_ActiveMissions";
    };
};

// AKTIF GOREVI IPTAL ET / SIL
fnc_srvCancelMission = {
    params ["_mId", ["_caller", objNull]];
    private _found = [];
    {
        if ((_x select 0) == _mId) exitWith { _found = _x; };
    } forEach SBX_ActiveMissions;

    if (count _found == 0) exitWith {};
    _found params ["_id", "_type", "_title", "_pos", "_taskId", "_mkrName", "_mkrIcon", "_grp", "_targetObj", "_veh"];

    [_taskId, "Canceled", []] remoteExec ["fnc_cltUpdateSafeTaskState", 0];
    deleteMarker _mkrName;
    deleteMarker _mkrIcon;

    { if (!isNull _x) then { deleteVehicle _x; }; } forEach (units _grp);
    if (!isNull _targetObj) then { deleteVehicle _targetObj; };
    if (!isNull _veh) then { deleteVehicle _veh; };

    SBX_ActiveMissions = SBX_ActiveMissions select { (_x select 0) != _mId };
    publicVariable "SBX_ActiveMissions";

    if (!isNull _caller) then {
        [format ["Gorev iptal edildi ve temizlendi: %1", _title]] remoteExec ["hint", _caller];
    };
};
