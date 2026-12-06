// ============================================================================
// Yeralti Tarim & Western Sahara (Tura / SFIA) Taliban Gorunumlu Milis Altyapisi (v10)
// ============================================================================

if (!isServer) exitWith {};

CRT_PlotCounter = 0;

// Sahara DLC (lxWS) Taliban / Yerel Gerilla Sinif Secici (Fallback korumali)
fnc_srvResolveSaharaMilitiaClass = {
    params ["_roleType"];
    private _candidates = switch (_roleType) do {
        case "RIFLEMAN": { ["O_Tura_soldier_1_lxWS", "I_Tura_soldier_1_lxWS", "B_Tura_soldier_1_lxWS", "O_SFIA_soldier_lxWS", "O_G_Soldier_F"] };
        case "MG":       { ["O_Tura_soldier_MG_lxWS", "I_Tura_soldier_MG_lxWS", "O_SFIA_Soldier_AR_lxWS", "O_G_Soldier_AR_F"] };
        case "RPG":      { ["O_Tura_soldier_LAT_lxWS", "I_Tura_soldier_LAT_lxWS", "O_SFIA_Soldier_LAT_lxWS", "O_G_Soldier_LAT_F"] };
        case "SNIPER":   { ["O_Tura_soldier_3_lxWS", "I_Tura_soldier_3_lxWS", "O_SFIA_Sharpshooter_lxWS", "O_G_Soldier_M_F"] };
        case "MEDIC":    { ["O_Tura_soldier_2_lxWS", "I_Tura_soldier_2_lxWS", "O_SFIA_Medic_lxWS", "O_G_medic_F"] };
        case "CREW":     { ["O_Tura_soldier_2_lxWS", "I_Tura_soldier_2_lxWS", "O_SFIA_crew_lxWS", "O_G_Soldier_F"] };
        default          { ["O_Tura_soldier_1_lxWS", "I_Tura_soldier_1_lxWS", "O_G_Soldier_F"] };
    };
    private _chosen = "O_G_Soldier_F";
    {
        if (isClass (configFile >> "CfgVehicles" >> _x)) exitWith { _chosen = _x; };
    } forEach _candidates;
    _chosen
};

// Sahara DLC Taliban/Yerel Milis Gorunumu ve Yuksek Can Giydirme
fnc_srvEquipTalibanMilitia = {
    params ["_u", "_hpMultiplier", "_customName"];
    _u setName _customName;
    _u setSkill 0.85;
    _u setUnitTrait ["medic", true];
    _u setUnitTrait ["engineer", true];

    // Sahara DLC (lxWS) sarik/paskol/shemagh ve yerel kiyafetler
    private _headgears = [
        "lxWS_H_turban_01_black",
        "lxWS_H_turban_02_sand",
        "lxWS_H_turban_03_green",
        "lxWS_H_turban_04_gray",
        "H_Shemag_olive",
        "H_ShemagOpen_tan"
    ];
    private _validHead = "";
    {
        if (isClass (configFile >> "CfgWeapons" >> _x)) exitWith { _validHead = _x; };
    } forEach _headgears;

    // Eger birim zaten Tura (Sahara) degilse yerel kiyafet giydir
    if !((toLower (typeOf _u)) find "tura" >= 0) then {
        private _uniforms = ["U_lxWS_Takistani_01_A", "U_lxWS_Takistani_02_A", "U_lxWS_Takistani_03_A", "U_BG_Guerilla1_1", "U_BG_Guerilla2_1"];
        {
            if (isClass (configFile >> "CfgWeapons" >> _x)) exitWith {
                removeUniform _u;
                _u forceAddUniform _x;
            };
        } forEach _uniforms;
    };

    if (_validHead != "") then {
        removeHeadgear _u;
        _u addHeadgear (selectRandom (_headgears select { isClass (configFile >> "CfgWeapons" >> _x) }));
    };

    // Yuksek Can (300 - 400 HP Hasar Direnci)
    _u setVariable ["CRT_HpMult", _hpMultiplier, true];
    _u addEventHandler ["HandleDamage", {
        params ["_unit", "_selection", "_damage", "_source", "_projectile", "_hitIndex", "_instigator", "_hitPoint"];
        private _mult = _unit getVariable ["CRT_HpMult", 3];
        private _curDmg = if (_selection == "") then { damage _unit } else { _unit getHit _selection };
        private _added = (_damage - _curDmg) / _mult;
        (_curDmg + (_added max 0))
    }];
};

