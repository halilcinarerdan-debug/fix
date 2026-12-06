// ============================================================================
// GELISMIS TAKIM & GRUP KOMUTA MENUSU ISTEMCISI ([Num 7]) (v53)
// - ULTRA YOGUN BASKI ATISI (SUPPRESSIVE FIRE): Sifir gecikme, coklu yaylim mermisi,
//   hedefe aninda donus, otomatik sarjor yenileme ve kesintisiz bastirma atisi
// - OTOMATIK ARAC BINIS & INIS SENKRONIZASYONU: Oyuncu araca bindiginde tum ekip
//   aninda bos koltuklara (veya ekstra taktik destek aracina) isinlanir; inince iner
// - OTOMATIK YAKIN TAKIP ISINLANMASI (ANTI-STUCK / DISTANCE TP): Ekip oyuncudan
//   belirlenen mesafeden fazla uzaklasirsa otomatik olarak yanina isinlanir
// ============================================================================

if (!hasInterface) exitWith {};

SQCMD_MemberList = [];
SQCMD_SelectedTargets = [];
SQCMD_MapOrderType = "";
SQCMD_SuppressDuration = 25; // Varsayilan 25 saniye kesintisiz yogun baski atisi
SQCMD_AutoVehicleTP = true;  // Araca binince ekip otomatik araca isinlansin
SQCMD_AutoFollowTP = true;   // Oyuncudan uzaklasinca ekip otomatik yanina isinlansin
SQCMD_AutoFollowMaxDist = 75; // Otomatik yanina isinlanma mesafe esigi (metre)

fnc_sqcmdOpenDialog = {
    if (!alive player) exitWith {};
    createDialog "SQCMD_CommandDialog";
    [] call fnc_sqcmdRefreshList;
};

fnc_sqcmdRefreshList = {
    private _disp = findDisplay 99700;
    if (isNull _disp) exitWith {};

    private _lb = _disp displayCtrl 99710;
    lbClear _lb;
    SQCMD_MemberList = [];

    private _aiUnits = (units group player) select { !isPlayer _x && {alive _x} };

    private _allIdx = _lb lbAdd format ["*** TUM TAKIM (%1 Asker) ***", count _aiUnits];
    _lb lbSetColor [_allIdx, [0.35, 0.88, 1.0, 1]];

    {
        private _u = _x;
        SQCMD_MemberList pushBack _u;
        private _hp = round ((1 - (damage _u)) * 100);
        private _dist = round (player distance2D _u);
        private _role = getText (configFile >> "CfgVehicles" >> (typeOf _u) >> "displayName");
        private _st = unitPos _u;
        private _supTag = if (_u getVariable ["SQCMD_Suppressing", false]) then { " [YOGUN ATES]" } else { "" };
        private _idx = _lb lbAdd format ["%1. %2 | %3m | HP:%4%% | %5%6", _forEachIndex + 1, _role, _dist, _hp, _st, _supTag];
        if (_hp < 60) then {
            _lb lbSetColor [_idx, [1.0, 0.45, 0.35, 1]];
        };
    } forEach _aiUnits;

    _lb lbSetCurSel 0;

    private _durCtrl = _disp displayCtrl 99725;
    if (!isNull _durCtrl) then {
        private _durLabel = if (SQCMD_SuppressDuration >= 999) then { "SUREKLI" } else { format ["%1 SN", SQCMD_SuppressDuration] };
        _durCtrl ctrlSetText format ["BASKI SURESI: %1", _durLabel];
    };

    private _vehTpCtrl = _disp displayCtrl 99726;
    if (!isNull _vehTpCtrl) then {
        _vehTpCtrl ctrlSetText format ["OTO ARAC TP: %1", if (SQCMD_AutoVehicleTP) then { "ACIK" } else { "KAPALI" }];
    };

    private _flwTpCtrl = _disp displayCtrl 99727;
    if (!isNull _flwTpCtrl) then {
        _flwTpCtrl ctrlSetText format ["OTO TAKIP TP (%1m): %2", SQCMD_AutoFollowMaxDist, if (SQCMD_AutoFollowTP) then { "ACIK" } else { "KAPALI" }];
    };

    (_disp displayCtrl 99701) ctrlSetText format [
        "  Manga Lideri: %1  |  Aktif AI: %2  |  Oto Arac TP: %3  |  Oto Takip TP: %4 (%5m)",
        name player,
        count _aiUnits,
        if (SQCMD_AutoVehicleTP) then { "ACIK" } else { "KAPALI" },
        if (SQCMD_AutoFollowTP) then { "ACIK" } else { "KAPALI" },
        SQCMD_AutoFollowMaxDist
    ];
};

