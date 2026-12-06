// ============================================================================
// Helikopter Tahliye (EVAC / Extraction) Altyapisi - Vanilla Ucus & Guvenilir Arazi Inisi (v55)
//
// v55 DUZELTMELERI (RPT/kod incelemesi):
// 1) ESKI HATA: "touchdown" kontrolu else{} blogu icindeki exitWith ile yapiliyordu. exitWith bir if/else
//    blogu icinde SADECE o bloktan cikar, while dongusunden cikmaz -> helikopter yere degse bile dongu
//    bitmiyor, "inis yapti" callback'i (biniş aksiyonu / ekibi indirme / kalkis) HIC calismiyordu.
//    Simdi inis durumu bayrak (_landed) ile izleniyor.
// 2) ESKI HATA: `land` komutu her 0.25 sn'de tekrar veriliyordu; bu pilotun inis durumunu surekli
//    sifirlayip helikopteri havada asili birakiyordu. Simdi `land` bir kez verilir, yalnizca ilerleme
//    yoksa 10 sn arayla tazelenir.
// 3) ESKI HATA: hedef inis asamasinda `forEach (crew _heli)` ile disableAI TARGET/AUTOTARGET/AUTOCOMBAT/FSM
//    uygulaniyordu; helikopterde oyuncunun AI ekibi de oldugu icin ekip uyeleri kalici olarak pasif
//    kaliyordu. Simdi sadece helikopterin KENDI murettebatina (units _heliGrp) uygulanir ve FSM kapatilmaz.
// 4) ESKI HATA: moveOut/unassignVehicle sunucudan veriliyordu (yerel arguman ister) -> dedicated sunucuda
//    uzaktaki oyuncu/AI indirilemiyordu. Simdi her birim kendi sahibinde indirilir (remoteExec -> birim).
// 5) Yerde 0.35 sn'de bir setVelocity/setVectorUp yapan "dondurma" dongusu fizikle cakisip titretiyordu;
//    kaldirildi. Yerine hafif bir bekci var (pilot kalkmaya calisirsa yeniden indirir).
// 6) Zaman asimi / emniyet: sikisan helikopter ve inemeyen helikopter icin kademeli kurtarma
//    (once dikey inis destegi, sonra son care olarak yere yerlestirme) - callback her kosulda calisir.
// 7) Toplama pad'i artik kalkista silinir (eskiden sizinti vardi).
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

// Tek bir birimi KENDI sahibinde helikopterden indir (moveOut yerel arguman ister).
// Hem sunucuda hem istemcide tanimli olmali -> publicVariable ile dagitilir.
fnc_evacDismountUnit = {
    params ["_unit", "_heli", ["_idx", 0]];
    if (isNull _unit || {!alive _unit} || {isNull _heli}) exitWith {};
    if !(_unit in _heli) exitWith {};

    unassignVehicle _unit;
    moveOut _unit;

    private _exitSpot = _heli getRelPos [6 + (_idx * 1.2), 90 + (_idx * 25)];
    _exitSpot set [2, 0];
    [_unit, _exitSpot] spawn {
        params ["_u", "_spot"];
        sleep 0.15;
        if (!isNull _u && {alive _u} && {vehicle _u == _u}) then {
            _u setPosATL _spot;
            _u setVelocity [0, 0, 0];
        };
    };
};
publicVariable "fnc_evacDismountUnit";

// Tum grubu ve oyuncuyu tus basmadan temizce indir
fnc_srvAutoDismountSquad = {
    params ["_heli", "_caller"];
    if (isNull _heli) exitWith {};

    private _groupUnits = if (!isNull _caller) then { units group _caller } else { [] };
    {
        if (!isNull _x && {alive _x} && {_x in _heli}) then {
            // Her birim kendi sahibinde indirilir (oyuncu -> kendi makinesi, AI -> grup sahibi)
            [_x, _heli, _forEachIndex] remoteExec ["fnc_evacDismountUnit", _x];
        };
    } forEach _groupUnits;
};