// 1. TARLA / SAKSI EKIMI BASLAT
fnc_srvPlantCrop = {
    params ["_cropType", "_pos", "_owner", ["_initialGrowth", 0]];
    if (isNull _owner) exitWith {};

    CRT_PlotCounter = CRT_PlotCounter + 1;
    private _plotId = format ["PLOT_%1", CRT_PlotCounter];

    private _cropName = switch (_cropType) do {
        case "CANNA": { "Kenevir Tarlasi" };
        case "OPIUM": { "Afyon / Hashas Tarlasi" };
        case "COCA":  { "Koka Tarlasi" };
        default       { "Kenevir Tarlasi" };
    };

    private _plants = [];
    // Bu bitki adlari CfgVehicles'ta degil (CfgNonAIVehicles / arazi nesnesi) oldugu icin createVehicle
    // "Cannot create non-ai vehicle" hatasi veriyordu. Model yolu config'ten okunur:
    // once createVehicle denenir, olmazsa createSimpleObject ile ayni model olusturulur.
    private _bushModels = ["Land_b_neriumO2d_F", "Land_b_ficusC2d_F", "Land_t_pinusN2s_F", "Land_b_thistle_thorn_green"];
    private _validBush = "";
    private _bushIsVehicle = false;
    private _bushModelPath = "";
    {
        private _cls = _x;
        if (isClass (configFile >> "CfgVehicles" >> _cls) && {getNumber (configFile >> "CfgVehicles" >> _cls >> "scope") >= 1}) exitWith {
            _validBush = _cls;
            _bushIsVehicle = true;
            _bushModelPath = getText (configFile >> "CfgVehicles" >> _cls >> "model");
        };
        if (isClass (configFile >> "CfgNonAIVehicles" >> _cls)) exitWith {
            _validBush = _cls;
            _bushModelPath = getText (configFile >> "CfgNonAIVehicles" >> _cls >> "model");
        };
    } forEach _bushModels;

    private _startZ = -0.85 + (0.85 * (_initialGrowth / 100));
    private _offsets = [[-1.2, -1.2, _startZ], [1.2, -1.2, _startZ], [-1.2, 1.2, _startZ], [1.2, 1.2, _startZ]];
    {
        private _pPos = [(_pos select 0) + (_x select 0), (_pos select 1) + (_x select 1), _x select 2];
        private _plant = objNull;
        if (_bushIsVehicle) then {
            _plant = createVehicle [_validBush, [_pos select 0, _pos select 1, 0], [], 0, "CAN_COLLIDE"];
        };
        if (isNull _plant && {_bushModelPath != ""}) then {
            _plant = createSimpleObject [_bushModelPath, ATLToASL _pPos];
        };
        if (!isNull _plant) then {
            _plant setPosATL _pPos;
            _plants pushBack _plant;
        };
    } forEach _offsets;

    private _centerObj = createVehicle ["Land_WaterBarrel_F", _pos, [], 0, "CAN_COLLIDE"];
    _centerObj setPosATL [_pos select 0, _pos select 1, 0];
    _centerObj setVariable ["CRT_PlotId", _plotId, true];
    _centerObj setVariable ["CRT_CropType", _cropType, true];
    _centerObj setVariable ["CRT_CropName", _cropName, true];
    _centerObj setVariable ["CRT_Growth", _initialGrowth, true];
    _centerObj setVariable ["CRT_Ready", (_initialGrowth >= 100), true];
    _centerObj setVariable ["CRT_Plants", _plants, false];

    [_centerObj] remoteExec ["fnc_cltAddHarvestAction", 0, true];

    if (_initialGrowth == 0) then {
        [format ["%1 ekildi! Buyumesi bekleniyor (Sulama/Gubre ile hizlandirabilirsiniz).", _cropName]] remoteExec ["hint", _owner];
    };

    [_centerObj, _plants, _cropName, _owner] spawn {
        params ["_centerObj", "_plants", "_cropName", "_owner"];
        private _growth = _centerObj getVariable ["CRT_Growth", 0];
        while {!isNull _centerObj && {_growth < 100}} do {
            sleep 3;
            if (isNull _centerObj) exitWith {};
            _growth = (_centerObj getVariable ["CRT_Growth", 0]) + 7;
            if (_growth > 100) then { _growth = 100; };
            _centerObj setVariable ["CRT_Growth", _growth, true];

            private _zOffset = -0.85 + (0.85 * (_growth / 100));
            {
                if (!isNull _x) then {
                    private _curP = getPosATL _x;
                    _x setPosATL [_curP select 0, _curP select 1, _zOffset];
                };
            } forEach _plants;
        };

        if (!isNull _centerObj) then {
            _centerObj setVariable ["CRT_Ready", true, true];
        };
    };
};

