// ============================================================================
// SILAHLI DRONE (UCAV / AC-130 GUNSHIP) TERMAL KAMERA & LAZERSIZ ATIS SISTEMI
// Kisayol: [Num /] veya Fare Tekerlegi Menusu
// Ozellikler:
// 1. Ust kameradan sabit (FIXED_OVERHEAD) ve dusman konumuna odakli (ENEMY_FOCUS) modlar
// 2. CoD AC-130 Gunship / Mobil Drone oyunlari gibi FLIR termal goruntu (White-Hot / Black-Hot)
// 3. Lazer isaretleyici olmadan baktiginiz / nisan aldiginiz her noktaya aninda
//    25mm Gatling, 40mm Bofors, 105mm Obus, Hellfire veya GBU-12 atisi
// ============================================================================

if (!hasInterface) exitWith {};

DRONE_CamActive      = false;
DRONE_Camera         = objNull;
DRONE_Mode           = "ENEMY_FOCUS"; // "ENEMY_FOCUS", "FIXED_OVERHEAD", "PLAYER_OVERHEAD"
DRONE_ThermalIndex   = 0;             // 0: White-Hot FLIR, 1: Black-Hot FLIR, 2: NVG, 3: Normal
DRONE_Altitude       = 220;           // 120, 220, 350, 500 metre
DRONE_ZoomFov        = 0.55;          // 0.75 (1x) -> 0.08 (9x)
DRONE_WeaponSlot     = 2;             // 1: 25mm, 2: 40mm, 3: 105mm, 4: Hellfire, 5: GBU-12
DRONE_ShowEnemyBoxes = true;
DRONE_LastFireTime   = 0;
DRONE_FocusPos       = [0, 0, 0];
DRONE_FocusedEnemy   = objNull;
DRONE_EnemyIndex     = 0;

// Silah bilgileri: [Ad, Mermi Sinifi, Atis Araligi (sn), Sacilma (m), Hiz (m/s), Ses]
DRONE_Weapons = [
    ["25mm GATLING TOPU", "B_25mm", 0.08, 2.5, 420, "A3\Sounds_F\arsenal\weapons_vehicles\gatling_30mm\30mm_01_burst.wss"],
    ["40mm BOFORS PATLAYICI TOP", "B_40mm_GPR_Tracer_Red", 0.35, 3.0, 380, "A3\Sounds_F\arsenal\weapons_vehicles\cannon_40mm\autocannon_40mm_body_01.wss"],
    ["105mm AC-130 OBUS TOPU", "Sh_105mm_HEAT_MP", 1.80, 4.5, 340, "A3\Sounds_F\arsenal\weapons_vehicles\cannon_120mm\cannon_120mm_shot_01.wss"],
    ["AGM-114 HELLFIRE FUZESI", "M_Scalpel_AT", 1.50, 1.5, 290, "A3\Sounds_F\arsenal\weapons_vehicles\missiles\Missile_AT_02.wss"],
    ["GBU-12 LAZERSIZ HAVA BOMBASI", "Bo_GBU12_LGB", 2.50, 5.0, 180, "A3\Sounds_F\arsenal\weapons_vehicles\missiles\Missile_AA_01.wss"]
];

// Sahadaki canli dusmanlari bul
fnc_droneGetEnemyTargets = {
    private _mySide = side group player;
    private _enemies = [];
    {
        if (alive _x && {_x != player} && {[_mySide, side group _x] call BIS_fnc_sideIsEnemy}) then {
            if ((_x distance2D player) < 4500) then {
                _enemies pushBack _x;
            };
        };
    } forEach allUnits;

    _enemies = [_enemies, [], { _x distance2D player }, "ASCEND"] call BIS_fnc_sortBy;
    _enemies
};

