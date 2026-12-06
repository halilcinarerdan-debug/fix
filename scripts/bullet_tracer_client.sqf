// ============================================================================
// GERCEKCI GORUNUR TRACER, YOGUN NAMLU DUMANI & TOZ/DUMAN VURULMA EFEKTI (v50)
// Kisayol: [Numpad +] (DIK 78) veya Fare Tekerlegi Menusu
//
// Ozellikler:
// 1. MUZZLE FLASH KALDIRILDI & ACE TRACER KALDIRILDI:
//    - Ekstra namlu alevi efektleri tamamen kaldirildi.
//    - ACE tracer mermi degistirme kaldirildi; merminin kendi balistigi korunur.
// 2. GERCEKCI & YUKSEK GORUNURLUKLU TRACER:
//    - Ateslenen her mermi (oyuncu, dost ve dusman) havada ilerlerken parlak
//      kirmizi cekirdekli ve sicak turuncu-kirmizi hareli gercekci iz cizer.
//    - Merminin hangi tepeden, pencereden veya calidan sikildigi gunduz bile
//      net gorulur.
// 3. YOGUN NAMLU DUMANI (HEAVY MUZZLE SMOKE):
//    - Silah her ateslendiginde namlu ucundan ileri dogru uzanan ve havaya
//      yayilan gercekci, yogun barut dumani bulutu olusturur.
// 4. KAN KALDIRILDI -> TOZ & DUMAN VURULMA EFEKTI (DUST & SMOKE HIT EFFECT):
//    - Oyuncu veya NPC vuruldugunda kiyafet/ekipman uzerinden kan yerine
//      gercek hayattaki gibi kumas/toz ve duman bulutu (Dust + Smoke Hit) cikar.
// ============================================================================

if (!hasInterface) exitWith {};

TRACER_VisibleEnabled = true;
TRACER_ActiveStreaks = [];

// Kan efektlerini ve ekstra kan lekelerini bastir
if (isClass (configFile >> "CfgPatches" >> "ace_medical_blood")) then {
    missionNamespace setVariable ["ace_medical_blood_enabledFor", 0, true];
};

// Dengeli, gercekci namlu barut dumani (Muzzle Smoke - gorusu kapatmayan hafif/orta seviye)
fnc_spawnHeavyMuzzleSmoke = {
    params ["_muzzlePosATL", "_vecDir"];

    // Namludan ileri dogru cikan ince barut dumani suzmesi
    private _psJetSmoke = "#particlesource" createVehicleLocal _muzzlePosATL;
    _psJetSmoke setParticleParams [
        ["\A3\data_f\ParticleEffects\Universal\Universal", 16, 12, 8, 0],
        "",
        "Billboard",
        1,
        0.55,
        [0, 0, 0],
        (_vecDir vectorMultiply 3.6) vectorAdd [0, 0, 0.22],
        0,
        1.275,
        1.0,
        0.16,
        [0.14, 0.46, 0.78],
        [
            [0.82, 0.80, 0.76, 0.26],
            [0.76, 0.74, 0.70, 0.12],
            [0.72, 0.70, 0.66, 0.0]
        ],
        [0.08],
        0.12,
        0.10,
        "",
        "",
        ""
    ];
    _psJetSmoke setParticleRandom [0.04, [0.03, 0.03, 0.03], [0.45, 0.45, 0.35], 90, 0.15, [0, 0, 0, 0], 0, 0];
    _psJetSmoke setDropInterval 0.018;

    [_psJetSmoke] spawn {
        params ["_s1"];
        uiSleep 0.032;
        deleteVehicle _s1;
    };
};

