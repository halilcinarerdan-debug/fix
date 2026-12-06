// ============================================================================
// SENARYO TABANLI YAPAY ZEKA DOKTRIN SISTEMI (v40 - cba_settings.sqf Bagimsiz)
// - OPFOR (East): Gercek hayat asimetrik terorist/gerilla doktrini:
//   * Yollara EYP (IED) tuzaklama ve gizli canli bomba (PBIED) saldirilari
//   * Full siperde kalma ("kafa cikarmama" / MIDDLE-DOWN durus disiplini)
//   * Dusuk isabet ama yogun baski/destek atisi (suppressive fire)
//   * Pusu ve vur-kac manevralari
// - BLUFOR (West): Amerikan Ozel Kuvvetler (US SOF / Tier-1) doktrini:
//   * Cok az kisiyle kalabalik dusmana meydan okuma (yuksek cesaret & komuta)
//   * Cok yuksek isabet orani, sifira yakin namlu titremesi, hizli hedef tespiti
//   * Ates altinda paniklememe ve taktiksel baskinlik
// ============================================================================

if (!isServer) exitWith {};

DOCTRINE_ProcessedUnits = [];
DOCTRINE_PlantedIEDs = [];
DOCTRINE_MaxIEDs = 16;
DOCTRINE_ActiveBombers = [];
DOCTRINE_MaxBombers = 5;

// 1. SADECE OPFOR ICIN CANLI BOMBA (PBIED) DAVRANISI
fnc_srvMakeOpforSuicideBomber = {
    params ["_unit"];
    if (isNull _unit || {!alive _unit} || {isPlayer _unit} || {side group _unit != east}) exitWith {};
    if (_unit getVariable ["DOC_IsBomber", false]) exitWith {};

    _unit setVariable ["DOC_IsBomber", true, true];
    DOCTRINE_ActiveBombers pushBack _unit;

    _unit setUnitPos "UP";
    _unit setBehaviour "CARELESS";
    _unit setCombatMode "BLUE";
    _unit allowFleeing 0;
    _unit setSkill ["courage", 1];
    _unit setSkill ["commanding", 1];
    _unit setAnimSpeedCoef 1.12;

    [_unit] spawn {
        params ["_bomber"];
        private _armed = false;
        while {!isNull _bomber && {alive _bomber}} do {
            private _targets = (allUnits + vehicles) select {
                alive _x &&
                {side _x == west} &&
                {(_x distance2D _bomber) < 260}
            };

            if (count _targets > 0) then {
                private _nearest = _targets select 0;
                private _minD = _nearest distance2D _bomber;
                {
                    private _d = _x distance2D _bomber;
                    if (_d < _minD) then { _minD = _d; _nearest = _x; };
                } forEach _targets;

                _bomber doMove (getPosATL _nearest);
                _bomber setSpeedMode "FULL";

                // 38m icinde alarm verip hedefe kosar
                if (_minD <= 38 && {!_armed}) then {
                    _armed = true;
                    _bomber setBehaviour "COMBAT";
                    _bomber setCombatMode "RED";
                    playSound3D ["A3\Sounds_F\sfx\beep_target.wss", _bomber, false, getPosASL _bomber, 2.8, 1.25, 55];
                };

                // 9m tetik mesafesinde patlar
                if (_minD <= 9.0) exitWith {
                    private _bPos = getPosATL _bomber;
                    _bPos set [2, 0.2];
                    "DemoCharge_Remote_Ammo_Scripted" createVehicle _bPos;
                    "HelicopterExploSmall" createVehicle _bPos;
                    {
                        if (alive _x && {_x != _bomber}) then {
                            _x setDamage 1;
                        };
                    } forEach (nearestObjects [_bPos, ["Man"], 13]);
                    {
                        if (alive _x) then {
                            _x setDamage ((damage _x + 0.7) min 1);
                        };
                    } forEach (nearestObjects [_bPos, ["Car", "Truck"], 11]);
                    _bomber setDamage 1;
                };
            };
            sleep 1.0;
        };
    };
};

