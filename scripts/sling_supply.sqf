// ============================================================================
// Havadan Sling-Load Ikmal Paketi Atma Altyapisi
// ============================================================================

if (!isServer) exitWith {};

fnc_spawnSlingSupply = {
    params ["_targetPos"];
    
    private _heliClass = switch (true) do {
        case (isClass (configFile >> "CfgVehicles" >> "B_Heli_Transport_03_F")): {"B_Heli_Transport_03_F"};
        default {"B_Heli_Transport_01_F"};
    };

    private _spawnPos = _targetPos getPos [1100, random 360];
    _spawnPos set [2, 130];

    private _heliArr = [_spawnPos, _spawnPos getDir _targetPos, _heliClass, west] call BIS_fnc_spawnVehicle;
    private _heli = _heliArr select 0;
    private _heliGrp = _heliArr select 2;

    _heli flyInHeight 80;
    _heli allowDamage false;

    private _crate = createVehicle ["B_supplyCrate_F", [_spawnPos select 0, _spawnPos select 1, 115], [], 0, "NONE"];
    clearWeaponCargoGlobal _crate;
    clearMagazineCargoGlobal _crate;
    clearItemCargoGlobal _crate;
    clearBackpackCargoGlobal _crate;

    _crate addMagazineCargoGlobal ["30Rnd_556x45_Stanag", 24];
    _crate addMagazineCargoGlobal ["30Rnd_762x39_Mag_F", 24];
    _crate addMagazineCargoGlobal ["HandGrenade", 12];
    _crate addMagazineCargoGlobal ["SmokeShellGreen", 6];
    _crate addItemCargoGlobal ["FirstAidKit", 12];
    if (isClass (configFile >> "CfgPatches" >> "ace_medical")) then {
        _crate addItemCargoGlobal ["ACE_fieldDressing", 25];
        _crate addItemCargoGlobal ["ACE_morphine", 10];
        _crate addItemCargoGlobal ["ACE_bloodIV_500", 6];
    };

    if !(_heli setSlingLoad _crate) then {
        _crate attachTo [_heli, [0, 0, -4]];
    };

    private _wp = _heliGrp addWaypoint [_targetPos, 0];
    _wp setWaypointType "MOVE";
    _wp setWaypointBehaviour "CARELESS";

    [_heli, _heliGrp, _crate, _targetPos, _spawnPos] spawn {
        params ["_heli", "_heliGrp", "_crate", "_targetPos", "_exitPos"];
        
        waitUntil {sleep 1; (_heli distance2D _targetPos) < 110 || !alive _heli};
        
        if (alive _heli) then {
            if (!isNull (getSlingLoad _heli)) then {
                _heli setSlingLoad objNull;
            } else {
                detach _crate;
            };
            sleep 0.2;
            private _chute = createVehicle ["B_Parachute_02_F", getPosATL _crate, [], 0, "FLY"];
            _chute setPosATL (getPosATL _crate);
            _crate attachTo [_chute, [0, 0, -1]];

            private _smoke = createVehicle ["SmokeShellGreen", getPosATL _crate, [], 0, "NONE"];
            _smoke attachTo [_crate, [0, 0, 0.2]];

            waitUntil {sleep 0.5; (getPosATL _crate select 2) < 2 || isNull _chute};
            detach _crate;
            if (!isNull _chute) then {deleteVehicle _chute;};
        };

        private _wpExit = _heliGrp addWaypoint [_exitPos, 0];
        _wpExit setWaypointType "MOVE";
        waitUntil {sleep 2; (_heli distance2D _exitPos) < 250 || !alive _heli};
        {deleteVehicle _x;} forEach (crew _heli);
        deleteVehicle _heli;
    };
};