// Oyuncu veya NPC vuruldugunda kan yerine gercekci Dust + Smoke Hit Effect olustur
fnc_spawnDustSmokeHitEffect = {
    params ["_hitPosATL", "_incomingVel"];
    private _dirBack = vectorNormalized (_incomingVel vectorMultiply -1);
    if ((vectorMagnitude _dirBack) < 0.1) then {
        _dirBack = [0, 0, 1];
    };

    // 1. Kiyafet / zirh uzerinden cikan yogun toz-kumas dumani (Dust Puff)
    private _psDust = "#particlesource" createVehicleLocal _hitPosATL;
    _psDust setParticleParams [
        ["\A3\data_f\ParticleEffects\Universal\Universal", 16, 12, 8, 0],
        "",
        "Billboard",
        1,
        1.10,
        [0, 0, 0],
        (_dirBack vectorMultiply 1.8) vectorAdd [0, 0, 0.55],
        0,
        1.275,
        1.0,
        0.18,
        [0.28, 1.05, 1.75],
        [
            [0.76, 0.70, 0.58, 0.68],
            [0.72, 0.66, 0.55, 0.38],
            [0.68, 0.64, 0.54, 0.0]
        ],
        [0.08],
        0.16,
        0.14,
        "",
        "",
        ""
    ];
    _psDust setParticleRandom [0.05, [0.12, 0.12, 0.14], [0.95, 0.95, 0.75], 140, 0.24, [0, 0, 0, 0], 0, 0];
    _psDust setDropInterval 0.008;

    // 2. Darbe aninda etrafa sacilan ince kum/toz zerrecikleri
    private _psGrit = "#particlesource" createVehicleLocal _hitPosATL;
    _psGrit setParticleParams [
        ["\A3\data_f\ParticleEffects\Universal\Universal", 16, 12, 8, 0],
        "",
        "Billboard",
        1,
        0.55,
        [0, 0, 0],
        (_dirBack vectorMultiply 3.2) vectorAdd [0, 0, 0.85],
        0,
        1.45,
        1.0,
        0.08,
        [0.14, 0.42, 0.68],
        [
            [0.68, 0.60, 0.48, 0.75],
            [0.65, 0.58, 0.46, 0.0]
        ],
        [0.08],
        0.2,
        0.15,
        "",
        "",
        ""
    ];
    _psGrit setParticleRandom [0.03, [0.08, 0.08, 0.10], [1.4, 1.4, 1.1], 180, 0.2, [0, 0, 0, 0], 0, 0];
    _psGrit setDropInterval 0.008;

    [_psDust, _psGrit] spawn {
        params ["_d", "_g"];
        uiSleep 0.055;
        deleteVehicle _d;
        deleteVehicle _g;
    };
};

// Her karede aktif mermilerin gercekci, parlak ve gorunur tracer izini ciz
if (!isNil "TRACER_Draw3DEH") then {
    removeMissionEventHandler ["Draw3D", TRACER_Draw3DEH];
};

TRACER_Draw3DEH = addMissionEventHandler ["Draw3D", {
    if (!TRACER_VisibleEnabled) exitWith {};
    if (count TRACER_ActiveStreaks == 0) exitWith {};

    private _now = diag_tickTime;
    private _keep = [];

    {
        _x params ["_proj", "_startPos", "_lastPos", "_birthTime", "_impactTime"];

        if (!isNull _proj) then {
            _lastPos = ASLToAGL (getPosASL _proj);
            _x set [2, _lastPos];
        } else {
            if (_impactTime < 0) then {
                _impactTime = _now;
                _x set [4, _impactTime];
            };
        };

        private _aliveAfterImpact = if (_impactTime < 0) then { 0 } else { _now - _impactTime };
        if ((_now - _birthTime) < 1.35 && {_aliveAfterImpact < 0.16}) then {
            private _vec = _lastPos vectorDiff _startPos;
            private _dist = vectorMagnitude _vec;

            if (_dist > 0.35) then {
                private _dir = _vec vectorMultiply (1 / _dist);
                // Gercekci tracer kuyruk uzunlugu (hizli mermi izi optik uzamasi)
                private _tailLen = (_dist min 26.0);
                private _tailPos = _lastPos vectorDiff (_dir vectorMultiply _tailLen);
                private _midPos  = _lastPos vectorDiff (_dir vectorMultiply (_tailLen * 0.45));

                private _alpha = if (_impactTime < 0) then { 1.0 } else { (1.0 - (_aliveAfterImpact / 0.16)) max 0 };

                // 1. Dis sicak turuncu-kirmizi hale (uzaktan gorunurluk icin)
                drawLine3D [_tailPos, _lastPos, [1.0, 0.22, 0.05, 0.72 * _alpha]];
                // 2. Orta parlak kirmizi tracer govdesi
                drawLine3D [_midPos, _lastPos, [1.0, 0.06, 0.03, 0.98 * _alpha]];
                // 3. On sicak beyaz-altin tracer cekirdegi (gercek fosforesan yanma ucu)
                private _tipTail = _lastPos vectorDiff (_dir vectorMultiply (_tailLen * 0.14));
                drawLine3D [_tipTail, _lastPos, [1.0, 0.92, 0.65, 1.0 * _alpha]];
            };
            _keep pushBack _x;
        };
    } forEach TRACER_ActiveStreaks;

    TRACER_ActiveStreaks = _keep;
}];

