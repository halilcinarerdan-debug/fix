// ============================================================================
// KASK & ZIRH BALISTIK KORUMA SISTEMI (v54)
// - Hem oyunculara hem tum yapay zeka (AI) birimlerine otomatik uygulanir
// - Kask (Headgear) varsa kafa vuruslarinda tek yemeyi onler, kask zirh sinifina
//   gore (OPS-CORE / FAST / ECH / MICH / Hafif Kask) balistik sogurma saglar
// - Yelek (Vest) varsa govde/gogus/karin/omuz vuruslarinda plaka seviyesine
//   gore (Plate Carrier / Agir / Orta / Hafif Yelek) balistik koruma saglar
// - Kask veya yelegi olmayan techizatsiz hedefler normal balistik hasar alir
// - Agir patlamalar (GBU-12, topcu, roket) zirh korumasini asarak oldurur
// ============================================================================

if (isNil "BAL_ProcessedUnits") then {
    BAL_ProcessedUnits = [];
};

// Kask balistik koruma carpanini hesapla (1.0 = korumasiz, dusuk deger = yuksek koruma)
fnc_balGetHelmetFactor = {
    params ["_unit"];
    private _hg = headgear _unit;
    if (_hg == "") exitWith { 1.0 };

    private _cfg = configFile >> "CfgWeapons" >> _hg;
    if (!isClass _cfg) exitWith { 1.0 };

    // Kozmetik sapka / bere / sarik / shemagh kontrolu (balistik koruma vermez)
    private _hgLow = toLower _hg;
    if (
        (_hgLow find "boonie" >= 0) ||
        (_hgLow find "cap" >= 0) ||
        (_hgLow find "beret" >= 0) ||
        (_hgLow find "bandana" >= 0) ||
        (_hgLow find "shemag" >= 0) ||
        (_hgLow find "turban" >= 0) ||
        (_hgLow find "hat" >= 0) ||
        (_hgLow find "beanie" >= 0)
    ) exitWith { 1.0 };

    // CfgWeapons -> ItemInfo -> HitpointsProtectionInfo -> Head -> armor degerini oku
    private _headArmor = getNumber (_cfg >> "ItemInfo" >> "HitpointsProtectionInfo" >> "Head" >> "armor");

    // Modlu kasklarda armor degeri tanimli degilse sinif adina gore seviye belirle
    if (_headArmor <= 0) then {
        if (
            (_hgLow find "helmet" >= 0) ||
            (_hgLow find "opscore" >= 0) ||
            (_hgLow find "fast" >= 0) ||
            (_hgLow find "ach" >= 0) ||
            (_hgLow find "mich" >= 0) ||
            (_hgLow find "ech" >= 0) ||
            (_hgLow find "zsh" >= 0) ||
            (_hgLow find "6b47" >= 0) ||
            (_hgLow find "6b27" >= 0) ||
            (_hgLow find "altyn" >= 0) ||
            (_hgLow find "lwh" >= 0) ||
            (_hgLow find "pasgt" >= 0)
        ) then {
            _headArmor = 6;
        };
    };

    if (_headArmor <= 0) exitWith { 1.0 };

    // Balistik kask varsa kafa hasarini %62 - %78 oraninda sogur (tek yemeyi kesin onler)
    private _factor = switch (true) do {
        case (_headArmor >= 10): { 0.22 }; // Agir / Altyn / ECH seviye kask
        case (_headArmor >= 6):  { 0.28 }; // Standart Balistik Kask (FAST / ACH / 6B47)
        default                  { 0.36 }; // Hafif Taktik Kask
    };

    _factor
};

// Zirhli yelek balistik koruma carpanini hesapla
fnc_balGetVestFactor = {
    params ["_unit"];
    private _vst = vest _unit;
    if (_vst == "") exitWith { 1.0 };

    private _cfg = configFile >> "CfgWeapons" >> _vst;
    if (!isClass _cfg) exitWith { 1.0 };

    private _vstLow = toLower _vst;
    // Sadece hucum yelegi / palaska / bandolier ise (plakasiz) minimal koruma
    if (
        (_vstLow find "bandollier" >= 0) ||
        (_vstLow find "harness" >= 0) ||
        (_vstLow find "chestrig" >= 0) ||
        (_vstLow find "smersh" >= 0) ||
        (_vstLow find "legstrap" >= 0)
    ) exitWith { 0.78 };

    // CfgWeapons -> ItemInfo -> HitpointsProtectionInfo -> Chest / Body armor degerini oku
    private _chestArmor = getNumber (_cfg >> "ItemInfo" >> "HitpointsProtectionInfo" >> "Chest" >> "armor");
    private _bodyArmor  = getNumber (_cfg >> "ItemInfo" >> "HitpointsProtectionInfo" >> "Body" >> "armor");
    private _maxArmor   = _chestArmor max _bodyArmor;

    if (_maxArmor <= 0) then {
        if (
            (_vstLow find "plate" >= 0) ||
            (_vstLow find "carrier" >= 0) ||
            (_vstLow find "iotv" >= 0) ||
            (_vstLow find "spc" >= 0) ||
            (_vstLow find "mbav" >= 0) ||
            (_vstLow find "6b45" >= 0) ||
            (_vstLow find "6b23" >= 0) ||
            (_vstLow find "defender" >= 0) ||
            (_vstLow find "osprey" >= 0) ||
            (_vstLow find "armor" >= 0) ||
            (_vstLow find "kevlar" >= 0) ||
            (_vstLow find "flak" >= 0)
        ) then {
            _maxArmor = 16;
        } else {
            if (_vstLow find "tacvest" >= 0 || {_vstLow find "vest" >= 0}) then {
                _maxArmor = 8;
            };
        };
    };

    if (_maxArmor <= 0) exitWith { 0.85 };

    // Plaka seviyesine gore govde hasar carpani
    private _factor = switch (true) do {
        case (_maxArmor >= 20): { 0.26 }; // Seviye IV Agir Plaka (Plate Carrier GL / 6B45 / IOTV)
        case (_maxArmor >= 12): { 0.34 }; // Seviye III Standart Plaka (Plate Carrier 1/2 / SPC)
        case (_maxArmor >= 6):  { 0.50 }; // Hafif Kevlar / Taktik Yelek
        default                 { 0.72 }; // Basit Yelek
    };

    _factor
};

