// ============================================================================
// Ates Destegi Altyapisi: Hava Saldirisi (Air Strike) & Havan Topu (Mortar)
// ============================================================================

if (!isServer) exitWith {};

fnc_srvCallAirStrike = {
    params ["_targetPos", ["_caller", objNull]];
    _targetPos set [2, 0];

    if (!isNull _caller) then {
        ["HAVA DESTEGI ONAYLANDI: Jet bolgeye yonlendiriliyor (ETA 15 sn)..."] remoteExec ["hint", _caller];
    };

    private _dir = random 360;
    private _spawnPos = _targetPos getPos [2200, _dir + 180];
    _spawnPos set [2, 320];
    private _exitPos = _targetPos getPos [2500, _dir];
    _exitPos set [2, 400];

    private _jetClass = switch (true) do {
        case (isClass (configFile >> "CfgVehicles" >> "B_Plane_CAS_01_dynamicLoadout_F")): {"B_Plane_CAS_01_dynamicLoadout_F"};
        case (isClass (configFile >> "CfgVehicles" >> "B_Plane_Fighter_01_F")): {"B_Plane_Fighter_01_F"};
        default {"B_Plane_CAS_01_F"};
    };

    private _jetArr = [_spawnPos, _dir, _jetClass, west] call BIS_fnc_spawnVehicle;
    private _jet = _jetArr select 0;
    private _jetGrp = _jetArr select 2;

    _jet allowDamage false;
    _jet flyInHeight 260;
    _jet setVelocityModelSpace [0, 140, 0];

    private _wp1 = _jetGrp addWaypoint [_targetPos, 0];
    _wp1 setWaypointType "MOVE";
    _wp1 setWaypointBehaviour "CARELESS";
    _wp1 setWaypointSpeed "FULL";

    private _wp2 = _jetGrp addWaypoint [_exitPos, 0];
    _wp2 setWaypointType "MOVE";

    private _smoke = createVehicle ["SmokeShellRed", _targetPos, [], 0, "NONE"];

    [_jet, _jetGrp, _targetPos, _exitPos, _caller] spawn {
        params ["_jet", "_jetGrp", "_targetPos", "_exitPos", "_caller"];
        waitUntil {sleep 0.25; (_jet distance2D _targetPos) < 420 || !alive _jet};

        if (alive _jet) then {
            if (!isNull _caller) then {
                ["[CAS] Bomba birakildi!"] remoteExec ["systemChat", _caller];
            };
            for "_i" from 1 to 4 do {
                private _impactPos = _targetPos getPos [random 22, random 360];
                private _bomb = "Bo_GBU12_LGB" createVehicle [_impactPos select 0, _impactPos select 1, 140];
                _bomb setVectorDirAndUp [[0, 0, -1], [0, 1, 0]];
                _bomb setVelocity [0, 0, -85];
                [_impactPos] spawn {
                    params ["_p"];
                    sleep 1.45;
                    [_p, 42, 1.45] remoteExec ["fnc_ragdollHandleBlastImpulse", 0];
                };
                sleep 0.45;
            };
        };

        waitUntil {sleep 2; (_jet distance2D _exitPos) < 400 || !alive _jet};
        {deleteVehicle _x;} forEach (crew _jet);
        deleteVehicle _jet;
    };
};

fnc_srvCallMortarStrike = {
    params ["_targetPos", ["_caller", objNull]];
    _targetPos set [2, 0];

    if (!isNull _caller) then {
        ["HAVAN DESTEGI ONAYLANDI: 82mm batarya atisa basliyor (ETA 8 sn)..."] remoteExec ["hint", _caller];
    };

    private _smoke = createVehicle ["SmokeShellOrange", _targetPos, [], 0, "NONE"];

    [_targetPos, _caller] spawn {
        params ["_targetPos", "_caller"];
        sleep 7;

        if (!isNull _caller) then {
            ["[HAVAN] Mermiler yolda (Splash)!"] remoteExec ["systemChat", _caller];
        };

        for "_i" from 1 to 6 do {
            private _hitPos = _targetPos getPos [random 35, random 360];
            private _shell = "Sh_82mm_AMOS" createVehicle [_hitPos select 0, _hitPos select 1, 180];
            _shell setVelocity [0, 0, -90];
            sleep (1.6 + random 1.0);
        };

        if (!isNull _caller) then {
            ["[HAVAN] Atis gorevi tamamlandi."] remoteExec ["systemChat", _caller];
        };
    };
};