fnc_sqcmdToggleAutoVehicleTP = {
    SQCMD_AutoVehicleTP = !SQCMD_AutoVehicleTP;
    [] call fnc_sqcmdRefreshList;
    systemChat format ["[TAKIM KOMUTA] Araca Binince Otomatik Ekip TP: %1", if (SQCMD_AutoVehicleTP) then { "ACIK" } else { "KAPALI" }];
};

fnc_sqcmdToggleAutoFollowTP = {
    SQCMD_AutoFollowTP = !SQCMD_AutoFollowTP;
    [] call fnc_sqcmdRefreshList;
    systemChat format ["[TAKIM KOMUTA] Uzaklasinca Otomatik Yanima TP: %1", if (SQCMD_AutoFollowTP) then { "ACIK" } else { "KAPALI" }];
};

fnc_sqcmdCycleFollowDist = {
    SQCMD_AutoFollowMaxDist = switch (SQCMD_AutoFollowMaxDist) do {
        case 50: { 75 };
        case 75: { 110 };
        case 110: { 150 };
        default { 50 };
    };
    [] call fnc_sqcmdRefreshList;
    systemChat format ["[TAKIM KOMUTA] Otomatik Yanima TP Mesafe Esigi: %1 metre", SQCMD_AutoFollowMaxDist];
};

fnc_sqcmdCycleSuppressDuration = {
    SQCMD_SuppressDuration = switch (SQCMD_SuppressDuration) do {
        case 15: { 25 };
        case 25: { 45 };
        case 45: { 999 };
        default { 15 };
    };
    [] call fnc_sqcmdRefreshList;
};

fnc_sqcmdSelectAll = {
    private _disp = findDisplay 99700;
    if (isNull _disp) exitWith {};
    (_disp displayCtrl 99710) lbSetCurSel 0;
};

fnc_sqcmdGetTargetUnits = {
    private _disp = findDisplay 99700;
    private _aiUnits = (units group player) select { !isPlayer _x && {alive _x} };
    if (isNull _disp) exitWith { _aiUnits };

    private _sel = lbCurSel (_disp displayCtrl 99710);
    if (_sel <= 0) exitWith { _aiUnits };
    private _idx = _sel - 1;
    if (_idx >= 0 && {_idx < count SQCMD_MemberList}) exitWith {
        private _u = SQCMD_MemberList select _idx;
        if (!isNull _u && {alive _u}) then { [_u] } else { [] };
    };
    _aiUnits
};

fnc_sqcmdDismissSelected = {
    private _targets = [] call fnc_sqcmdGetTargetUnits;
    if (count _targets == 0) exitWith { hint "Silinecek ekip uyesi bulunamadi."; };
    {
        deleteVehicle _x;
    } forEach _targets;
    [] call fnc_sqcmdRefreshList;
    systemChat format ["[TAKIM KOMUTA] %1 asker mangadan cikarildi.", count _targets];
};

fnc_sqcmdSetFormation = {
    params ["_form"];
    (group player) setFormation _form;
    [] call fnc_sqcmdRefreshList;
    systemChat format ["[TAKIM KOMUTA] Manga Formasyonu: %1", _form];
};

