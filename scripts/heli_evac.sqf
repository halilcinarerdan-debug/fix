// ============================================================================
// Helikopter Tahliye (EVAC / Extraction) Altyapisi - Vanilla Ucus & Otomatik Arazi Inisi (v54)
// - Ucus sirasinda helikopterin kendi vanilla ucus fizigine ve motor dengesine
//   kesinlikle mudahale edilmez (yapay setVelocity/setVectorUp ucusta kapatildi)
// - Pilot istedigi araziye (duz, engebeli, tepe, vadi, kasaba kenari) otomatik inis yapar
// - Sadece son alcalma (terminal landing) asamasinda hover kilidi engellenir ve
//   arazi egimine (surfaceNormal) uyumlu yumusak teker koyma saglanir
// - Oyuncu + grubu otomatik indirir ve kalkip bolgeden uzaklasir
// ============================================================================

if (!isServer) exitWith {};

// Isaretli noktaya en yakin uygun inis noktasini bul (her arazide inise izin verir)
fnc_srvFindCleanLZ = {
    params ["_rawPos"];
    _rawPos = [_rawPos select 0, _rawPos select 1, 0];

    // Kullanicinin isaretledigi noktaya cok yakin (0-25m) en uygun araziyi tara, bulamazsa direkt isaretli noktayi kullan
    private _bestPos = [_rawPos, 0, 25, 10, 0, 0.45, 0] call BIS_fnc_findSafePos;
    if (count _bestPos < 2 || {(_bestPos distance2D _rawPos) > 35}) then {
        _bestPos = _rawPos;
    };
    _bestPos = [_bestPos select 0, _bestPos select 1, 0];

    // Sadece inis noktasinin tam ustundeki (18m yaricap) agac/cali/citleri gizle ki rotor carpmasin
    {
        if !(_x isKindOf "House" || {_x isKindOf "Building"} || {_x isKindOf "Man"} || {_x isKindOf "AllVehicles"}) then {
            _x hideObjectGlobal true;
        };
    } forEach (nearestTerrainObjects [_bestPos, ["TREE", "SMALL TREE", "BUSH", "FENCE", "WALL", "HIDE"], 18, false]);

    _bestPos
};

// Tum grubu ve oyuncuyu tus basmadan temizce indir
fnc_srvAutoDismountSquad = {
    params ["_heli", "_caller"];
    if (isNull _heli) exitWith {};

    private _groupUnits = if (!isNull _caller) then { units group _caller } else { [] };
    {
        if (!isNull _x && {alive _x} && {_x in _heli}) then {
            unassignVehicle _x;
            [_x] orderGetIn false;
            moveOut _x;
            private _exitSpot = _heli getRelPos [5.2 + (_forEachIndex * 1.15), 90 + (_forEachIndex * 22)];
            _exitSpot set [2, 0];
            _x setPosATL _exitSpot;
            _x setVelocity [0, 0, 0];
        };
    } forEach _groupUnits;

    if (!isNull _caller && {_caller in _heli}) then {
        unassignVehicle _caller;
        moveOut _caller;
        private _pExit = _heli getRelPos [5.5, 270];
        _pExit set [2, 0];
        _caller setPosATL _pExit;
    };
};