// Dusman konumuna gore odak noktasi sec
fnc_dronePickEnemyFocus = {
    params [["_advanceIndex", false]];
    private _enemies = [] call fnc_droneGetEnemyTargets;
    if (count _enemies == 0) exitWith {
        DRONE_FocusedEnemy = objNull;
        private _mPos = getMarkerPos "SBX_ActiveSectorMark";
        if !(_mPos isEqualTo [0, 0, 0]) then {
            DRONE_FocusPos = [_mPos select 0, _mPos select 1, 0];
        } else {
            DRONE_FocusPos = player getPos [180, getDir player];
            DRONE_FocusPos set [2, 0];
        };
        DRONE_FocusPos
    };

    if (_advanceIndex) then {
        DRONE_EnemyIndex = (DRONE_EnemyIndex + 1) mod (count _enemies);
    } else {
        if (DRONE_EnemyIndex >= count _enemies) then { DRONE_EnemyIndex = 0; };
    };

    private _tgt = _enemies select DRONE_EnemyIndex;
    DRONE_FocusedEnemy = _tgt;
    private _p = getPosATL _tgt;
    DRONE_FocusPos = [_p select 0, _p select 1, 0];
    DRONE_FocusPos
};

// Termal / Gorus modunu uygula
fnc_droneApplyVision = {
    if (!DRONE_CamActive) exitWith {};
    switch (DRONE_ThermalIndex) do {
        case 0: {
            false setCamUseTi 0;
            camUseNVG false;
            true setCamUseTi 0; // White-Hot FLIR
        };
        case 1: {
            false setCamUseTi 0;
            camUseNVG false;
            true setCamUseTi 1; // Black-Hot FLIR
        };
        case 2: {
            false setCamUseTi 0;
            camUseNVG true;
        };
        default {
            false setCamUseTi 0;
            camUseNVG false;
        };
    };
};

// Nisangahin tam merkezinin (screenToWorld [0.5, 0.5]) baktigi 3D noktayi ve altindaki dusmani bul
fnc_droneGetAimData = {
    if (isNull DRONE_Camera) exitWith { [[0, 0, 0], [0, 0, 0], objNull] };

    private _camPosASL = getPosASL DRONE_Camera;
    private _dirVec = vectorNormalized (vectorDir DRONE_Camera);
    private _endPosASL = _camPosASL vectorAdd (_dirVec vectorMultiply 5000);

    private _targetASL = [];
    private _hits = lineIntersectsSurfaces [_camPosASL, _endPosASL, DRONE_Camera, player, true, 1, "GEOM", "FIRE"];
    if (count _hits > 0) then {
        _targetASL = (_hits select 0) select 0;
    } else {
        private _wPos = screenToWorld [0.5, 0.5];
        if !(_wPos isEqualTo [0, 0, 0]) then {
            _targetASL = AGLToASL _wPos;
        } else {
            private _dz = _dirVec select 2;
            if (_dz < -0.01) then {
                private _camATL = getPosATL DRONE_Camera;
                private _t = -((_camATL select 2) / _dz);
                _targetASL = ATLToASL [
                    (_camATL select 0) + ((_dirVec select 0) * _t),
                    (_camATL select 1) + ((_dirVec select 1) * _t),
                    0
                ];
            } else {
                _targetASL = ATLToASL DRONE_FocusPos;
            };
        };
    };

    private _targetATL = ASLToATL _targetASL;

    // Nisangah merkezine 14m yaricaptaki en yakin canli dusmana otomatik nokta kilidi
    private _mySide = side group player;
    private _lockedEnemy = objNull;
    private _bestDist = 14;
    {
        if (alive _x && {[_mySide, side group _x] call BIS_fnc_sideIsEnemy}) then {
            private _d = _x distance2D _targetATL;
            if (_d < _bestDist) then {
                _bestDist = _d;
                _lockedEnemy = _x;
            };
        };
    } forEach (nearestObjects [_targetATL, ["CAManBase", "LandVehicle", "Air"], 16]);

    if (!isNull _lockedEnemy) then {
        _targetASL = getPosASL _lockedEnemy;
        _targetATL = getPosATL _lockedEnemy;
    };

    [_targetATL, _targetASL, _lockedEnemy]
};