fnc_sqcmdSetStance = {
    params ["_stance"];
    private _targets = [] call fnc_sqcmdGetTargetUnits;
    {
        _x setUnitPos _stance;
    } forEach _targets;
    [] call fnc_sqcmdRefreshList;
    systemChat format ["[TAKIM KOMUTA] Durus Emri (%1 asker): %2", count _targets, _stance];
};

fnc_sqcmdSetROE = {
    params ["_combatMode", "_behav"];
    private _targets = [] call fnc_sqcmdGetTargetUnits;
    (group player) setCombatMode _combatMode;
    (group player) setBehaviour _behav;
    {
        _x setCombatMode _combatMode;
        _x setBehaviour _behav;
    } forEach _targets;
    [] call fnc_sqcmdRefreshList;
    systemChat format ["[TAKIM KOMUTA] Angajman: %1 | Davranis: %2", _combatMode, _behav];
};

// ============================================================================
// GELISMIS ULTRA-YOGUN BASKI ATISI (SUPPRESSIVE FIRE) MOTORU
// - Aninda hedefe kilitlenme (0.02 sn icinde ilk atis)
// - Hem AI motoru (doSuppressiveFire / suppressFor) hem de doğrudan forceWeaponFire +
//   gercekci mermi balistik dagilimiyla dusmani kafasini kaldiramaz hale getirir
// - Hedef cevresindeki dusman AI'larin moralini ve isabetini fiziksel olarak kirar
// ============================================================================
fnc_sqcmdExecuteSuppressiveFire = {
    params ["_units", "_pos", ["_duration", 25]];
    private _validUnits = _units select { !isNull _x && {alive _x} };
    if (count _validUnits == 0) exitWith {};

    // Eger secilen noktada gercek bir obje / dusman / bina varsa yuksekligi akilli al
    private _groundPos = [_pos select 0, _pos select 1, 0];
    private _targetASL = ATLToASL [_pos select 0, _pos select 1, 1.25];

    // Hedef bolgedeki gorunmez bir hedef nesnesi olustur ki AI mermileri yere degil tam siper hizasina siksin
    private _suppTargetObj = "CBA_O_InvisibleTarget" createVehicleLocal _groundPos;
    if (isNull _suppTargetObj) then {
        _suppTargetObj = "Land_HelipadEmpty_F" createVehicleLocal _groundPos;
    };
    _suppTargetObj setPosASL _targetASL;

    [_suppTargetObj, _duration] spawn {
        params ["_obj", "_dur"];
        uiSleep (_dur + 2);
        if (!isNull _obj) then { deleteVehicle _obj; };
    };

    {
        private _u = _x;
        private _token = (_u getVariable ["SQCMD_SuppressToken", 0]) + 1;
        _u setVariable ["SQCMD_SuppressToken", _token];
        _u setVariable ["SQCMD_Suppressing", true];

        [_u, _groundPos, _targetASL, _suppTargetObj, _duration, _token, _forEachIndex] spawn {
            params ["_unit", "_gPos", "_tASL", "_tObj", "_dur", "_myToken", "_unitIdx"];

            // 1. Aninda dur, savas durusuna gec ve silahi kaldir
            doStop _unit;
            _unit setCombatMode "RED";
            _unit setBehaviour "COMBAT";
            _unit setSuppression 0;
            _unit allowFleeing 0;
            if ((stance _unit) == "PRONE") then {
                _unit setUnitPos "MIDDLE";
            };

            // Hedefe dogru govdeyi ve namluyu aninda cevir
            private _dirToTarget = _unit getDir _gPos;
            _unit setDir _dirToTarget;
            if (!isNull _tObj) then {
                _unit reveal [_tObj, 4];
                _unit doTarget _tObj;
                _unit lookAt _tObj;
                _unit doWatch _tObj;
            } else {
                _unit lookAt _tASL;
                _unit doWatch _tASL;
            };
            _unit suppressFor _dur;
            _unit doSuppressiveFire _tASL;

            // 2. 0.03 saniye icinde ilk atesi tetikle (sifir gecikme!)
            uiSleep (0.02 + (_unitIdx * 0.03));
            private _endTime = diag_tickTime + _dur;
            private _burstCount = 0;

            while {
                !isNull _unit &&
                {alive _unit} &&
                {diag_tickTime < _endTime} &&
                {(_unit getVariable ["SQCMD_SuppressToken", 0]) == _myToken}
            } do {
                // Genis yelpaze ve derinlik yaylimi (5m yatay x 2.2m dikey supurme atisi)
                private _sweepAngle = (diag_tickTime * 140) + (_unitIdx * 55);
                private _spreadX = (sin _sweepAngle * 2.8) + ((random 4.0) - 2.0);
                private _spreadY = (cos _sweepAngle * 2.8) + ((random 4.0) - 2.0);
                private _spreadZ = 0.55 + (random 1.85);
                private _aimASL = ATLToASL [(_gPos select 0) + _spreadX, (_gPos select 1) + _spreadY, _spreadZ];

                // Namlu yonunu hedefe dogru ince ayarla
                private _aimDir = _unit getDir [(_gPos select 0) + _spreadX, (_gPos select 1) + _spreadY, 0];
                _unit setDir _aimDir;
                _unit lookAt _aimASL;
                _unit doWatch _aimASL;
                _unit doSuppressiveFire _aimASL;

                // Silah atesleme ve mermi ikmali
                private _wep = currentWeapon _unit;
                if (_wep != "") then {
                    if ((_unit ammo _wep) <= 1) then {
                        private _mags = getArray (configFile >> "CfgWeapons" >> _wep >> "magazines");
                        if (count _mags > 0) then {
                            _unit addMagazine (_mags select 0);
                            _unit setAmmo [_wep, 30];
                        };
                    };

                    private _modes = getArray (configFile >> "CfgWeapons" >> _wep >> "modes");
                    private _fireMode = if (count _modes > 0) then {
                        private _m0 = _modes select 0;
                        if (_m0 == "this") then { _wep } else { _m0 };
                    } else {
                        _wep
                    };

                    // Ilk 6 mermi kesintisiz seri, sonrasinda yogun darbeli (3-5'li burst) ates
                    if (_burstCount < 6 || {(_burstCount mod 6) != 5}) then {
                        _unit forceWeaponFire [_wep, _fireMode];
                    };
                    _burstCount = _burstCount + 1;
                };

                // Bolgedeki dusman AI'lara gercek baski (suppression) ve titreme etkisi uygula
                if ((_burstCount mod 4) == 0) then {
                    {
                        if (alive _x && {(side _x) getFriend (side _unit) < 0.6}) then {
                            _x setSuppression 1;
                            if ((random 1) > 0.55) then {
                                _x setUnitPos "DOWN";
                            };
                        };
                    } forEach (_gPos nearEntities ["Man", 18]);
                };

                // Yuksek atis temposu (0.09 - 0.16 sn arasi)
                uiSleep (0.09 + (random 0.07));
            };

            if (!isNull _unit && {(_unit getVariable ["SQCMD_SuppressToken", 0]) == _myToken}) then {
                _unit setVariable ["SQCMD_Suppressing", false];
                _unit doTarget objNull;
                _unit doWatch objNull;
                _unit doFollow player;
            };
        };
    } forEach _validUnits;
};