// Vanilla Ucus Stabilizasyonu + Otomatik Arazi Inis Kontrolcusu
fnc_srvFlyAndLandSmooth = {
    params ["_heli", "_heliGrp", "_targetLZ", "_landMode", "_caller", "_onTouchdownCode", "_onTouchdownArgs"];

    // Eski waypointleri temizle
    while {(count (waypoints _heliGrp)) > 0} do {
        deleteWaypoint ((waypoints _heliGrp) select 0);
    };

    // Vanilla pilot yapay zekasinin dogal ucus fizigini koru, sadece ates/kacis yuzunden rotadan sapmasini engelle
    _heliGrp setBehaviour "CARELESS";
    _heliGrp setCombatMode "BLUE";
    _heliGrp setSpeedMode "NORMAL";
    _heliGrp allowFleeing 0;

    {
        _x setBehaviour "CARELESS";
        _x setCombatMode "BLUE";
        _x disableAI "TARGET";
        _x disableAI "AUTOTARGET";
        _x disableAI "AUTOCOMBAT";
        _x disableAI "SUPPRESSION";
        _x disableAI "FSM";
    } forEach (crew _heli);

    // Vanilla seyir yuksekligi
    _heli flyInHeight 55;

    // Vanilla LAND waypoint'i ile pilotun dogal yaklasma rotasi olusturmasini sagla
    private _wp = _heliGrp addWaypoint [_targetLZ, 0];
    _wp setWaypointType "MOVE";
    _wp setWaypointBehaviour "CARELESS";
    _wp setWaypointCombatMode "BLUE";
    _wp setWaypointSpeed "NORMAL";
    _wp setWaypointCompletionRadius 25;
    _wp setWaypointStatements ["true", format ["(vehicle this) land '%1';", _landMode]];

    _heli doMove _targetLZ;

    [_heli, _heliGrp, _targetLZ, _landMode, _caller, _onTouchdownCode, _onTouchdownArgs] spawn {
        params ["_heli", "_heliGrp", "_targetLZ", "_landMode", "_caller", "_cbCode", "_cbArgs"];

        private _landCommandSent = false;
        private _hoverStartTime = -1;
        private _lastMoveOrder = time;

        while {!isNull _heli && {alive _heli}} do {
            private _hPos = getPosATL _heli;
            private _dist2D = _hPos distance2D _targetLZ;
            private _altAGL = _hPos select 2;

            // 1. Vanilla Seyir Fazi (> 140m): Oyunun kendi ucus fizigi calisir, hicbir hiz/aci zorlamasi yapilmaz
            if (_dist2D > 140) then {
                if ((time - _lastMoveOrder) > 5.0) then {
                    _lastMoveOrder = time;
                    _heli doMove _targetLZ;
                };
            } else {
                // 2. Vanilla Yaklasma & Otomatik Inis Fazi (<= 140m)
                if (!_landCommandSent) then {
                    _landCommandSent = true;
                    _heliGrp setSpeedMode "LIMITED";
                    _heli flyInHeight 15;
                    _heli doMove _targetLZ;
                    _heli land _landMode;
                };

                // Pilot hedef ustunde yavasladiginda (_dist2D <= 32m) vanilla inis emrini tazele
                if (_dist2D <= 32) then {
                    if (_hoverStartTime < 0) then {
                        _hoverStartTime = time;
                    };
                    _heli land _landMode;

                    // Eger arazi engebeli oldugu icin vanilla pilot 9 saniyeden fazla havada beklerse
                    // sadece dikey alcalma destegi ver (yatay eksene ve vanilla burun acisina dokunmadan)
                    if ((time - _hoverStartTime) > 9.0 && {_altAGL > 1.2}) then {
                        private _v = velocity _heli;
                        private _toTargetDir = _hPos getDir _targetLZ;
                        private _vx = if (_dist2D > 3.5) then { sin _toTargetDir * ((_dist2D * 0.25) min 4.0) } else { (_v select 0) * 0.65 };
                        private _vy = if (_dist2D > 3.5) then { cos _toTargetDir * ((_dist2D * 0.25) min 4.0) } else { (_v select 1) * 0.65 };
                        private _vz = if (_altAGL > 8) then { -2.8 } else { -1.35 };
                        _heli setVelocity [_vx, _vy, _vz];
                    };
                };

                // 3. Teker Yere Degdi (Touchdown - herhangi bir egimli veya duz arazide)
                if ((_dist2D <= 45 && {_altAGL <= 0.95}) || {isTouchingGround _heli}) exitWith {
                    _heli land _landMode;
                    // Arazi egimine uygun dogal oturus (surfaceNormal)
                    private _surfNorm = surfaceNormal (getPosATL _heli);
                    _heli setVectorUp _surfNorm;
                    _heli setVelocity [0, 0, 0];
                };
            };

            sleep 0.25;
        };

        if (!isNull _heli && {alive _heli}) then {
            // Inis sonrasi motorun kendi kendine havalanmasini onle, arazi egimine oturt
            _heli setVariable ["SRV_EvacGrounded", true];
            [_heli] spawn {
                params ["_h"];
                while {!isNull _h && {alive _h} && {_h getVariable ["SRV_EvacGrounded", false]}} do {
                    if ((getPosATL _h select 2) > 0.8) then {
                        private _p = getPosATL _h;
                        _p set [2, 0];
                        _h setPosATL _p;
                    };
                    _h setVelocity [0, 0, 0];
                    _h setVectorUp (surfaceNormal (getPosATL _h));
                    sleep 0.35;
                };
            };

            _cbArgs call _cbCode;
        };
    };
};