// 2. SADECE OPFOR ICIN YOL KENARI EYP (IED) DOSEME
fnc_srvTryPlantOpforRoadIED = {
    params ["_unit"];
    if (isNull _unit || {!alive _unit} || {isPlayer _unit} || {side group _unit != east}) exitWith {};

    DOCTRINE_PlantedIEDs = DOCTRINE_PlantedIEDs select { !isNull _x && {alive _x} };
    if (count DOCTRINE_PlantedIEDs >= DOCTRINE_MaxIEDs) exitWith {};

    private _uPos = getPosATL _unit;
    private _nearRoads = _uPos nearRoads 65;
    if (count _nearRoads == 0) exitWith {};

    private _road = selectRandom _nearRoads;
    private _roadPos = getPosATL _road;

    // Oyuncunun gozu onunde olusmasin (en az 85m uzakta yola tuzaklansin)
    if (({ (_x distance2D _roadPos) < 85 } count allPlayers) > 0) exitWith {};
    if (({ (_x distance2D _roadPos) < 60 } count DOCTRINE_PlantedIEDs) > 0) exitWith {};

    // createMine CfgVehicles (mayin nesne sinifi) ister; "*_Remote_Ammo" adlari CfgAmmo'dadir
    // (RPT: "No entry CfgVehicles.IEDLandSmall_Remote_Ammo" - mayin hic olusmuyordu)
    private _iedClasses = ["IEDLandSmall_F", "IEDUrbanSmall_F"] select { isClass (configFile >> "CfgVehicles" >> _x) };
    if (_iedClasses isEqualTo []) exitWith {};
    private _iedType = selectRandom _iedClasses;
    private _iedPos = _roadPos getPos [1.2 + random 2.5, random 360];
    _iedPos set [2, 0];

    private _ied = createMine [_iedType, _iedPos, [], 0];
    if (isNull _ied) exitWith {};
    east revealMine _ied;
    DOCTRINE_PlantedIEDs pushBack _ied;

    // Komutali / yakinlik tetikleyicisi (BLUFOR piyade veya araci 7m yaklasinca infilak eder)
    [_ied] spawn {
        params ["_mine"];
        while {!isNull _mine && {alive _mine}} do {
            private _nearBlufor = (nearestObjects [getPosATL _mine, ["Man", "Car", "Truck", "Wheeled_APC_F", "Tank"], 7.0]) select {
                alive _x && {side _x == west}
            };
            if (count _nearBlufor > 0) exitWith {
                private _mPos = getPosATL _mine;
                deleteVehicle _mine;
                "IEDLandBig_Remote_Ammo" createVehicle _mPos;
                "HelicopterExploBig" createVehicle _mPos;
                {
                    if (alive _x) then {
                        _x setDamage ((damage _x + 0.9) min 1);
                    };
                } forEach (nearestObjects [_mPos, ["Man", "Car", "Truck"], 17]);
            };
            sleep 0.75;
        };
    };
};

// 3. OPFOR KAFA CIKARMAMA & ISABET YERINE YOGUN DESTEK/BASKI ATISI DONGUSU
fnc_srvAttachOpforSuppressAndCoverAI = {
    params ["_unit"];
    if (_unit getVariable ["DOC_OpforLoopActive", false]) exitWith {};
    _unit setVariable ["DOC_OpforLoopActive", true];

    [_unit] spawn {
        params ["_u"];
        while {!isNull _u && {alive _u}} do {
            if (!(_u getVariable ["DOC_IsBomber", false])) then {
                private _underFire = (getSuppression _u) > 0.15;
                private _inCombat = (behaviour _u == "COMBAT");

                if (_underFire || _inCombat) then {
                    // Full kafa cikarmama: ates altinda yere yat veya cok, ayakta durma
                    if (_underFire) then {
                        _u setUnitPos "DOWN";
                    } else {
                        _u setUnitPos "MIDDLE";
                    };

                    // Isabet yerine yogun destek/baski atisi (suppressive fire) zorlamasi
                    private _target = _u findNearestEnemy (getPosATL _u);
                    if (!isNull _target && {alive _target} && {(_u distance2D _target) < 420}) then {
                        _u doSuppressiveFire _target;
                    };
                } else {
                    _u setUnitPos "AUTO";
                };
            };
            sleep (2.5 + random 2.0);
        };
    };
};