// Vanilla Ucus + Guvenilir Otomatik Arazi Inis Kontrolcusu
// Fazlar: 0 = seyir, 1 = yaklasma, 2 = inis, (inis bitince callback)
fnc_srvFlyAndLandSmooth = {
    params ["_heli", "_heliGrp", "_targetLZ", "_landMode", "_caller", "_onTouchdownCode", "_onTouchdownArgs"];

    // Eski waypointleri temizle (waypoint yerine dogrudan doMove + land kullanilir; cakisma olmasin)
    while {(count (waypoints _heliGrp)) > 0} do {
        deleteWaypoint ((waypoints _heliGrp) select 0);
    };

    // Sadece helikopterin KENDI murettebati ates/kacis yuzunden rotadan sapmasin.
    // (units _heliGrp: pilotlar + kapi nisancilari. crew _heli KULLANILMAZ: icinde oyuncunun AI ekibi de olur!)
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
    } forEach (units _heliGrp);

    [_heli, _heliGrp, _targetLZ, _landMode, _caller, _onTouchdownCode, _onTouchdownArgs] spawn {
        params ["_heli", "_heliGrp", "_targetLZ", "_landMode", "_caller", "_cbCode", "_cbArgs"];

        private _tStart = time;
        private _cruiseT = time;
        private _wasAirborne = false;
        private _phase = 0;
        private _phaseT = time;
        private _lastOrder = -100;
        private _landIssued = -100;
        private _landed = false;

        _heli engineOn true;
        _heli flyInHeight 55;
        _heli doMove _targetLZ;
        _lastOrder = time;
        diag_log format ["[EVAC] %1 | ucus basladi | mod %2 | hedef %3 | mesafe %4 m", typeOf _heli, _landMode, _targetLZ, round ((getPosATL _heli) distance2D _targetLZ)];

        while {!_landed && {!isNull _heli} && {alive _heli}} do {
            private _pos = getPosATL _heli;
            private _d2 = _pos distance2D _targetLZ;
            private _alt = _pos select 2;
            if (_alt > 3) then { _wasAirborne = true; };

            switch (_phase) do {
                // ---- 0) SEYIR: oyunun kendi ucus fizigi, hicbir hiz/aci zorlamasi yok
                case 0: {
                    if ((time - _lastOrder) > 6) then {
                        _lastOrder = time;
                        _heli doMove _targetLZ;
                    };
                    if (_d2 < 220) then {
                        _phase = 1;
                        _phaseT = time;
                        _heliGrp setSpeedMode "LIMITED";
                        _heli flyInHeight 25;
                        _heli doMove _targetLZ;
                        _lastOrder = time;
                        diag_log format ["[EVAC] %1 | yaklasma fazi | mesafe %2 m", typeOf _heli, round _d2];
                    } else {
                        // Emniyet: 4 dk icinde yaklasamadiysa (arazide/hava durumunda sikistiysa) hedefe yaklastir
                        if ((time - _cruiseT) > 240) then {
                            _cruiseT = time;
                            if (_d2 > 350) then {
                                private _near = _targetLZ getPos [300, _targetLZ getDir (getPosATL _heli)];
                                _heli setPosATL [_near select 0, _near select 1, 60];
                                _heli doMove _targetLZ;
                                diag_log format ["[EVAC] %1 | sikisma emniyeti: hedefe yaklastirildi", typeOf _heli];
                            } else {
                                // 220-350 m arasinda kaldi: dogrudan inis fazina gec
                                _phase = 1;
                                _phaseT = time - 91;
                            };
                        };
                    };
                };

                // ---- 1) YAKLASMA: yavasla, alcal, inis noktasina ~75 m kala inis emri ver
                case 1: {
                    if ((time - _lastOrder) > 4) then {
                        _lastOrder = time;
                        _heli doMove _targetLZ;
                    };
                    private _phaseAge = time - _phaseT;
                    if (_d2 < 75 || {_phaseAge > 45 && {_d2 < 250}} || {_phaseAge > 90}) then {
                        _phase = 2;
                        _phaseT = time;
                        _landIssued = time;
                        if (_d2 > 40) then { _heli doMove _targetLZ; };
                        _heli land _landMode;   // BIR KEZ verilir (eskiden 0.25 sn'de bir veriliyordu)
                        diag_log format ["[EVAC] %1 | inis emri verildi | mesafe %2 m | irtifa %3 m", typeOf _heli, round _d2, round _alt];
                    };
                };

                // ---- 2) INIS: normal AI inisi; ilerleme yoksa kademeli kurtarma
                case 2: {
                    private _phaseAge = time - _phaseT;

                    // Pilot inis emrini birakirsa 10 sn arayla tazele (her tikte DEGIL)
                    if ((time - _landIssued) > 10 && {_alt > 3}) then {
                        _landIssued = time;
                        if (_d2 > 40) then { _heli doMove _targetLZ; };
                        _heli land _landMode;
                    };

                    // Kurtarma 1 (25 sn sonra hala havada): sadece DIKEY alcalma destegi, yatay hiza dokunma
                    if (_phaseAge > 25 && {_alt > 1.2} && {_d2 < 60}) then {
                        private _v = velocity _heli;
                        private _vz = (-((_alt * 0.35) max 0.7)) max -3;
                        _heli setVelocity [(_v select 0) * 0.92, (_v select 1) * 0.92, _vz];
                    };

                    // Kurtarma 2 (70 sn sonra hala havada): son care, inis noktasina yerlestir
                    if (_phaseAge > 70 && {_alt > 1 || {_d2 > 120}}) then {
                        private _p = [_targetLZ select 0, _targetLZ select 1, 0.4];
                        _heli setVelocity [0, 0, 0];
                        _heli setPosATL _p;
                        _heli setVectorUp (surfaceNormal _p);
                        diag_log format ["[EVAC] %1 | inis emniyeti: yere yerlestirildi", typeOf _heli];
                    };

                    // Teker/kayak yere degdi mi?
                    // - Once havalanmis olmali (yerdeki helikopter henuz kalkmadan "indi" sayilmasin);
                    //   kisa atlayislarda helikopter hic kalkmazsa 20 sn sonra yine de kabul edilir (kilitlenme olmasin)
                    // - Inis noktasina makul yakinlikta olmali
                    if ((_wasAirborne || {(time - _tStart) > 20}) && {_d2 < 120} && {isTouchingGround _heli || {_alt < 0.5}}) then {
                        _landed = true;
                    };
                };
            };

            sleep 0.25;
        };

        if (isNull _heli || {!alive _heli}) exitWith {
            if (!isNull _caller) then {
                ["[TAHLIYE] Helikopter kaybedildi! Yeniden cagirabilirsiniz."] remoteExec ["hint", _caller];
            };
        };

        diag_log format ["[EVAC] %1 | INDI | sapma %2 m | sure %3 sn", typeOf _heli, round ((getPosATL _heli) distance2D _targetLZ), round (time - _tStart)];

        // Inis modunu koru (GET IN / GET OUT: motor acik, pilot yerde bekler)
        _heli land _landMode;
        _heli setVariable ["SRV_EvacGrounded", true];

        // Hafif bekci: pilot yerden kalkmaya calisirsa yeniden indir (fizige MUDAHALE ETMEZ)
        [_heli, _landMode] spawn {
            params ["_h", "_mode"];
            while {!isNull _h && {alive _h} && {_h getVariable ["SRV_EvacGrounded", false]}} do {
                if (!isTouchingGround _h && {((getPosATL _h) select 2) > 2.5}) then {
                    _h land _mode;
                };
                sleep 2;
            };
        };

        _cbArgs call _cbCode;
    };
};