// Birime Tracer + Yogun Namlu Dumani + Kan Kapatma & Toz/Duman Vurulma Efekti bagla
fnc_attachRealisticTracerAndEffects = {
    params ["_unit"];
    if (isNull _unit || {!(_unit isKindOf "CAManBase")}) exitWith {};
    if (_unit getVariable ["REALISTIC_TRACER_SMOKE_EH", false]) exitWith {};
    _unit setVariable ["REALISTIC_TRACER_SMOKE_EH", true];

    // Motor seviyesinde kan cikisini devre disi birak
    _unit allowDamage true;

    // 1. Ates edildiginde: Muzzle flash YOK, yogun namlu dumani + gorunur tracer izi
    _unit addEventHandler ["FiredMan", {
        params ["_shooter", "_weapon", "_muzzle", "_mode", "_ammo", "_magazine", "_projectile", "_gunner"];
        if (isNull _projectile) exitWith {};
        if !(_ammo isKindOf "BulletBase") exitWith {};

        private _posASL = getPosASL _projectile;
        private _muzzlePosATL = ASLToATL _posASL;
        private _startAGL = ASLToAGL _posASL;
        private _vecDir = vectorDir _projectile;

        // Yogun namlu dumani (Muzzle flash tamamen kaldirildi)
        if ((player distance _shooter) < 850) then {
            [_muzzlePosATL, _vecDir] call fnc_spawnHeavyMuzzleSmoke;
        };

        // Gercekci gorunur tracer listesine ekle
        if (TRACER_VisibleEnabled && {(player distance _shooter) < 1600}) then {
            TRACER_ActiveStreaks pushBack [_projectile, _startAGL, _startAGL, diag_tickTime, -1];
        };
    }];

    // 2. NPC veya oyuncu vuruldugunda: Kan yerine Dust + Smoke Hit Effect cikar
    _unit addEventHandler ["HitPart", {
        {
            _x params ["_target", "_shooter", "_bullet", "_position", "_velocity", "_selection", "_ammo", "_vector", "_radius", "_surface", "_isDirect"];
            if (!isNull _target && {_target isKindOf "CAManBase"}) then {
                private _hitATL = ASLToATL _position;
                if ((player distance _target) < 700) then {
                    [_hitATL, _velocity] call fnc_spawnDustSmokeHitEffect;
                };
            };
        } forEach _this;
    }];
};

fnc_realisticTracerToggle = {
    TRACER_VisibleEnabled = !TRACER_VisibleEnabled;
    if (TRACER_VisibleEnabled) then {
        systemChat "[TRACER & DUMAN] Gercekci Gorunur Tracer, Yogun Namlu Dumani & Toz Hit Efekti AKTIF!";
        playSound "Click";
    } else {
        TRACER_ActiveStreaks = [];
        systemChat "[TRACER & DUMAN] Tracer izi kapatildi (Namlu dumani & toz hit aktif).";
        playSound "Click";
    };
};

fnc_realisticTracerInitControls = {
    player addAction [
        "<t color='#FF5533'>[Gercekci Tracer &amp; Duman Efekti Ac/Kapat (Num +)]</t>",
        { [] call fnc_realisticTracerToggle; },
        nil,
        83,
        false,
        true,
        "",
        "alive player"
    ];

    if (!isNil "TRACER_KeyHandler") then {
        (findDisplay 46) displayRemoveEventHandler ["KeyDown", TRACER_KeyHandler];
    };
    TRACER_KeyHandler = (findDisplay 46) displayAddEventHandler ["KeyDown", {
        params ["_ctrl", "_dik"];
        // DIK_ADD (Numpad +) = 78
        if (_dik == 78 && {alive player}) exitWith {
            [] call fnc_realisticTracerToggle;
            true
        };
        false
    }];
};

[] call fnc_realisticTracerInitControls;
[player] call fnc_attachRealisticTracerAndEffects;

// Sahadaki tum oyuncu ve NPC birimlere otomatik bagla ve kan lekelerini temizle
[] spawn {
    while {true} do {
        {
            if (alive _x && {!(_x getVariable ["REALISTIC_TRACER_SMOKE_EH", false])}) then {
                [_x] call fnc_attachRealisticTracerAndEffects;
            };
        } forEach allUnits;

        // Yerde veya karakter uzerinde olusan kan nesnelerini/lekelerini temizle
        {
            if ((toLower (typeOf _x)) find "blood" >= 0) then {
                deleteVehicle _x;
            };
        } forEach (player nearObjects ["All", 120]);

        sleep 1.5;
    };
};

player addEventHandler ["Respawn", {
    [] spawn {
        uiSleep 0.6;
        [player] call fnc_attachRealisticTracerAndEffects;
        [] call fnc_realisticTracerInitControls;
    };
}];