fnc_droneGetAimWorldPos = {
    private _data = [] call fnc_droneGetAimData;
    _data select 0
};

// Tam baktigin noktaya / kilitlenen dusmanin tam ustune secili muhimmati gudumlu olarak atesle
fnc_droneFireAtAim = {
    if (!DRONE_CamActive || {isNull DRONE_Camera}) exitWith {};

    private _wepData = DRONE_Weapons select (DRONE_WeaponSlot - 1);
    _wepData params ["_wepName", "_ammoClass", "_cooldown", "_spread", "_speed", "_soundPath"];

    if ((diag_tickTime - DRONE_LastFireTime) < _cooldown) exitWith {};
    DRONE_LastFireTime = diag_tickTime;

    private _aimData = [] call fnc_droneGetAimData;
    _aimData params ["_targetATL", "_targetASL", "_lockedEnemy"];
    if (_targetATL isEqualTo [0, 0, 0]) exitWith {};

    // GBU-12 ve Hellfire sifir sapma (0m) ile tam baktigin noktaya / dusmanin ustune duser
    private _isGuidedOrdnance = (DRONE_WeaponSlot in [4, 5]);
    private _effSpread = if (_isGuidedOrdnance) then { 0 } else { _spread * 0.45 };

    private _impactATL = [
        (_targetATL select 0) + ((random (_effSpread * 2)) - _effSpread),
        (_targetATL select 1) + ((random (_effSpread * 2)) - _effSpread),
        (_targetATL select 2)
    ];
    private _impactASL = if (_isGuidedOrdnance) then { _targetASL } else { ATLToASL _impactATL };

    private _camPosASL = getPosASL DRONE_Camera;
    private _camDir = vectorNormalized (vectorDir DRONE_Camera);
    private _spawnASL = _camPosASL vectorAdd (_camDir vectorMultiply 6);
    private _spawnATL = ASLToATL _spawnASL;

    private _dir = vectorNormalized (_impactASL vectorDiff _spawnASL);
    private _proj = createVehicle [_ammoClass, _spawnATL, [], 0, "CAN_COLLIDE"];
    _proj setPosASL _spawnASL;
    _proj setVectorDirAndUp [_dir, [0, 0, 1]];
    _proj setVelocity (_dir vectorMultiply _speed);

    // Hellfire (Slot 4) ve GBU-12 (Slot 5) icin aktif terminal gudum: kesinlikle uzaga gitmez, tam hedefin ustune iner
    if (_isGuidedOrdnance && {!isNull _proj}) then {
        [_proj, _impactASL, _lockedEnemy, _speed] spawn {
            params ["_missile", "_destASL", "_tObj", "_spd"];
            private _startTime = diag_tickTime;
            while {alive _missile && {(diag_tickTime - _startTime) < 12}} do {
                if (!isNull _tObj && {alive _tObj}) then {
                    _destASL = getPosASL _tObj;
                };
                private _curASL = getPosASL _missile;
                private _dist = _curASL distance _destASL;

                if (_dist <= 4.5) exitWith {
                    _missile setPosASL _destASL;
                    private _blastATL = ASLToATL _destASL;
                    triggerAmmo _missile;
                    [_blastATL, 38, 1.35] remoteExec ["fnc_ragdollHandleBlastImpulse", 0];
                };

                private _vec = vectorNormalized (_destASL vectorDiff _curASL);
                _missile setVectorDirAndUp [_vec, [0, 0, 1]];
                _missile setVelocity (_vec vectorMultiply _spd);
                sleep 0.015;
            };
        };
    };

    // RPT: "Sound: Error: File: ...Missile_AA_01.wss / Missile_AT_02.wss / cannon_120mm_shot_01.wss not found"
    // (silah tablosundaki 3 ses dosyasi vanilla'da yok). Dosya yoksa ses atlanir, hata spam'i yazilmaz.
    if (_soundPath != "" && {fileExists _soundPath}) then {
        playSound3D [_soundPath, player, false, getPosASL player, 1.4, 1.0, 50];
    };
    addCamShake [1.2, 0.18, 18];
};