fnc_srvRequestHeliEvac = {
    params ["_lzPos", "_caller"];
    if (isNull _caller) exitWith {};

    private _safeLZ = [_lzPos] call fnc_srvFindCleanLZ;

    private _helipad = createVehicle ["Land_HelipadEmpty_F", _safeLZ, [], 0, "CAN_COLLIDE"];
    _helipad setPosATL _safeLZ;
    createVehicle ["SmokeShellPurple", _safeLZ, [], 0, "CAN_COLLIDE"];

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

    // Toplama pad'i kalkista silinsin
    _heli setVariable ["SRV_EvacPad", _helipad];

    ["[TAHLIYE - UH-60] Helikopter vanilla ucus dengesiyle isaretlediginiz araziye dogru hareket etti..."] remoteExec ["hint", _caller];

    private _onPickupLanded = {
        params ["_h", "_grp", "_pad", "_home", "_cmd"];
        if (!isNull _cmd) then {
            ["[TAHLIYE] UH-60 araziye inis yapti! Ekiple birlikte binip haritadan hedef secin."] remoteExec ["hint", _cmd];
            [_h, _grp, _home, _pad] remoteExec ["fnc_cltSetupEvacFlightActions", _cmd];
        };
    };

    [_heli, _heliGrp, _safeLZ, "GET IN", _caller, _onPickupLanded, [_heli, _heliGrp, _helipad, _spawnPos, _caller]] call fnc_srvFlyAndLandSmooth;
};