fnc_sqcmdStopSuppressiveFire = {
    private _targets = [] call fnc_sqcmdGetTargetUnits;
    {
        private _nextTok = (_x getVariable ["SQCMD_SuppressToken", 0]) + 1;
        _x setVariable ["SQCMD_SuppressToken", _nextTok];
        _x setVariable ["SQCMD_Suppressing", false];
        _x doTarget objNull;
        _x doWatch objNull;
        _x suppressFor 0;
        _x doFollow player;
    } forEach _targets;
    [] call fnc_sqcmdRefreshList;
    systemChat format ["[TAKIM KOMUTA] %1 asker baski atisini durdurdu.", count _targets];
};

// Bakilan (Crosshair / Cursor) noktaya hic harita acmadan tek tikla aninda baski atisi
fnc_sqcmdSuppressCursorTarget = {
    private _targets = [] call fnc_sqcmdGetTargetUnits;
    if (count _targets == 0) exitWith { hint "Mangada emir verilecek asker yok!"; };
    private _lookPos = screenToWorld [0.5, 0.5];
    if (count _lookPos < 2 || {(_lookPos distance2D [0,0]) < 5}) exitWith {
        hint "Gecerli bir arazi noktasi algilanamadi!";
    };
    [_targets, _lookPos, SQCMD_SuppressDuration] call fnc_sqcmdExecuteSuppressiveFire;
    systemChat format ["[YOGUN BASKI ATISI] %1 asker baktiginiz noktaya (%2m) ANINDA yaylim atesi acti!", count _targets, round (player distance2D _lookPos)];
};

