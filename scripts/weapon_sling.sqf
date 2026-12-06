// ============================================================================
// TACTICAL FRONT CHEST SLING (v47 - Tam Fix: Sirt Yerine On Gogus Zirh Plakasi)
// - Silahi sirt/canta bolgesine asmayi tamamen engeller.
// - Karakterin model ekseninde (+Y = On Gogus) dogrudan Plate Carrier on
//   plakasinin uzerine (dipcik sag omuzda, namlu capraz asagi-sola) kilitler.
// - Hizli tus: [H] (DIK 35) veya Fare Tekerlegi Menusu
// ============================================================================

if (!hasInterface) exitWith {};

fnc_frontSlingApplyTransform = {
    params ["_unit", "_holder"];
    if (isNull _unit || {isNull _holder}) exitWith {};

    private _hasVest = (vest _unit) != "";
    private _st = stance _unit;

    // Karakter model uzayi (followBone = false):
    // +X = Saga, +Y = Ileri (On Gogus Zirhi), +Z = Yukari
    private _yFront = if (_hasVest) then { 0.175 } else { 0.125 };
    private _zHeight = switch (_st) do {
        case "CROUCH": { -0.06 };
        case "PRONE":  { -0.03 };
        default        { -0.04 };
    };

    // Gogus zirhinin tam on orta plakasi (dipcik sag omuzda, namlu asagi-sola)
    _holder attachTo [_unit, [0.025, _yFront, _zHeight], "Spine3", false];
    _holder setVectorDirAndUp [
        [0.40, 0.05, -0.915],
        [0.10, 0.992, 0.080]
    ];
};

fnc_frontSlingAttach = {
    params ["_unit", ["_silent", false]];
    if (!alive _unit) exitWith {};
    if (_unit getVariable ["FS_Active", false]) exitWith {};

    private _prim = primaryWeapon _unit;
    if (_prim == "") exitWith {
        if (!_silent) then {
            hint "Zirha asilacak birincil silah bulunamadi!";
        };
    };

    private _oldHolder = _unit getVariable ["FS_Holder", objNull];
    if (!isNull _oldHolder) then {
        detach _oldHolder;
        deleteVehicle _oldHolder;
    };

    private _items = primaryWeaponItems _unit;
    private _mags = primaryWeaponMagazine _unit;
    private _ammo = _unit ammo _prim;

    _unit setVariable ["FS_SavedWeapon", [_prim, _items, _mags, _ammo], true];
    _unit removeWeapon _prim;

    private _holder = createVehicle ["WeaponHolderSimulated", [0,0,0], [], 0, "CAN_COLLIDE"];
    _holder enableSimulation false;
    _holder allowDamage false;

    private _magEntry = if (count _mags > 0 && {(_mags select 0) != ""}) then {
        [_mags select 0, _ammo]
    } else {
        []
    };

    _holder addWeaponWithAttachmentsCargoGlobal [
        [
            _prim,
            _items param [0, ""],
            _items param [1, ""],
            _items param [2, ""],
            _magEntry,
            [],
            _items param [3, ""]
        ],
        1
    ];

    [_unit, _holder] call fnc_frontSlingApplyTransform;

    _unit setVariable ["FS_Holder", _holder, true];
    _unit setVariable ["FS_Active", true, true];

    if (!_silent) then {
        systemChat "[TACTICAL SLING] Silah on gogus zirhinin on plakasina alindi (Sirt bos).";
    };
};

fnc_frontSlingDetach = {
    params ["_unit", ["_selectIt", true], ["_silent", false]];
    if (!(_unit getVariable ["FS_Active", false])) exitWith {};

    private _holder = _unit getVariable ["FS_Holder", objNull];
    if (!isNull _holder) then {
        detach _holder;
        deleteVehicle _holder;
    };

    private _saved = _unit getVariable ["FS_SavedWeapon", []];
    if (count _saved == 4) then {
        _saved params ["_prim", "_items", "_mags", "_ammo"];
        _unit addWeapon _prim;
        {
            if (_x != "") then { _unit addPrimaryWeaponItem _x; };
        } forEach _items;
        if (count _mags > 0 && {(_mags select 0) != ""}) then {
            _unit addWeaponItem [_prim, [_mags select 0, _ammo]];
        };
        if (_selectIt) then {
            _unit selectWeapon _prim;
        };
    };

    _unit setVariable ["FS_Holder", objNull, true];
    _unit setVariable ["FS_SavedWeapon", [], true];
    _unit setVariable ["FS_Active", false, true];

    if (!_silent) then {
        systemChat "[TACTICAL SLING] Silah tekrar ele alindi.";
    };
};

fnc_frontSlingToggle = {
    params ["_unit"];
    if (_unit getVariable ["FS_Active", false]) then {
        [_unit, true, false] call fnc_frontSlingDetach;
    } else {
        [_unit, false] call fnc_frontSlingAttach;
    };
};

fnc_initFrontSling = {
    player addAction [
        "<t color='#FFCC00'>[Tactical Sling: Silahi On Zirha As / Ele Al (H)]</t>",
        { [player] call fnc_frontSlingToggle; },
        nil,
        96,
        false,
        true,
        "",
        "_this == _target && vehicle _this == _this && (primaryWeapon _this != '' || (_this getVariable ['FS_Active', false]))"
    ];

    if (!isNil "FS_KeyHandler") then {
        (findDisplay 46) displayRemoveEventHandler ["KeyDown", FS_KeyHandler];
    };
    FS_KeyHandler = (findDisplay 46) displayAddEventHandler ["KeyDown", {
        params ["_ctrl", "_dikCode"];
        // DIK_H = 35
        if (_dikCode == 35 && {vehicle player == player} && {alive player}) then {
            [player] call fnc_frontSlingToggle;
            true
        } else {
            false
        };
    }];

    // Silahin sirtina/cantaya gitmesini aninda onleyen ve durusa gore hizalayan dongu
    if (!isNil "FS_AutoVestLoop") then {
        terminate FS_AutoVestLoop;
    };
    FS_AutoVestLoop = [] spawn {
        private _lastStance = "";
        while {true} do {
            sleep 0.08;
            if (alive player) then {
                private _inVeh = (vehicle player != player);
                private _curWep = currentWeapon player;
                private _primWep = primaryWeapon player;
                private _isSlung = player getVariable ["FS_Active", false];
                private _h = player getVariable ["FS_Holder", objNull];

                if (_inVeh) then {
                    if (_isSlung && {!isNull _h}) then {
                        _h hideObjectGlobal true;
                    };
                } else {
                    if (_isSlung && {!isNull _h}) then {
                        _h hideObjectGlobal false;
                        private _st = stance player;
                        if (_st != _lastStance) then {
                            _lastStance = _st;
                            [player, _h] call fnc_frontSlingApplyTransform;
                        };
                    };
                    // Silah sirtina atildiysa (_curWep != _primWep) hemen on gogus zirhina al
                    if (!_isSlung && {_primWep != ""} && {_curWep != _primWep}) then {
                        [player, true] call fnc_frontSlingAttach;
                    };
                };
            };
        };
    };
};

waitUntil {!isNull (findDisplay 46)};
call fnc_initFrontSling;

player addEventHandler ["Killed", {
    params ["_unit"];
    private _h = _unit getVariable ["FS_Holder", objNull];
    if (!isNull _h) then { detach _h; deleteVehicle _h; };
    _unit setVariable ["FS_Active", false, true];
}];

player addEventHandler ["Respawn", {
    [] spawn {
        uiSleep 1.2;
        call fnc_initFrontSling;
    };
}];