// HUD telemetri metinlerini guncelle
fnc_droneUpdateHud = {
    private _hud = uiNamespace getVariable ["DRONE_HudDisplay", displayNull];
    if (isNull _hud) exitWith {};

    private _modeTxt = switch (DRONE_Mode) do {
        case "ENEMY_FOCUS": { "DUSMAN ODAKLI" };
        case "FIXED_OVERHEAD": { "UST KAMERA SABIT" };
        default { "OYUNCU DESTEK" };
    };
    private _visTxt = switch (DRONE_ThermalIndex) do {
        case 0: { "TERMAL (WHITE-HOT)" };
        case 1: { "TERMAL (BLACK-HOT)" };
        case 2: { "GECE GORUSU (NVG)" };
        default { "NORMAL GORUNTU" };
    };
    private _zoomMult = round ((0.75 / DRONE_ZoomFov) * 10) / 10;
    private _altNow = if (!isNull DRONE_Camera) then { round ((getPosATL DRONE_Camera) select 2) } else { DRONE_Altitude };

    (_hud displayCtrl 99911) ctrlSetText format [
        "  [UCAV-130 GUNSHIP FLIR]  MOD: %1  |  GORUS: %2  |  IRTIFA: %3m  |  ZOOM: %4x",
        _modeTxt, _visTxt, _altNow, _zoomMult
    ];

    private _aimPos = [] call fnc_droneGetAimWorldPos;
    private _mySide = side group player;
    private _nearEnemies = { alive _x && {[_mySide, side group _x] call BIS_fnc_sideIsEnemy} && {(_x distance2D _aimPos) < 45} } count allUnits;
    (_hud displayCtrl 99912) ctrlSetText format [
        "GRID: %1  |  BOLGEDEKI DUSMAN: %2  |  LAZERSIZ SERBEST ATIS",
        mapGridPosition _aimPos, _nearEnemies
    ];

    private _wepList = ["[1] 25mm GATLING", "[2] 40mm BOFORS", "[3] 105mm OBUS", "[4] HELLFIRE FUZE", "[5] GBU-12 BOMBA"];
    private _bar = "  ";
    {
        if ((_forEachIndex + 1) == DRONE_WeaponSlot) then {
            _bar = _bar + format [">> %1 <<   ", _x];
        } else {
            _bar = _bar + format ["%1   ", _x];
        };
    } forEach _wepList;
    (_hud displayCtrl 99913) ctrlSetText _bar;
};