// ============================================================================
// GRUBU ARACA OTOMATIK ISINLAMA YARDIMCISI
// ============================================================================
fnc_sqcmdTeleportSquadIntoVehicle = {
    params ["_veh"];
    if (isNull _veh || {!alive _veh}) exitWith {};

    private _aiUnits = (units group player) select { !isPlayer _x && {alive _x} };
    if (count _aiUnits == 0) exitWith {};

    private _teleportedCount = 0;
    {
        private _u = _x;
        // Baski atisi varsa iptal et ki araca temiz binsin
        private _nextTok = (_u getVariable ["SQCMD_SuppressToken", 0]) + 1;
        _u setVariable ["SQCMD_SuppressToken", _nextTok];
        _u setVariable ["SQCMD_Suppressing", false];
        _u doWatch objNull;

        if (vehicle _u != _veh) then {
            if (vehicle _u != _u) then {
                unassignVehicle _u;
                moveOut _u;
            };

            // Oncelik: Nişancı (Gunner) -> Komutan -> Taret (Turret) -> Kargo (Cargo) -> Surucu (Driver)
            private _boarded = false;

            if ((_veh emptyPositions "Gunner") > 0) then {
                _u assignAsGunner _veh;
                _u moveInGunner _veh;
                _boarded = (vehicle _u == _veh);
            };
            if (!_boarded && {(_veh emptyPositions "Commander") > 0}) then {
                _u assignAsCommander _veh;
                _u moveInCommander _veh;
                _boarded = (vehicle _u == _veh);
            };
            if (!_boarded && {(_veh emptyPositions "Cargo") > 0}) then {
                _u assignAsCargo _veh;
                _u moveInCargo _veh;
                _boarded = (vehicle _u == _veh);
            };
            if (!_boarded && {(_veh emptyPositions "Driver") > 0}) then {
                _u assignAsDriver _veh;
                _u moveInDriver _veh;
                _boarded = (vehicle _u == _veh);
            };
            // Son care: moveInAny ile tum FFV / ekstra taret koltuklarini dene
            if (!_boarded) then {
                _boarded = _u moveInAny _veh;
            };

            if (_boarded || {vehicle _u == _veh}) then {
                _teleportedCount = _teleportedCount + 1;
            } else {
                // Arac tamamen doluysa bile aracin hemen yanina getir
                private _nearSpot = _veh getRelPos [4 + (_forEachIndex * 1.2), 180 + (_forEachIndex * 20)];
                _nearSpot set [2, 0];
                _u setPosATL _nearSpot;
            };
        };
    } forEach _aiUnits;

    if (_teleportedCount > 0) then {
        systemChat format ["[TAKIM KOMUTA] %1 ekip uyesi araciniza otomatik isinlandi!", _teleportedCount];
    };
};