// Tekil birime balistik kask & yelek korumasi bagla
fnc_balAttachUnit = {
    params ["_u"];
    if (isNull _u || {_u getVariable ["BAL_Attached", false]}) exitWith {};
    _u setVariable ["BAL_Attached", true];

    _u addEventHandler ["HandleDamage", {
        params ["_unit", "_selection", "_damage", "_source", "_projectile", "_hitIndex", "_instigator", "_hitPoint"];

        if (!alive _unit) exitWith { _damage };

        // Mevcut hasari al
        private _curDmg = if (_selection == "") then {
            damage _unit
        } else {
            _unit getHit _selection
        };

        private _incomingDelta = _damage - _curDmg;
        if (_incomingDelta <= 0) exitWith { _curDmg };

        // Kartel / Boss birimlerinin ozel yuksek HP carpanina saygi goster
        private _hpMult = _unit getVariable ["CRT_HpMult", 1];
        if (_hpMult > 1) then {
            _incomingDelta = _incomingDelta / _hpMult;
        };

        // Patlama / Topcu / GBU bombasi kontrolu (mermi degilse ve patlayici ise tam koruma vermez)
        private _isBullet = false;
        if (_projectile != "") then {
            private _ammoSim = toLower (getText (configFile >> "CfgAmmo" >> _projectile >> "simulation"));
            if (_ammoSim in ["shotbullet", "shotspread", "shotshell"]) then {
                _isBullet = true;
            };
        };

        // Vurulan bolgeyi tespit et
        private _selLow = toLower _selection;
        private _hpLow  = toLower _hitPoint;
        private _isHead = (_selLow in ["head", "face_hub", "neck"]) || (_hpLow find "head" >= 0) || (_hpLow find "face" >= 0);
        private _isTorso = (_selLow in ["body", "spine1", "spine2", "spine3", "pelvis", ""]) || (_hpLow find "body" >= 0) || (_hpLow find "chest" >= 0) || (_hpLow find "abdomen" >= 0) || (_hpLow find "diaphragm" >= 0);

        private _armorMult = 1.0;

        if (_isBullet) then {
            if (_isHead) then {
                _armorMult = [_unit] call fnc_balGetHelmetFactor;
            } else {
                if (_isTorso) then {
                    _armorMult = [_unit] call fnc_balGetVestFactor;
                } else {
                    // Kol / bacak vuruslarinda zirhli yelek varsa ikincil srapnel/sekme azaltmasi
                    private _vFac = [_unit] call fnc_balGetVestFactor;
                    if (_vFac < 0.75) then {
                        _armorMult = 0.78;
                    };
                };
            };
        } else {
            // Srapnel / el bombasi patlamasinda kask ve yelek kismi koruma saglar (GBU haric)
            if (_incomingDelta < 1.35) then {
                private _hFac = [_unit] call fnc_balGetHelmetFactor;
                private _vFac = [_unit] call fnc_balGetVestFactor;
                if (_hFac < 1.0 || {_vFac < 1.0}) then {
                    _armorMult = 0.65;
                };
            };
        };

        private _finalDelta = _incomingDelta * _armorMult;
        private _newDmg = _curDmg + _finalDelta;

        // Kask veya plaka yelek takiliysa tek mermide aninda olumu (one-shot) engelle
        if (_isBullet && {_armorMult <= 0.45}) then {
            if (_isHead && {_newDmg >= 0.88} && {_curDmg < 0.75}) then {
                _newDmg = 0.84;
                if (local _unit && {isPlayer _unit}) then {
                    addCamShake [14, 0.6, 25];
                    hintSilent "KASK BALISTIK KORUMA: Kafa isabeti kask tarafindan durduruldu!";
                };
            };
            if (_isTorso && {_newDmg >= 0.90} && {_curDmg < 0.72}) then {
                _newDmg = 0.82;
                if (local _unit && {isPlayer _unit}) then {
                    addCamShake [10, 0.5, 20];
                    hintSilent "BALISTIK PLAKA: Govde isabeti zirh yelegi tarafindan soguruldu!";
                };
            };
        };

        _newDmg
    }];
};

// Haritadaki tum mevcut ve sonradan spawn olan oyuncu + AI birimlerine bagla
[] spawn {
    while {true} do {
        {
            if (!isNull _x && {alive _x} && {!(_x getVariable ["BAL_Attached", false])}) then {
                [_x] call fnc_balAttachUnit;
            };
        } forEach allUnits;
        sleep 2.0;
    };
};