// Drone kamerasini baslat
fnc_droneEnterCamera = {
    params [["_startMode", ""]];
    private _charges = missionNamespace getVariable ["TOWER_DroneCharges", 0];
    if (_charges <= 0) exitWith {
        [player] remoteExec ["fnc_srvEnsureRadioTowerTask", 2];
        hint "DRONE SINYALI KILITLI! Once bir Radyo Kulesi ele gecirmelisiniz.";
    };
    missionNamespace setVariable ["TOWER_DroneCharges", (_charges - 1) max 0, true];
    systemChat format ["[DRONE SISTEMI] Radyo Kulesi baglantisi kullanildi! Kalan Drone Kamerasi hakki: %1", (_charges - 1) max 0];

    if (_startMode != "") then { DRONE_Mode = _startMode; };

    if (DRONE_CamActive) then {
        [] call fnc_droneExitCamera;
    };

    switch (DRONE_Mode) do {
        case "ENEMY_FOCUS": {
            [false] call fnc_dronePickEnemyFocus;
        };
        case "PLAYER_OVERHEAD": {
            private _p = getPosATL player;
            DRONE_FocusPos = [_p select 0, _p select 1, 0];
        };
        default {
            private _enemies = [] call fnc_droneGetEnemyTargets;
            if (count _enemies > 0) then {
                private _ep = getPosATL (_enemies select 0);
                DRONE_FocusPos = [_ep select 0, _ep select 1, 0];
            } else {
                private _fp = player getPos [140, getDir player];
                DRONE_FocusPos = [_fp select 0, _fp select 1, 0];
            };
        };
    };

    private _camStartPos = [
        (DRONE_FocusPos select 0),
        (DRONE_FocusPos select 1) - (DRONE_Altitude * 0.42),
        DRONE_Altitude
    ];

    DRONE_Camera = "camera" camCreate _camStartPos;
    DRONE_Camera cameraEffect ["Internal", "BACK"];
    DRONE_Camera camSetTarget [DRONE_FocusPos select 0, DRONE_FocusPos select 1, 1.0];
    DRONE_Camera camSetFov DRONE_ZoomFov;
    DRONE_Camera camCommit 0;
    showCinemaBorder false;

    DRONE_CamActive = true;
    [] call fnc_droneApplyVision;

    99910 cutRsc ["DRONE_GunshipHUD", "PLAIN", 0];
    [] call fnc_droneUpdateHud;

    if (!isNil "DRONE_MouseMoveEH") then { (findDisplay 46) displayRemoveEventHandler ["MouseMoving", DRONE_MouseMoveEH]; };
    if (!isNil "DRONE_MouseBtnEH") then { (findDisplay 46) displayRemoveEventHandler ["MouseButtonDown", DRONE_MouseBtnEH]; };
    if (!isNil "DRONE_MouseWheelEH") then { (findDisplay 46) displayRemoveEventHandler ["MouseZChanged", DRONE_MouseWheelEH]; };
    if (!isNil "DRONE_CamKeyEH") then { (findDisplay 46) displayRemoveEventHandler ["KeyDown", DRONE_CamKeyEH]; };

    DRONE_MouseMoveEH = (findDisplay 46) displayAddEventHandler ["MouseMoving", {
        params ["_ctrl", "_dx", "_dy"];
        if (!DRONE_CamActive) exitWith {};
        private _sens = 2.8 * (DRONE_ZoomFov / 0.55);
        DRONE_FocusPos set [0, (DRONE_FocusPos select 0) + (_dx * _sens)];
        DRONE_FocusPos set [1, (DRONE_FocusPos select 1) - (_dy * _sens)];
    }];

    DRONE_MouseBtnEH = (findDisplay 46) displayAddEventHandler ["MouseButtonDown", {
        params ["_ctrl", "_btn"];
        if (!DRONE_CamActive) exitWith { false };
        if (_btn == 0) exitWith {
            [] call fnc_droneFireAtAim;
            true
        };
        if (_btn == 1) exitWith {
            DRONE_ZoomFov = if (DRONE_ZoomFov > 0.40) then { 0.24 } else { if (DRONE_ZoomFov > 0.16) then { 0.11 } else { 0.65 } };
            DRONE_Camera camSetFov DRONE_ZoomFov;
            DRONE_Camera camCommit 0.12;
            [] call fnc_droneUpdateHud;
            true
        };
        false
    }];

    DRONE_MouseWheelEH = (findDisplay 46) displayAddEventHandler ["MouseZChanged", {
        params ["_ctrl", "_scroll"];
        if (!DRONE_CamActive) exitWith { false };
        if (_scroll > 0) then {
            DRONE_ZoomFov = (DRONE_ZoomFov - 0.08) max 0.08;
        } else {
            DRONE_ZoomFov = (DRONE_ZoomFov + 0.08) min 0.85;
        };
        DRONE_Camera camSetFov DRONE_ZoomFov;
        DRONE_Camera camCommit 0.08;
        [] call fnc_droneUpdateHud;
        true
    }];

    DRONE_CamKeyEH = (findDisplay 46) displayAddEventHandler ["KeyDown", {
        params ["_ctrl", "_dik"];
        if (!DRONE_CamActive) exitWith { false };

        switch (_dik) do {
            case 2: { DRONE_WeaponSlot = 1; [] call fnc_droneUpdateHud; true };
            case 3: { DRONE_WeaponSlot = 2; [] call fnc_droneUpdateHud; true };
            case 4: { DRONE_WeaponSlot = 3; [] call fnc_droneUpdateHud; true };
            case 5: { DRONE_WeaponSlot = 4; [] call fnc_droneUpdateHud; true };
            case 6: { DRONE_WeaponSlot = 5; [] call fnc_droneUpdateHud; true };
            case 57: { [] call fnc_droneFireAtAim; true };
            case 49: {
                DRONE_ThermalIndex = (DRONE_ThermalIndex + 1) mod 4;
                [] call fnc_droneApplyVision;
                [] call fnc_droneUpdateHud;
                true
            };
            case 20: {
                DRONE_Mode = "ENEMY_FOCUS";
                [true] call fnc_dronePickEnemyFocus;
                [] call fnc_droneUpdateHud;
                true
            };
            case 50: {
                DRONE_Mode = if (DRONE_Mode == "FIXED_OVERHEAD") then { "ENEMY_FOCUS" } else { "FIXED_OVERHEAD" };
                if (DRONE_Mode == "ENEMY_FOCUS") then { [false] call fnc_dronePickEnemyFocus; };
                [] call fnc_droneUpdateHud;
                true
            };
            case 46: {
                DRONE_ShowEnemyBoxes = !DRONE_ShowEnemyBoxes;
                true
            };
            case 78: {
                DRONE_ZoomFov = (DRONE_ZoomFov - 0.08) max 0.08;
                DRONE_Camera camSetFov DRONE_ZoomFov;
                DRONE_Camera camCommit 0.08;
                [] call fnc_droneUpdateHud;
                true
            };
            case 74: {
                DRONE_ZoomFov = (DRONE_ZoomFov + 0.08) min 0.85;
                DRONE_Camera camSetFov DRONE_ZoomFov;
                DRONE_Camera camCommit 0.08;
                [] call fnc_droneUpdateHud;
                true
            };
            case 14;
            case 1: {
                [] call fnc_droneExitCamera;
                true
            };
            default { false };
        };
    }];

    if (!isNil "DRONE_EachFrameEH") then {
        removeMissionEventHandler ["EachFrame", DRONE_EachFrameEH];
    };
    DRONE_EachFrameEH = addMissionEventHandler ["EachFrame", {
        if (!DRONE_CamActive || {isNull DRONE_Camera} || {!alive player}) exitWith {
            if (DRONE_CamActive) then { [] call fnc_droneExitCamera; };
        };

        private _moveSpd = 2.6 * (DRONE_ZoomFov / 0.55);
        if (inputAction "MoveForward" > 0) then { DRONE_FocusPos set [1, (DRONE_FocusPos select 1) + _moveSpd]; };
        if (inputAction "MoveBack" > 0) then { DRONE_FocusPos set [1, (DRONE_FocusPos select 1) - _moveSpd]; };
        if (inputAction "TurnLeft" > 0 || {inputAction "MoveLeft" > 0}) then { DRONE_FocusPos set [0, (DRONE_FocusPos select 0) - _moveSpd]; };
        if (inputAction "TurnRight" > 0 || {inputAction "MoveRight" > 0}) then { DRONE_FocusPos set [0, (DRONE_FocusPos select 0) + _moveSpd]; };

        if (inputAction "fire" > 0 || {inputAction "defaultAction" > 0}) then {
            [] call fnc_droneFireAtAim;
        };

        if (DRONE_Mode == "ENEMY_FOCUS" && {!isNull DRONE_FocusedEnemy} && {alive DRONE_FocusedEnemy}) then {
            private _ep = getPosATL DRONE_FocusedEnemy;
            private _curX = DRONE_FocusPos select 0;
            private _curY = DRONE_FocusPos select 1;
            if (([_curX, _curY, 0] distance2D _ep) < 65) then {
                DRONE_FocusPos set [0, _curX + (((_ep select 0) - _curX) * 0.04)];
                DRONE_FocusPos set [1, _curY + (((_ep select 1) - _curY) * 0.04)];
            };
        };

        private _camPos = if (DRONE_Mode == "FIXED_OVERHEAD") then {
            [
                (DRONE_FocusPos select 0),
                (DRONE_FocusPos select 1) - (DRONE_Altitude * 0.25),
                DRONE_Altitude
            ]
        } else {
            [
                (DRONE_FocusPos select 0),
                (DRONE_FocusPos select 1) - (DRONE_Altitude * 0.48),
                DRONE_Altitude
            ]
        };

        DRONE_Camera setPosATL _camPos;
        DRONE_Camera camSetTarget [DRONE_FocusPos select 0, DRONE_FocusPos select 1, 1.0];
        DRONE_Camera camCommit 0;

        if (DRONE_ShowEnemyBoxes) then {
            private _mySide = side group player;
            {
                if (alive _x && {[_mySide, side group _x] call BIS_fnc_sideIsEnemy} && {(_x distance2D DRONE_FocusPos) < 650}) then {
                    private _pos3D = _x modelToWorldVisual [0, 0, 1.1];
                    drawIcon3D [
                        "\A3\ui_f\data\igui\cfg\cursors\select_target_ca.paa",
                        [1, 0.25, 0.2, 0.85],
                        _pos3D,
                        0.75,
                        0.75,
                        0,
                        format ["%1m", round (_x distance2D DRONE_FocusPos)],
                        1,
                        0.026,
                        "RobotoCondensed"
                    ];
                };
            } forEach allUnits;
        };
    }];

    [] spawn {
        while {DRONE_CamActive} do {
            [] call fnc_droneUpdateHud;
            sleep 0.2;
        };
    };
};