// ============================================================================
// UZAKLASINCA EKIBI OTOMATIK YANIMA ISINLAMA DONGUSU
// ============================================================================
fnc_sqcmdStartAutoFollowLoop = {
    if (!isNil "SQCMD_AutoFollowLoopRunning" && {SQCMD_AutoFollowLoopRunning}) exitWith {};
    SQCMD_AutoFollowLoopRunning = true;

    [] spawn {
        while {true} do {
            uiSleep 2.5;
            if (!isNull player && {alive player} && {SQCMD_AutoFollowTP}) then {
                private _pVeh = vehicle player;
                private _aiUnits = (units group player) select { !isPlayer _x && {alive _x} };

                {
                    private _u = _x;
                    // Eger asker aktif baski atisi yapmiyorsa ve oyuncudan uzaklastiysa
                    if !(_u getVariable ["SQCMD_Suppressing", false]) then {
                        if (_pVeh != player) then {
                            // Oyuncu aractayken disarida veya baska yerde kaldiysa araca al
                            if (SQCMD_AutoVehicleTP && {vehicle _u != _pVeh} && {(_u distance2D _pVeh) > 35}) then {
                                [_pVeh] call fnc_sqcmdTeleportSquadIntoVehicle;
                            };
                        } else {
                            // Oyuncu yaya iken asker uzaklastiysa yanina isinla
                            if ((_u distance2D player) > SQCMD_AutoFollowMaxDist) then {
                                if (vehicle _u != _u) then {
                                    unassignVehicle _u;
                                    moveOut _u;
                                };
                                private _tpSpot = player getRelPos [3.5 + (_forEachIndex * 1.4), 140 + (_forEachIndex * 28)];
                                _tpSpot set [2, 0];
                                _u setPosATL _tpSpot;
                                _u setVelocity [0, 0, 0];
                                _u setDir (getDir player);
                                _u doWatch objNull;
                                _u doFollow player;
                            };
                        };
                    };
                } forEach _aiUnits;
            };
        };
    };
};

fnc_sqcmdIssueOrder = {
    params ["_order"];
    private _targets = [] call fnc_sqcmdGetTargetUnits;
    if (count _targets == 0) exitWith { hint "Mangada emir verilecek asker yok!"; };

    switch (_order) do {
        case "REGROUP": {
            {
                private _nextTok = (_x getVariable ["SQCMD_SuppressToken", 0]) + 1;
                _x setVariable ["SQCMD_SuppressToken", _nextTok];
                _x setVariable ["SQCMD_Suppressing", false];
                _x doWatch objNull;
                _x doFollow player;
                _x setUnitPos "AUTO";
            } forEach _targets;
            systemChat "[TAKIM KOMUTA] Ekip yaniniza toplaniyor.";
        };
        case "TELEPORT_NOW": {
            if (vehicle player != player) then {
                [vehicle player] call fnc_sqcmdTeleportSquadIntoVehicle;
            } else {
                {
                    private _nextTok = (_x getVariable ["SQCMD_SuppressToken", 0]) + 1;
                    _x setVariable ["SQCMD_SuppressToken", _nextTok];
                    _x setVariable ["SQCMD_Suppressing", false];
                    if (vehicle _x != _x) then {
                        unassignVehicle _x;
                        moveOut _x;
                    };
                    private _tpSpot = player getRelPos [3.2 + (_forEachIndex * 1.3), 135 + (_forEachIndex * 25)];
                    _tpSpot set [2, 0];
                    _x setPosATL _tpSpot;
                    _x setVelocity [0, 0, 0];
                    _x doWatch objNull;
                    _x doFollow player;
                } forEach _targets;
                systemChat format ["[TAKIM KOMUTA] %1 asker aninda yaniniza isinlandi!", count _targets];
            };
        };
        case "HOLD": {
            {
                doStop _x;
                _x setUnitPos "MIDDLE";
            } forEach _targets;
            systemChat "[TAKIM KOMUTA] Secili birimler bulunduklari mevziyi tutuyor.";
        };
        case "MOUNT": {
            private _veh = if (vehicle player != player) then {
                vehicle player
            } else {
                private _v = nearestObject [player, "LandVehicle"];
                if (isNull _v || {(_v distance2D player) > 85}) then {
                    _v = nearestObject [player, "Air"];
                };
                _v
            };
            if (isNull _veh || {(_veh distance2D player) > 100}) exitWith {
                hint "100m yakininda binilecek arac veya helikopter bulunamadi!";
            };
            [_veh] call fnc_sqcmdTeleportSquadIntoVehicle;
        };
        case "DISMOUNT": {
            {
                if (vehicle _x != _x) then {
                    private _v = vehicle _x;
                    unassignVehicle _x;
                    [_x] orderGetIn false;
                    moveOut _x;
                    private _outPos = _v getRelPos [4.5 + (_forEachIndex * 1.2), 90 + (_forEachIndex * 25)];
                    _outPos set [2, 0];
                    _x setPosATL _outPos;
                };
            } forEach _targets;
            systemChat "[TAKIM KOMUTA] Tum ekip aractan indirildi.";
        };
        case "HEAL": {
            player setDamage 0;
            {
                _x setDamage 0;
            } forEach _targets;
            systemChat "[TAKIM KOMUTA] Lider ve manga uyelerine tam saha tedavisi uygulandi.";
        };
        case "REARM": {
            {
                private _u = _x;
                private _prim = primaryWeapon _u;
                if (_prim != "") then {
                    private _mags = getArray (configFile >> "CfgWeapons" >> _prim >> "magazines");
                    if (count _mags > 0) then {
                        for "_i" from 1 to 6 do { _u addMagazine (_mags select 0); };
                    };
                };
                _u addMagazine "HandGrenade";
                _u addMagazine "SmokeShell";
            } forEach _targets;
            systemChat "[TAKIM KOMUTA] Ekibe yedek sarjor ve el bombasi ikmali yapildi.";
        };
    };
    [] call fnc_sqcmdRefreshList;
};