fnc_srvRequestHeliEvac = {
    params ["_lzPos", "_caller"];
    if (isNull _caller) exitWith {};

    private _safeLZ = [_lzPos] call fnc_srvFindCleanLZ;

    private _helipad = createVehicle ["Land_HelipadEmpty_F", _safeLZ, [], 0, "CAN_COLLIDE"];
    _helipad setPosATL _safeLZ;
    private _smoke = createVehicle ["SmokeShellPurple", _safeLZ, [], 0, "CAN_COLLIDE"];

    // CUP Vehicles UH-60 Black Hawk oncelikli sinif secimi
    private _uh60Candidates = [
        "CUP_B_UH60M_US",
        "CUP_B_UH60M_FFV_US",
        "CUP_B_UH60L_US",
        "CUP_B_UH60L_FFV_US",
        "CUP_B_MH60L_DAP_2x_US",
        "CUP_B_UH60S_USN",
        "B_Heli_Transport_01_F",
        "B_Heli_Light_01_F"
    ];
    private _heliClass = "B_Heli_Transport_01_F";
    {
        if (isClass (configFile >> "CfgVehicles" >> _x)) exitWith {
            _heliClass = _x;
        };
    } forEach _uh60Candidates;

    private _spawnPos = _safeLZ getPos [900, random 360];
    _spawnPos set [2, 70];

    private _heliArr = [_spawnPos, _spawnPos getDir _safeLZ, _heliClass, west] call BIS_fnc_spawnVehicle;
    private _heli = _heliArr select 0;
    private _heliGrp = _heliArr select 2;

    _heli allowDamage false;
    { _x allowDamage false; } forEach (crew _heli);

    ["[TAHLIYE - UH-60] Helikopter vanilla ucus dengesiyle isaretlediginiz araziye dogru hareket etti..."] remoteExec ["hint", _caller];

    private _onPickupLanded = {
        params ["_h", "_grp", "_pad", "_home", "_cmd"];
        ["[TAHLIYE] UH-60 araziye inis yapti! Ekiple birlikte binip haritadan hedef secin."] remoteExec ["hint", _cmd];
        [_h, _grp, _home, _pad] remoteExec ["fnc_cltSetupEvacFlightActions", _cmd];
    };

    [_heli, _heliGrp, _safeLZ, "GET IN", _caller, _onPickupLanded, [_heli, _heliGrp, _helipad, _spawnPos, _caller]] call fnc_srvFlyAndLandSmooth;
};

fnc_srvEvacFlyToDest = {
    params ["_heli", "_destPos", "_caller"];
    if (isNull _heli || {!alive _heli}) exitWith {};

    // Yer kilidini kaldir ve vanilla kalkis baslat
    _heli setVariable ["SRV_EvacGrounded", false];
    _heli land "NONE";
    _heli flyInHeight 60;

    private _safeDest = [_destPos] call fnc_srvFindCleanLZ;
    private _destPad = createVehicle ["Land_HelipadEmpty_F", _safeDest, [], 0, "CAN_COLLIDE"];
    _destPad setPosATL _safeDest;
    private _heliGrp = group (driver _heli);

    if (!isNull _caller) then {
        ["[TAHLIYE] Rota onaylandi! UH-60 kalkisa gecti, isaretlediginiz araziye inis yapacak..."] remoteExec ["hint", _caller];
    };

    private _onDestLanded = {
        params ["_h", "_grp", "_pad", "_dest", "_cmd"];
        sleep 0.4;
        [_h, _cmd] call fnc_srvAutoDismountSquad;
        if (!isNull _cmd) then {
            ["[TAHLIYE] Hedef araziye inis yapildi ve ekiple birlikte otomatik olarak indirildiniz!"] remoteExec ["hint", _cmd];
        };

        sleep 3.0;
        _h setVariable ["SRV_EvacGrounded", false];
        _h land "NONE";
        if (!isNull _pad) then { deleteVehicle _pad; };
        if (!isNull _h && {alive _h}) then {
            private _exitPos = _dest getPos [1600, random 360];
            _exitPos set [2, 120];
            while {(count (waypoints _grp)) > 0} do {
                deleteWaypoint ((waypoints _grp) select 0);
            };
            private _wpBye = _grp addWaypoint [_exitPos, 0];
            _wpBye setWaypointType "MOVE";
            _h flyInHeight 100;
            _h doMove _exitPos;
            waitUntil {sleep 2; (_h distance2D _exitPos) < 250 || !alive _h};
            {deleteVehicle _x;} forEach (crew _h);
            deleteVehicle _h;
        };
    };

    [_heli, _heliGrp, _safeDest, "GET OUT", _caller, _onDestLanded, [_heli, _heliGrp, _destPad, _safeDest, _caller]] call fnc_srvFlyAndLandSmooth;
};