// Drone kamerasindan cikis
fnc_droneExitCamera = {
    DRONE_CamActive = false;

    if (!isNil "DRONE_EachFrameEH") then {
        removeMissionEventHandler ["EachFrame", DRONE_EachFrameEH];
        DRONE_EachFrameEH = nil;
    };
    if (!isNil "DRONE_MouseMoveEH") then { (findDisplay 46) displayRemoveEventHandler ["MouseMoving", DRONE_MouseMoveEH]; DRONE_MouseMoveEH = nil; };
    if (!isNil "DRONE_MouseBtnEH") then { (findDisplay 46) displayRemoveEventHandler ["MouseButtonDown", DRONE_MouseBtnEH]; DRONE_MouseBtnEH = nil; };
    if (!isNil "DRONE_MouseWheelEH") then { (findDisplay 46) displayRemoveEventHandler ["MouseZChanged", DRONE_MouseWheelEH]; DRONE_MouseWheelEH = nil; };
    if (!isNil "DRONE_CamKeyEH") then { (findDisplay 46) displayRemoveEventHandler ["KeyDown", DRONE_CamKeyEH]; DRONE_CamKeyEH = nil; };

    99910 cutText ["", "PLAIN"];
    false setCamUseTi 0;
    camUseNVG false;

    if (!isNull DRONE_Camera) then {
        DRONE_Camera cameraEffect ["Terminate", "BACK"];
        camDestroy DRONE_Camera;
        DRONE_Camera = objNull;
    };
    player switchCamera "INTERNAL";
};