fnc_sqcmdOpenMapOrder = {
    params ["_orderType"];
    private _targets = [] call fnc_sqcmdGetTargetUnits;
    if (count _targets == 0) exitWith { hint "Mangada emir verilecek asker yok!"; };

    SQCMD_SelectedTargets = _targets;
    SQCMD_MapOrderType = _orderType;
    closeDialog 0;
    openMap true;
    hint (if (_orderType == "MAP_MOVE") then {
        "HARITADAN EKIBIN GIDECEGI NOKTAYI TIKLAYIN"
    } else {
        "HARITADAN YOGUN BASKI ATISI YAPILACAK NOKTAYI TIKLAYIN (ANINDA YAYLIM ATESI)"
    });

    ["SQCMD_MapClick", "onMapSingleClick", {
        params ["_units", "_pos", "_alt", "_shift"];
        ["SQCMD_MapClick", "onMapSingleClick"] call BIS_fnc_removeStackedEventHandler;
        openMap false;

        private _grpUnits = SQCMD_SelectedTargets select { !isNull _x && {alive _x} };
        if (count _grpUnits == 0) then {
            _grpUnits = (units group player) select { !isPlayer _x && {alive _x} };
        };

        if (SQCMD_MapOrderType == "MAP_MOVE") then {
            {
                private _nextTok = (_x getVariable ["SQCMD_SuppressToken", 0]) + 1;
                _x setVariable ["SQCMD_SuppressToken", _nextTok];
                _x setVariable ["SQCMD_Suppressing", false];
                _x doWatch objNull;
                _x doMove (_pos getPos [2 + (_forEachIndex * 2), random 360]);
            } forEach _grpUnits;
            systemChat format ["[TAKIM KOMUTA] %1 asker %2 koordinatina intikal ediyor.", count _grpUnits, mapGridPosition _pos];
        } else {
            [_grpUnits, _pos, SQCMD_SuppressDuration] call fnc_sqcmdExecuteSuppressiveFire;
            systemChat format ["[YOGUN BASKI ATISI] %1 asker %2 bolgesine SIFIR GECIKMEYLE yaylim atesi acti!", count _grpUnits, mapGridPosition _pos];
        };
    }] call BIS_fnc_addStackedEventHandler;
};