// 2. GUBRE / SULAMA ILE BUYUME HIZLANDIRMA
fnc_srvFertilizePlot = {
    params ["_centerObj", "_caller"];
    if (isNull _centerObj) exitWith {};
    private _cur = _centerObj getVariable ["CRT_Growth", 0];
    if (_cur >= 100) exitWith {
        ["Bu mahsul zaten %100 olgunlasmis!"] remoteExec ["hint", _caller];
    };
    private _next = (_cur + 35) min 100;
    _centerObj setVariable ["CRT_Growth", _next, true];
    [format ["Tarla sulandi ve gubrelendi! Buyume orani: %%%1", _next]] remoteExec ["hint", _caller];
};

// 3. MAHSUL HASAT ETME
fnc_srvHarvestComplete = {
    params ["_centerObj"];
    if (isNull _centerObj) exitWith {};
    private _plants = _centerObj getVariable ["CRT_Plants", []];
    {
        if (!isNull _x) then { deleteVehicle _x; };
    } forEach _plants;
    deleteVehicle _centerObj;
};

// 4. SAHARA DLC TALIBAN GORUNUMLU YUKSEK CANLI & ARACLI MILIS SATIN ALMA
fnc_srvBuyMercenaryPackage = {
    params ["_pkgId", "_buyer"];
    if (isNull _buyer) exitWith {};

    private _spawnPos = _buyer getPos [12, getDir _buyer];
    _spawnPos set [2, 0];
    private _grp = group _buyer;

    // Oyuncunun tarafina (West/Indep/East) uyumlu grupta Sahara Tura milisi olustur
    private _fncSpawnSaharaUnit = {
        params ["_grp", "_pos", "_roleType", "_hpMult", "_uName"];
        private _cls = [_roleType] call fnc_srvResolveSaharaMilitiaClass;
        private _u = _grp createUnit [_cls, _pos, [], 3, "FORM"];
        [_u] joinSilent _grp;
        [_u, _hpMult, _uName] call fnc_srvEquipTalibanMilitia;
        _u
    };

    switch (_pkgId) do {
        case "GUARD_HEAVY": {
            private _u = [_grp, _spawnPos, "MG", 3.5, "Agir Makineli Sahara Milisi (350 HP)"] call _fncSpawnSaharaUnit;
            ["350 HP Sahara Milis Agir Makineli Savascisi birliginize katildi!"] remoteExec ["hint", _buyer];
        };
        case "SQUAD_ELITE": {
            private _roles = ["RIFLEMAN", "MG", "RPG", "MEDIC"];
            private _names = ["Tura Nisanci Milis (300 HP)", "Tura Agir Makineli (300 HP)", "Tura RPG-7 Roketci (300 HP)", "Tura Sihhiyeci Milis (300 HP)"];
            {
                [_grp, _spawnPos getPos [3 + _forEachIndex * 2, random 360], _x, 3.0, _names select _forEachIndex] call _fncSpawnSaharaUnit;
            } forEach _roles;
            ["4 Kisilik 300 HP Sahara Taliban/Tura Milis Timi emrinize girdi!"] remoteExec ["hint", _buyer];
        };
        case "TECH_ARMORED": {
            // Western Sahara DLC Zirhli / Silahli Tura Pikap (Technical)
            private _vCandidates = ["O_Tura_Offroad_armor_armed_lxWS", "I_Tura_Offroad_armor_armed_lxWS", "B_Tura_Offroad_armor_armed_lxWS", "O_G_Offroad_01_armed_F"];
            private _vCls = "O_G_Offroad_01_armed_F";
            { if (isClass (configFile >> "CfgVehicles" >> _x)) exitWith { _vCls = _x; }; } forEach _vCandidates;

            private _veh = createVehicle [_vCls, _spawnPos, [], 0, "NONE"];
            _veh setDir (getDir _buyer);
            _veh setVariable ["CRT_OwnedVeh", true, true];

            private _d = [_grp, _spawnPos, "CREW", 3.0, "Zirhli Pikap Surucusu (300 HP)"] call _fncSpawnSaharaUnit;
            private _g = [_grp, _spawnPos, "MG", 3.0, "Zirhli Pikap Nisancisi (300 HP)"] call _fncSpawnSaharaUnit;
            _d moveInDriver _veh;
            _g moveInGunner _veh;
            ["Sahara Zirhli Silahli Pikap (Technical) ve 300 HP Milis Murettebati teslim edildi!"] remoteExec ["hint", _buyer];
        };
        case "APC_STRIKE": {
            // Western Sahara DLC SFIA / Tura Zirhli BTR / ZPT (Marid / Zamak ZU-23)
            private _vCandidates = ["O_SFIA_APC_Wheeled_02_hmg_lxWS", "O_SFIA_Truck_02_aa_lxWS", "O_APC_Wheeled_02_rcws_v2_F"];
            private _vCls = "O_APC_Wheeled_02_rcws_v2_F";
            { if (isClass (configFile >> "CfgVehicles" >> _x)) exitWith { _vCls = _x; }; } forEach _vCandidates;

            private _veh = createVehicle [_vCls, _spawnPos, [], 0, "NONE"];
            _veh setDir (getDir _buyer);
            _veh setVariable ["CRT_OwnedVeh", true, true];

            for "_i" from 1 to 3 do {
                private _c = [_grp, _spawnPos, "CREW", 4.0, format ["Zirhli Milis Personeli #%1 (400 HP)", _i]] call _fncSpawnSaharaUnit;
                _c moveInAny _veh;
            };
            ["Sahara Zirhli Muharebe Araci ve 400 HP Milis Ekibi emrinize verildi!"] remoteExec ["hint", _buyer];
        };
        case "HELI_GUNSHIP": {
            // Western Sahara DLC Silahli Helikopter
            private _vCandidates = ["O_SFIA_Heli_Attack_02_dynamicLoadout_lxWS", "I_E_Heli_light_03_dynamicLoadout_F", "O_Heli_Light_02_dynamicLoadout_F"];
            private _vCls = "O_Heli_Light_02_dynamicLoadout_F";
            { if (isClass (configFile >> "CfgVehicles" >> _x)) exitWith { _vCls = _x; }; } forEach _vCandidates;

            private _veh = createVehicle [_vCls, _spawnPos, [], 0, "NONE"];
            _veh setDir (getDir _buyer);
            _veh setVariable ["CRT_OwnedVeh", true, true];

            for "_i" from 1 to 2 do {
                private _p = [_grp, _spawnPos, "CREW", 4.0, format ["Milis Helikopter Pilotu #%1 (400 HP)", _i]] call _fncSpawnSaharaUnit;
                _p moveInAny _veh;
            };
            ["Silahli Taarruz Helikopteri ve 400 HP Milis Pilotlar teslim edildi!"] remoteExec ["hint", _buyer];
        };
    };
};