// Kontrol Paneli Fonksiyonlari
fnc_droneCycleThermalMode = {
    DRONE_ThermalIndex = (DRONE_ThermalIndex + 1) mod 4;
    [] call fnc_droneUpdateDialogLabels;
};

fnc_droneCycleAltitude = {
    private _alts = [120, 220, 350, 500];
    private _idx = _alts find DRONE_Altitude;
    DRONE_Altitude = _alts select ((_idx + 1) mod (count _alts));
    [] call fnc_droneUpdateDialogLabels;
};

fnc_droneToggleEnemyMarkers = {
    DRONE_ShowEnemyBoxes = !DRONE_ShowEnemyBoxes;
    [] call fnc_droneUpdateDialogLabels;
};

fnc_droneSelectWeapon = {
    params ["_slot"];
    DRONE_WeaponSlot = _slot;
    [] call fnc_droneUpdateDialogLabels;
};

fnc_droneUpdateDialogLabels = {
    private _disp = findDisplay 99900;
    if (isNull _disp) exitWith {};

    private _visName = switch (DRONE_ThermalIndex) do {
        case 0: { "WHITE-HOT (BEYAZ SICAK)" };
        case 1: { "BLACK-HOT (SIYAH SICAK)" };
        case 2: { "GECE GORUSU (NVG)" };
        default { "NORMAL GORUNTU" };
    };
    (_disp displayCtrl 99930) ctrlSetText format ["TERMAL MODU: %1", _visName];
    (_disp displayCtrl 99931) ctrlSetText format ["DRONE IRTIFASI: %1m", DRONE_Altitude];
    (_disp displayCtrl 99932) ctrlSetText (if (DRONE_ShowEnemyBoxes) then { "DUSMAN TERMAL KARE ISARETI: ACIK" } else { "DUSMAN TERMAL KARE ISARETI: KAPALI" });

    private _wepObj = DRONE_Weapons select (DRONE_WeaponSlot - 1);
    private _remCharges = missionNamespace getVariable ["TOWER_DroneCharges", 0];
    (_disp displayCtrl 99901) ctrlSetText format [
        "  Secili: %1  |  Irtifa: %2m  |  Kalan Drone Acma Hakki: %3 (Radyo Kulesi)",
        _wepObj select 0, DRONE_Altitude, _remCharges
    ];
};