fnc_sqcmdInitControls = {
    player addAction [
        "<t color='#44CCFF'>[Detayli Takim Komuta Menusu (Num 7)]</t>",
        { [] call fnc_sqcmdOpenDialog; },
        nil,
        92,
        false,
        true,
        "",
        "alive player"
    ];

    player addAction [
        "<t color='#FF5533'>[Ekip: Baktigim Yere Yogun Baski Atisi Ac]</t>",
        { [] call fnc_sqcmdSuppressCursorTarget; },
        nil,
        91,
        false,
        true,
        "",
        "alive player && {count ((units group player) select {!isPlayer _x && {alive _x}}) > 0}"
    ];

    player addAction [
        "<t color='#33FF99'>[Ekibi Aninda Yanima / Aracima Isinla]</t>",
        { ['TELEPORT_NOW'] call fnc_sqcmdIssueOrder; },
        nil,
        90,
        false,
        true,
        "",
        "alive player && {count ((units group player) select {!isPlayer _x && {alive _x}}) > 0}"
    ];

    // Oyuncu bir araca veya helikoptere bindiginde grubunu otomatik araca isinla
    if (!isNil "SQCMD_GetInEH") then {
        player removeEventHandler ["GetInMan", SQCMD_GetInEH];
    };
    SQCMD_GetInEH = player addEventHandler ["GetInMan", {
        params ["_unit", "_role", "_veh", "_turret"];
        if (SQCMD_AutoVehicleTP && {!isNull _veh}) then {
            [_veh] spawn {
                params ["_v"];
                uiSleep 0.25;
                if (!isNull player && {vehicle player == _v}) then {
                    [_v] call fnc_sqcmdTeleportSquadIntoVehicle;
                };
            };
        };
    }];

    // Oyuncu aractan indiginde ekibi de otomatik aractan indirip yanina al
    if (!isNil "SQCMD_GetOutEH") then {
        player removeEventHandler ["GetOutMan", SQCMD_GetOutEH];
    };
    SQCMD_GetOutEH = player addEventHandler ["GetOutMan", {
        params ["_unit", "_role", "_veh", "_turret"];
        if (SQCMD_AutoVehicleTP && {!isNull _veh}) then {
            [_veh] spawn {
                params ["_v"];
                uiSleep 0.35;
                if (!isNull player && {vehicle player == player}) then {
                    private _aiUnits = (units group player) select { !isPlayer _x && {alive _x} && {vehicle _x == _v} };
                    {
                        unassignVehicle _x;
                        [_x] orderGetIn false;
                        moveOut _x;
                        private _outSpot = player getRelPos [3.5 + (_forEachIndex * 1.2), 120 + (_forEachIndex * 25)];
                        _outSpot set [2, 0];
                        _x setPosATL _outSpot;
                        _x doFollow player;
                    } forEach _aiUnits;
                };
            };
        };
    }];

    // [Numpad 7] (DIK 71)
    if (!isNil "SQCMD_KeyHandler") then {
        (findDisplay 46) displayRemoveEventHandler ["KeyDown", SQCMD_KeyHandler];
    };
    SQCMD_KeyHandler = (findDisplay 46) displayAddEventHandler ["KeyDown", {
        params ["_ctrl", "_dik"];
        if (_dik == 71 && {alive player}) exitWith {
            if (isNull (findDisplay 99700)) then {
                [] call fnc_sqcmdOpenDialog;
            } else {
                closeDialog 0;
            };
            true
        };
        false
    }];
};

[] call fnc_sqcmdInitControls;
[] call fnc_sqcmdStartAutoFollowLoop;

player addEventHandler ["Respawn", {
    [] spawn {
        uiSleep 0.6;
        [] call fnc_sqcmdInitControls;
    };
}];