// 4. BLUFOR AMERIKAN OZEL KUVVETLER (SOF) DOKTRINI (AZ KISIYLE COK DUSMANA MEYDAN OKUMA)
fnc_srvApplyUSSOFDoctrine = {
    params ["_u"];
    // Cok yuksek isabet orani, sifira yakin titreme ve anlik hedef tespiti
    _u setSkill ["aimingAccuracy", 0.86 + random 0.10];
    _u setSkill ["aimingShake", 0.92 + random 0.06];
    _u setSkill ["aimingSpeed", 0.88 + random 0.10];
    _u setSkill ["spotDistance", 0.92 + random 0.06];
    _u setSkill ["spotTime", 0.90 + random 0.08];
    _u setSkill ["reloadSpeed", 0.88 + random 0.10];
    _u setSkill ["courage", 1.0];
    _u setSkill ["commanding", 0.95];
    _u setSkill ["general", 0.92];

    // Sayica az olsalar bile asla geri kacmazlar ve paniklemezler
    _u allowFleeing 0;
    _u setCustomAimCoef 0.25;
    _u setUnitRecoilCoefficient 0.45;
};

// 5. ANA DOKTRIN YONETICI DONGUSU
[] spawn {
    sleep 2;
    while {true} do {
        DOCTRINE_ProcessedUnits = DOCTRINE_ProcessedUnits select { !isNull _x && {alive _x} };
        DOCTRINE_ActiveBombers = DOCTRINE_ActiveBombers select { !isNull _x && {alive _x} };

        {
            private _u = _x;
            if (!isPlayer _u && {alive _u} && {!(_u in DOCTRINE_ProcessedUnits)}) then {
                DOCTRINE_ProcessedUnits pushBack _u;
                private _side = side group _u;

                if (_side == west) then {
                    // BLUFOR: Amerikan Ozel Kuvvetleri (US SOF) Doktrini
                    [_u] call fnc_srvApplyUSSOFDoctrine;
                };

                if (_side == east) then {
                    // OPFOR: Gercek Hayat Terorist / Gerilla Doktrini
                    // Dusuk isabet, yuksek baski atisi, kafa cikarmama, EYP ve Canli Bomba
                    _u setSkill ["aimingAccuracy", 0.14 + random 0.08];
                    _u setSkill ["aimingShake", 0.25 + random 0.15];
                    _u setSkill ["aimingSpeed", 0.55 + random 0.15];
                    _u setSkill ["spotDistance", 0.78 + random 0.15];
                    _u setSkill ["spotTime", 0.75 + random 0.15];
                    _u setSkill ["courage", 0.90];
                    _u setSkill ["commanding", 0.82];
                    _u setSkill ["general", 0.65];
                    _u allowFleeing 0.05;
                    _u setCustomAimCoef 1.85;

                    [_u] call fnc_srvAttachOpforSuppressAndCoverAI;

                    // Canli bomba veya yol kenari EYP gorevlendirmesi
                    if (count DOCTRINE_ActiveBombers < DOCTRINE_MaxBombers && {random 1 < 0.16}) then {
                        [_u] call fnc_srvMakeOpforSuicideBomber;
                    } else {
                        if (random 1 < 0.30) then {
                            [_u] call fnc_srvTryPlantOpforRoadIED;
                        };
                    };
                };
            };
        } forEach allUnits;

        sleep 6;
    };
};