fnc_srvEvacFlyToDest = {
    params ["_heli", "_destPos", "_caller"];
    if (isNull _heli || {!alive _heli}) exitWith {};

    // Yer bekcisini durdur, toplama pad'ini sil ve vanilla kalkis baslat
    _heli setVariable ["SRV_EvacGrounded", false];
    private _oldPad = _heli getVariable ["SRV_EvacPad", objNull];
    if (!isNull _oldPad) then {
        deleteVehicle _oldPad;
        _heli setVariable ["SRV_EvacPad", objNull];
    };
    _heli land "NONE";
    _heli engineOn true;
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
        sleep 0.5;
        [_h, _cmd] call fnc_srvAutoDismountSquad;
        if (!isNull _cmd) then {
            ["[TAHLIYE] Hedef araziye inis yapildi ve ekiple birlikte otomatik olarak indirildiniz!"] remoteExec ["hint", _cmd];
        };

        // Ekip tamamen inene kadar bekle (en fazla 12 sn), sonra kalk
        private _tWait = time;
        waitUntil {
            sleep 0.5;
            ((units group _cmd) findIf { _x in _h }) < 0 || {time > _tWait + 12}
        };
        sleep 1.5;

        _h setVariable ["SRV_EvacGrounded", false];
        _h land "NONE";
        if (!isNull _pad) then { deleteVehicle _pad; };
        if (!isNull _h && {alive _h}) then {
            private _exitPos = _dest getPos [1600, random 360];
            _exitPos set [2, 120];
            while {(count (waypoints _grp)) > 0} do {
                deleteWaypoint ((waypoints _grp) select 0);
            };
            _h flyInHeight 100;
            _h doMove _exitPos;
            private _tLeave = time;
            waitUntil {sleep 2; (_h distance2D _exitPos) < 250 || {!alive _h} || {time > _tLeave + 240}};
            // Icinde oyuncu kalmissa helikopteri silme
            if (!isNull _h && {({isPlayer _x} count (crew _h)) == 0}) then {
                { deleteVehicle _x; } forEach (crew _h);
                deleteVehicle _h;
            };
        };
    };

    [_heli, _heliGrp, _safeDest, "GET OUT", _caller, _onDestLanded, [_heli, _heliGrp, _destPad, _safeDest, _caller]] call fnc_srvFlyAndLandSmooth;
};