fnc_droneOpenDialog = {
    if (DRONE_CamActive) exitWith {
        [] call fnc_droneExitCamera;
    };

    private _charges = missionNamespace getVariable ["TOWER_DroneCharges", 0];
    if (_charges <= 0) exitWith {
        // Kilitliyse oyuncuya uyari ver ve haritada aktif radyo kulesi yoksa yeni radyo kulesi gorevi baslat
        [player] remoteExec ["fnc_srvEnsureRadioTowerTask", 2];
        hint "DRONE SINYALI KILITLI!

Drone panelini ve kamerasini acabilmek icin haritadaki RADYO KULESI ele gecirme gorevini tamamlamalisiniz.
(Her ele gecirilen Radyo Kulesi +1 Drone Kamerasi acma hakki verir!)";
    };

    createDialog "DRONE_ControlDialog";
    [] call fnc_droneUpdateDialogLabels;
};

fnc_droneInitControls = {
    player addAction [
        "<t color='#00FF88' size='1.18'>[SILAHLI DRONE / AC-130 TERMAL KAMERA PANELI (Num /)]</t>",
        { [] call fnc_droneOpenDialog; },
        nil,
        107.5,
        false,
        true,
        "",
        "_this == _target"
    ];

    if (!isNil "DRONE_F12Handler") then {
        (findDisplay 46) displayRemoveEventHandler ["KeyDown", DRONE_F12Handler];
    };
    DRONE_F12Handler = (findDisplay 46) displayAddEventHandler ["KeyDown", {
        params ["_ctrl", "_dik"];
        // DIK_DIVIDE (Numpad /) = 181
        if (_dik == 181 && {alive player}) exitWith {
            if (DRONE_CamActive) then {
                [] call fnc_droneExitCamera;
            } else {
                if (isNull (findDisplay 99900)) then {
                    [] call fnc_droneOpenDialog;
                } else {
                    closeDialog 0;
                };
            };
            true
        };
        false
    }];
};

call fnc_droneInitControls;
player addEventHandler ["Respawn", {
    [] spawn {
        if (DRONE_CamActive) then { [] call fnc_droneExitCamera; };
        uiSleep 0.7;
        call fnc_droneInitControls;
    };
}];