// 5. KAYITLI DUNYA VERILERINI (TARLALAR, MILISLER, ARACLAR) GERI YUKLEME
fnc_srvRestoreSavedWorld = {
    params ["_plots", "_squad", "_vehs", "_owner"];
    if (isNull _owner) exitWith {};
    private _grp = group _owner;

    // Kayitli tarlalari geri kur
    {
        _x params ["_cType", "_pPos", "_growth"];
        [_cType, _pPos, _owner, _growth] call fnc_srvPlantCrop;
    } forEach _plots;

    // Kayitli piyade milisleri geri kur
    {
        _x params ["_cls", "_uPos", "_hpMult", "_uName"];
        if !(isClass (configFile >> "CfgVehicles" >> _cls)) then { _cls = ["RIFLEMAN"] call fnc_srvResolveSaharaMilitiaClass; };
        private _u = _grp createUnit [_cls, _uPos, [], 2, "FORM"];
        [_u] joinSilent _grp;
        [_u, _hpMult, _uName] call fnc_srvEquipTalibanMilitia;
    } forEach _squad;

    // Kayitli araclari ve murettebati geri kur
    {
        _x params ["_vCls", "_vPos", "_vDir", "_vDmg", "_vFuel", "_crewData"];
        if (isClass (configFile >> "CfgVehicles" >> _vCls)) then {
            private _veh = createVehicle [_vCls, _vPos, [], 0, "NONE"];
            _veh setPosATL _vPos;
            _veh setDir _vDir;
            _veh setDamage _vDmg;
            _veh setFuel _vFuel;
            _veh setVariable ["CRT_OwnedVeh", true, true];

            {
                _x params ["_cCls", "_cHp", "_cName"];
                if !(isClass (configFile >> "CfgVehicles" >> _cCls)) then { _cCls = ["CREW"] call fnc_srvResolveSaharaMilitiaClass; };
                private _c = _grp createUnit [_cCls, _vPos, [], 2, "FORM"];
                [_c] joinSilent _grp;
                [_c, _cHp, _cName] call fnc_srvEquipTalibanMilitia;
                _c moveInAny _veh;
            } forEach _crewData;
        };
    } forEach _vehs;
};
