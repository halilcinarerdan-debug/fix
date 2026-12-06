// ============================================================================
// Moral Sistemi, Sivil Ev Bombalama, Canli Bomba, CIA Ticareti & BLUFOR Sahara Us Ele Gecirme (Sunucu)
// ============================================================================

if (!isServer) exitWith {};

if (isNil "OPS_CivMorale") then {
    OPS_CivMorale = 50;
    publicVariable "OPS_CivMorale";
};

OPS_BombedHouses = [];
OPS_ActiveCiaSite = [];
OPS_ActiveBluforZone = [];

// 1. SIVIL MORALI GUNCELLEME
fnc_srvAdjustCivMorale = {
    params ["_delta", "_reason"];
    private _cur = missionNamespace getVariable ["OPS_CivMorale", 50];
    private _next = ((_cur + _delta) min 100) max 0;
    missionNamespace setVariable ["OPS_CivMorale", _next, true];

    private _signStr = if (_delta >= 0) then { format ["+%%%1", _delta] } else { format ["%%%1", _delta] };
    [format ["[SIVIL MORALI %1] Sebep: %2 | Guncel Sivil Morali: %%%3", _signStr, _reason, _next]] remoteExec ["systemChat", 0];
};

// 2. SIVIL EVINI BOMBALAMA GOREVI (Her bombalanan sivil evi morali -15 dusurur)
fnc_srvBombCivilianHouse = {
    params ["_targetPos", "_houseName", "_caller"];
    _targetPos set [2, 0];

    // Sivil tepkisi icin eve 2-3 sivil yerlestir
    private _civGrp = createGroup [civilian, true];
    private _civPool = ["C_Takistani_01_A_lxWS", "C_Takistani_02_A_lxWS", "C_Takistani_03_A_lxWS", "C_man_1"];
    for "_i" from 1 to 2 do {
        private _cls = "C_man_1";
        { if (isClass (configFile >> "CfgVehicles" >> _x)) exitWith { _cls = _x; }; } forEach _civPool;
        _civGrp createUnit [_cls, _targetPos getPos [3 + _i, random 360], [], 1, "FORM"];
    };

    // Bombalama (Hava / Topcu vurusu efekti + bina yikimi)
    private _smoke = createVehicle ["SmokeShellRed", _targetPos, [], 0, "NONE"];
    if (!isNull _caller) then {
        [format ["[EV BOMBALAMA GOREVI] %1 hedef alindi! Muhimmat 3 saniye icinde dusuyor...", _houseName]] remoteExec ["hint", _caller];
    };

    [_targetPos, _houseName, _caller] spawn {
        params ["_pos", "_hName", "_cmd"];
        sleep 3;

        for "_b" from 1 to 2 do {
            private _hit = _pos getPos [random 4, random 360];
            private _bomb = "Bo_GBU12_LGB" createVehicle [_hit select 0, _hit select 1, 35];
            _bomb setVectorDirAndUp [[0, 0, -1], [0, 1, 0]];
            _bomb setVelocity [0, 0, -80];
            sleep 0.35;
        };

        // Cevredeki sivil ev binalarini hasarlandir / yik
        {
            if !(_x in OPS_BombedHouses) then {
                OPS_BombedHouses pushBack _x;
                _x setDamage 1;
            };
        } forEach (nearestObjects [_pos, ["House", "Building"], 18]);

        // Her sivil evi bombalandiginda sivil morali -15 duser!
        [-15, format ["Sivil Evi Bombalandi (%1)", _hName]] call fnc_srvAdjustCivMorale;

        // Haritaya yikilan ev isareti koy
        private _mkr = createMarker [format ["OPS_BombedHouse_%1", count OPS_BombedHouses], _pos];
        _mkr setMarkerType "hd_destroy";
        _mkr setMarkerColor "ColorOrange";
        _mkr setMarkerText format ["Bombalanan Sivil Evi (-%%15 Moral)", _hName];

        if (!isNull _cmd) then {
            [format ["SIVIL EVI BOMBALANDI: %1
Halk arasinda korku ve ofke yayildi!
Sivil Morali: -%%15 (Guncel: %%%2)", _hName, missionNamespace getVariable ["OPS_CivMorale", 50]]] remoteExec ["hint", _cmd];
        };
    };
};

// 3. CANLI BOMBA (PBIED) YETISTIRME VE EKIBE KATMA
fnc_srvTrainSuicideBomber = {
    params ["_bomberType", "_caller"];
    if (isNull _caller) exitWith {};

    private _spawnPos = _caller getPos [5, getDir _caller];
    _spawnPos set [2, 0];
    private _grp = group _caller;

    // Sahara DLC (lxWS) yerel sarikli/sivil gorunumlu fedai sinifi
    private _clsCandidates = ["O_Tura_watcher_lxWS", "I_Tura_watcher_lxWS", "O_Tura_deserter_lxWS", "O_G_Soldier_F"];
    private _cls = "O_G_Soldier_F";
    { if (isClass (configFile >> "CfgVehicles" >> _x)) exitWith { _cls = _x; }; } forEach _clsCandidates;

    private _u = _grp createUnit [_cls, _spawnPos, [], 2, "FORM"];
    [_u] joinSilent _grp;

    private _title = switch (_bomberType) do {
        case "STEALTH_CIV": { "Sivil Gorunumlu Canli Bomba (PBIED)" };
        case "HEAVY_VEST":  { "Agir Yelekli Canli Bomba (2x GBU Gucu)" };
        case "FAST_RUNNER": { "Hizli Kosucu Fedai Canli Bomba" };
        default             { "Canli Bomba Fedaisi (PBIED)" };
    };

    _u setName _title;
    _u setVariable ["OPS_IsSuicideBomber", true, true];
    _u setVariable ["OPS_BomberType", _bomberType, true];

    // Yerel sivil/milis kiyafet ve patlayici yelek gorunumu
    removeAllWeapons _u;
    removeBackpack _u;
    private _unis = ["U_lxWS_Djella_01_lxWS", "U_lxWS_Djella_02_Brown", "U_lxWS_Takistani_01_A", "U_C_Poloshirt_stripped"];
    { if (isClass (configFile >> "CfgWeapons" >> _x)) exitWith { removeUniform _u; _u forceAddUniform _x; }; } forEach _unis;
    private _vests = ["V_TacVest_blk", "V_Chestrig_khk", "V_BandollierB_cbr"];
    { if (isClass (configFile >> "CfgWeapons" >> _x)) exitWith { removeVest _u; _u addVest _x; }; } forEach _vests;
    private _heads = ["lxWS_H_turban_01_black", "lxWS_H_turban_02_sand", "H_Shemag_olive"];
    { if (isClass (configFile >> "CfgWeapons" >> _x)) exitWith { removeHeadgear _u; _u addHeadgear _x; }; } forEach _heads;

    _u setBehaviour "CARELESS";
    _u allowFleeing 0;
    if (_bomberType == "FAST_RUNNER") then {
        _u setAnimSpeedCoef 1.35;
    };

    // Olunce otomatik patlama tetikleyicisi
    _u addEventHandler ["Killed", {
        params ["_unit"];
        if (_unit getVariable ["OPS_Detonated", false]) exitWith {};
        _unit setVariable ["OPS_Detonated", true, true];
        private _p = getPosATL _unit;
        private _bType = _unit getVariable ["OPS_BomberType", "STEALTH_CIV"];
        "Bo_GBU12_LGB" createVehicle _p;
        if (_bType == "HEAVY_VEST") then {
            "Bo_GBU12_LGB" createVehicle (_p getPos [3, 90]);
        };
    }];

    // Oyunculara yakininda patlatma aksiyonu ekle
    [_u] remoteExec ["fnc_cltAddBomberActions", 0, true];

    [format ["%1 yetistirildi ve ekibinize katildi! Yakinina giderek veya [Num 5] haritadan hedefe gonderip patlatabilirsiniz.", _title]] remoteExec ["hint", _caller];
};

// Canli bombayi uzaktan veya hedefe varinca patlat
fnc_srvDetonateBomberUnit = {
    params ["_bomber"];
    if (isNull _bomber || {!alive _bomber}) exitWith {};
    if (_bomber getVariable ["OPS_Detonated", false]) exitWith {};
    _bomber setVariable ["OPS_Detonated", true, true];

    private _p = getPosATL _bomber;
    private _bType = _bomber getVariable ["OPS_BomberType", "STEALTH_CIV"];
    "Bo_GBU12_LGB" createVehicle _p;
    if (_bType == "HEAVY_VEST") then {
        "Bo_GBU12_LGB" createVehicle (_p getPos [4, 0]);
    };
    _bomber setDamage 1;
};

// Canli bombayi harita hedefine kosturup otomatik patlat
fnc_srvDispatchBomberToPos = {
    params ["_targetPos", "_caller"];
    if (isNull _caller) exitWith {};
    _targetPos set [2, 0];

    private _bombers = (units group _caller) select { alive _x && (_x getVariable ["OPS_IsSuicideBomber", false]) };
    if (count _bombers == 0) exitWith {
        ["Ekibinizde aktif bir Canli Bomba bulunamadi! Once [Num 5] panelinden yetistirin."] remoteExec ["hint", _caller];
    };

    private _bomber = _bombers select 0;
    [_bomber] joinSilent (createGroup [east, true]);
    _bomber setBehaviour "CARELESS";
    _bomber setSpeedMode "FULL";
    _bomber allowFleeing 0;
    _bomber doMove _targetPos;

    ["Canli Bomba hedef noktaya dogru kosmaya basladi! Hedefe 7 metre yaklastiginda kendini patlatacak."] remoteExec ["hint", _caller];

    [_bomber, _targetPos] spawn {
        params ["_u", "_dest"];
        while {alive _u && !(_u getVariable ["OPS_Detonated", false])} do {
            if ((_u distance2D _dest) < 7) exitWith {
                [_u] call fnc_srvDetonateBomberUnit;
            };
            _u doMove _dest;
            sleep 1;
        };
    };
};

// 4. CIA GIZLI SILAH TICARETI GOREVI
fnc_srvStartCiaTradeMission = {
    params ["_caller"];
    if (isNull _caller) exitWith {};

    // Eski CIA bulusma noktasini temizle
    if (count OPS_ActiveCiaSite > 0) then {
        OPS_ActiveCiaSite params ["_oldGrp", "_oldObjs", "_oldMkr"];
        { if (!isNull _x) then { deleteVehicle _x; }; } forEach (units _oldGrp);
        { if (!isNull _x) then { deleteVehicle _x; }; } forEach _oldObjs;
        deleteMarker _oldMkr;
    };

    private _pPos = getPosATL _caller;
    private _meetPos = [_pPos, 280, 650, 8, 0, 0.35, 0] call BIS_fnc_findSafePos;
    if (count _meetPos < 2) then { _meetPos = _pPos getPos [320, random 360]; };
    _meetPos set [2, 0];

    private _ciaGrp = createGroup [civilian, true];
    private _objs = [];

    // CIA Siyah SUV + Silah Kasalari + Gizli CIA Ajanlari
    private _suvCls = if (isClass (configFile >> "CfgVehicles" >> "C_SUV_01_F")) then { "C_SUV_01_F" } else { "C_Offroad_01_F" };
    private _suv = createVehicle [_suvCls, _meetPos, [], 0, "NONE"];
    _suv setObjectTextureGlobal [0, "#(argb,8,8,3)color(0.05,0.05,0.05,1)"];
    _objs pushBack _suv;

    private _crate1 = createVehicle ["Box_NATO_WpsSpecial_F", _meetPos getPos [4, 90], [], 0, "CAN_COLLIDE"];
    private _crate2 = createVehicle ["Box_East_WpsLaunch_F", _meetPos getPos [4, 270], [], 0, "CAN_COLLIDE"];
    _objs pushBack _crate1;
    _objs pushBack _crate2;

    private _agent = _ciaGrp createUnit ["C_man_polo_1_F", _meetPos getPos [2.5, 0], [], 0, "FORM"];
    _agent setName "CIA Saha Sorumlusu (Ajan Miller)";
    removeUniform _agent;
    _agent forceAddUniform "U_C_FormalSuit_01_black_F";
    removeHeadgear _agent;
    _agent addGoggles "G_Aviator";
    _agent setCaptive true;
    _agent disableAI "MOVE";

    for "_g" from 1 to 2 do {
        private _guard = _ciaGrp createUnit ["C_man_polo_2_F", _meetPos getPos [5, _g * 140], [], 0, "FORM"];
        _guard setName format ["CIA Gizli Koruma #%1", _g];
        removeUniform _guard;
        _guard forceAddUniform "U_C_FormalSuit_01_gray_F";
        _guard addVest "V_TacVest_blk";
        _guard addWeapon "SMG_01_F";
        _guard addMagazine "30Rnd_45ACP_Mag_SMG_01";
        _guard setCaptive true;
        _guard disableAI "MOVE";
    };

    private _mkr = createMarker ["OPS_CIA_MeetMarker", _meetPos];
    _mkr setMarkerType "mil_pickup";
    _mkr setMarkerColor "ColorBLUFOR";
    _mkr setMarkerText "CIA GIZLI SILAH TICARETI BULUSMA NOKTASI";

    OPS_ActiveCiaSite = [_ciaGrp, _objs, _mkr];
    missionNamespace setVariable ["OPS_CiaMeetPos", _meetPos, true];

    [_agent] remoteExec ["fnc_cltAddCiaActions", 0, true];

    ["[CIA GOREVI] CIA Saha Sorumlusu bolgeye indi! Haritadaki mavi 'CIA GIZLI SILAH TICARETI' noktasina gidin veya [Num 5] panelinden silah kasasi alin / uyusturucu takasi yapin."] remoteExec ["hint", _caller];
};

// CIA Silah Kasasi Teslimati
fnc_srvDeliverCiaWeaponCrate = {
    params ["_packId", "_buyer"];
    if (isNull _buyer) exitWith {};

    private _dropPos = _buyer getPos [3.5, getDir _buyer];
    private _crate = createVehicle ["Box_NATO_WpsSpecial_F", _dropPos, [], 0, "CAN_COLLIDE"];
    clearWeaponCargoGlobal _crate;
    clearMagazineCargoGlobal _crate;
    clearItemCargoGlobal _crate;
    clearBackpackCargoGlobal _crate;

    switch (_packId) do {
        case "CIA_ASSAULT": {
            _crate addWeaponCargoGlobal ["arifle_SPAR_01_blk_F", 4];
            _crate addWeaponCargoGlobal ["arifle_MX_Black_F", 4];
            _crate addMagazineCargoGlobal ["30Rnd_556x45_Stanag", 40];
            _crate addMagazineCargoGlobal ["30Rnd_65x39_caseless_black_mag", 40];
            _crate addItemCargoGlobal ["optic_Holosight_blk_F", 6];
            _crate addItemCargoGlobal ["muzzle_snds_M", 6];
        };
        case "CIA_HEAVY_AT": {
            _crate addWeaponCargoGlobal ["launch_MRAWS_green_F", 3];
            _crate addWeaponCargoGlobal ["launch_NLAW_F", 3];
            _crate addWeaponCargoGlobal ["LMG_Mk200_black_F", 2];
            _crate addMagazineCargoGlobal ["MRAWS_HEAT_F", 15];
            _crate addMagazineCargoGlobal ["200Rnd_65x39_cased_Box", 12];
        };
        case "CIA_SNIPER_SPEC": {
            _crate addWeaponCargoGlobal ["srifle_DMR_02_F", 2];
            _crate addWeaponCargoGlobal ["srifle_LRR_F", 2];
            _crate addMagazineCargoGlobal ["10Rnd_338_Mag", 20];
            _crate addMagazineCargoGlobal ["7Rnd_408_Mag", 20];
            _crate addItemCargoGlobal ["optic_LRPS", 4];
            _crate addItemCargoGlobal ["optic_Nightstalker", 2];
        };
        case "CIA_EXPLOSIVES": {
            _crate addMagazineCargoGlobal ["DemoCharge_Remote_Mag", 15];
            _crate addMagazineCargoGlobal ["SatchelCharge_Remote_Mag", 8];
            _crate addMagazineCargoGlobal ["APERSTripMine_Wire_Mag", 12];
            _crate addMagazineCargoGlobal ["HandGrenade", 25];
            _crate addItemCargoGlobal ["MineDetector", 4];
        };
    };

    ["CIA Silah Kasasi bulundugunuz yere teslim edildi! Icerisinden tum silahlari alabilirsiniz."] remoteExec ["hint", _buyer];
};

// 5. BLUFOR WESTERN SAHARA DLC AMERIKAN ASKERI MESKUN MAHAL (CQB / KASABA-KOY) ELE GECIRME GOREVI
fnc_srvResolveUrbanCompound = {
    params ["_rawPos", ["_useExactArea", false]];
    private _center = _rawPos;

    if (!_useExactArea) then {
        // Sefrou-Ramal haritasindaki tum meskun mahal sehir/kasaba/koy merkezlerini tercih et
        private _locs = nearestLocations [_rawPos, ["NameCityCapital", "NameCity", "NameVillage", "NameLocal"], worldSize];
        if (count _locs > 0) then {
            _center = locationPosition (selectRandom _locs);
        };
    } else {
        // Haritada secilen noktaya 450m mesafede meskun mahal varsa dogrudan o kasaba/koy binalarini tercih et
        private _nearUrban = nearestLocations [_rawPos, ["NameCityCapital", "NameCity", "NameVillage", "NameLocal"], 450];
        if (count _nearUrban > 0) then {
            _center = locationPosition (_nearUrban select 0);
        };
    };
    _center set [2, 0];

    // Meskun mahaldeki girilebilir binalari ve ic oda pozisyonlarini (buildingPos) bul
    private _buildings = nearestObjects [_center, ["House", "Building"], 160];
    if (count _buildings > 35) then { _buildings resize 35; };
    private _enterable = [];
    {
        private _bPos = _x buildingPos -1;
        if (count _bPos >= 2) then {
            _enterable pushBack [_x, _bPos];
        };
    } forEach _buildings;

    if (count _enterable > 0) then {
        private _mainBldEntry = _enterable select 0;
        private _mainPos = getPosATL (_mainBldEntry select 0);
        [_mainPos, _enterable]
    } else {
        private _safe = [_center, 0, 80, 5, 0, 0.4, 0] call BIS_fnc_findSafePos;
        _safe set [2, 0];
        [_safe, []]
    };
};

fnc_srvStartBluforBaseCapture = {
    params ["_rawZonePos", "_zoneName", "_caller", ["_useExactMapPos", false]];
    _rawZonePos set [2, 0];

    // Eski BLUFOR meskun mahal gorevini temizle
    if (count OPS_ActiveBluforZone > 0) then {
        OPS_ActiveBluforZone params ["_oldGrp", "_oldObjs", "_oldMkr", "_oldZoneMkr"];
        { if (!isNull _x) then { deleteVehicle _x; }; } forEach (units _oldGrp);
        { if (!isNull _x) then { deleteVehicle _x; }; } forEach _oldObjs;
        deleteMarker _oldMkr;
        deleteMarker _oldZoneMkr;
    };

    // Meskun mahal (kasaba/koy + girilebilir binalar) cozumu
    private _urbanData = [_rawZonePos, _useExactMapPos] call fnc_srvResolveUrbanCompound;
    _urbanData params ["_zonePos", "_enterableBuildings"];
    _zonePos set [2, 0];

    private _nearestLocs = nearestLocations [_zonePos, ["NameCityCapital", "NameCity", "NameVillage", "NameLocal"], 800];
    private _townTag = if (count _nearestLocs > 0) then { text (_nearestLocs select 0) } else { format ["Grid %1", mapGridPosition _zonePos] };
    if (_townTag == "") then { _townTag = format ["Grid %1", mapGridPosition _zonePos]; };
    private _fullZoneName = format ["%1 [%2 - Meskun Mahal]", _zoneName, _townTag];

    private _objs = [];
    private _bluGrp = createGroup [west, true];

    // Goreve girildiginde oyuncunun tarafina (BLUFOR/OPFOR) gore otomatik dost AI taarruz takviyesi
    [_zonePos, _caller, _fullZoneName] call fnc_srvDispatchAutoFriendlyAttack;

    // Meskun mahal karargah binasi onune Amerikan bayragi ve sokak/kapi kum torbasi tahkimati
    private _flag = createVehicle ["Flag_US_F", _zonePos getPos [5, 45], [], 0, "CAN_COLLIDE"];
    _objs pushBack _flag;

    for "_b" from 0 to 3 do {
        private _wallPos = [_zonePos getPos [14, _b * 90], 0, 12, 2, 0, 0.5, 0] call BIS_fnc_findSafePos;
        if (count _wallPos >= 2) then {
            private _wall = createVehicle ["Land_BagFence_Long_F", _wallPos, [], 0, "CAN_COLLIDE"];
            _wall setDir (_b * 90);
            _objs pushBack _wall;
        };
    };

    // Western Sahara DLC Amerikan / BLUFOR Asker Havuzu (Fallback korumali)
    private _usPool = [
        "B_ION_Soldier_lxWS",
        "B_ION_Soldier_AR_lxWS",
        "B_ION_Soldier_GL_lxWS",
        "B_ION_Soldier_LAT_lxWS",
        "B_ION_marksman_lxWS",
        "B_ION_medic_lxWS",
        "B_Soldier_SL_F",
        "B_Soldier_F",
        "B_Soldier_AR_F",
        "B_Soldier_LAT_F",
        "B_Soldier_M_F"
    ];
    private _validUsPool = _usPool select { isClass (configFile >> "CfgVehicles" >> _x) };
    if (count _validUsPool == 0) then { _validUsPool = ["B_Soldier_F"]; };

    // Tum girilebilir meskun mahal binalarinin ic odalarini ve catilarini topla
    private _allRoomPositions = [];
    {
        _x params ["_bld", "_posList"];
        {
            _allRoomPositions pushBack _x;
        } forEach _posList;
    } forEach _enterableBuildings;

    // 16 Amerikan / BLUFOR Askeri: 11 tanesi dogrudan binalarin ic odalarina & catilarina (CQB), 5 tanesi sokak/avlu devriyesine
    private _indoorCount = (count _allRoomPositions) min 11;
    for "_i" from 0 to (_indoorCount - 1) do {
        private _cls = selectRandom _validUsPool;
        private _roomPos = _allRoomPositions select _i;
        private _u = _bluGrp createUnit [_cls, _roomPos, [], 0, "CAN_COLLIDE"];
        _u setPosATL _roomPos;
        _u setDir (random 360);
        _u disableAI "PATH";
        _u setUnitPos (selectRandom ["UP", "MIDDLE"]);
        _u setSkill 0.65;
    };

    private _streetCount = 16 - _indoorCount;
    for "_s" from 1 to _streetCount do {
        private _cls = selectRandom _validUsPool;
        private _sPos = [_zonePos, 6, 45, 2, 0, 0.5, 0] call BIS_fnc_findSafePos;
        if (count _sPos < 2) then { _sPos = _zonePos getPos [12 + random 25, random 360]; };
        private _u = _bluGrp createUnit [_cls, _sPos, [], 1, "FORM"];
        _u setSkill 0.65;
    };

    // Meskun mahal ana caddesine Zirhli Amerikan Devriye Araci (Sahara DLC / MRAP HMG)
    private _roads = _zonePos nearRoads 65;
    private _vehPos = if (count _roads > 0) then { getPosATL (selectRandom _roads) } else { [_zonePos, 15, 55, 4, 0, 0.5, 0] call BIS_fnc_findSafePos };
    if (count _vehPos >= 2) then {
        private _vehCandidates = ["B_ION_Offroad_armed_lxWS", "B_MRAP_01_hmg_F", "B_APC_Wheeled_01_cannon_F"];
        private _vCls = "B_MRAP_01_hmg_F";
        { if (isClass (configFile >> "CfgVehicles" >> _x)) exitWith { _vCls = _x; }; } forEach _vehCandidates;
        private _veh = createVehicle [_vCls, _vehPos, [], 0, "NONE"];
        _objs pushBack _veh;
        createVehicleCrew _veh;
        (crew _veh) joinSilent _bluGrp;
    };

    // Sokak ici devriye grubu
    if (!isNil "lambs_wp_fnc_taskPatrol") then {
        [_bluGrp, _zonePos, 55] call lambs_wp_fnc_taskPatrol;
    };

    // Harita isaretleri
    private _zoneMkr = createMarker ["OPS_BluforZoneArea", _zonePos];
    _zoneMkr setMarkerShape "ELLIPSE";
    _zoneMkr setMarkerSize [110, 110];
    _zoneMkr setMarkerBrush "SolidBorder";
    _zoneMkr setMarkerColor "ColorBLUFOR";
    _zoneMkr setMarkerAlpha 0.35;

    private _mkr = createMarker ["OPS_BluforZoneIcon", _zonePos];
    _mkr setMarkerType "b_hq";
    _mkr setMarkerColor "ColorBLUFOR";
    _mkr setMarkerText format ["MESKUN MAHAL ABD / BLUFOR BOLGESI: %1", _fullZoneName];

    OPS_ActiveBluforZone = [_bluGrp, _objs, _mkr, _zoneMkr];
    missionNamespace setVariable ["OPS_BluforZoneActive", true, true];
    missionNamespace setVariable ["OPS_BluforZoneName", _fullZoneName, true];
    missionNamespace setVariable ["OPS_BluforZonePos", _zonePos, true];

    [format ["[MESKUN MAHAL ABD US OPERASYONU] %1 bolgesindeki binalar ve sokaklar Amerikan / BLUFOR birliklerince tutuldu! Tum binalari temizleyip bolgeyi ele gecirin (+$5000 Odul).", _fullZoneName]] remoteExec ["systemChat", 0];

    // Ele Gecirme Kontrol Dongusu
    [_bluGrp, _zonePos, _fullZoneName, _flag, _mkr, _zoneMkr, _caller] spawn {
        params ["_grp", "_pos", "_zName", "_flag", "_mkr", "_zoneMkr", "_cmd"];
        while {true} do {
            sleep 3;
            private _aliveEnemies = { alive _x && (_x distance2D _pos) < 150 } count (units _grp);
            if (_aliveEnemies == 0) exitWith {
                if (!isNull _flag) then {
                    _flag setFlagTexture "\A3\Data_F\Flags\Flag_green_CO.paa";
                };
                _mkr setMarkerColor "ColorOPFOR";
                _mkr setMarkerText format ["ELE GECIRILDI (MESKUN MAHAL BIZDE): %1", _zName];
                _zoneMkr setMarkerColor "ColorOPFOR";

                missionNamespace setVariable ["OPS_BluforZoneActive", false, true];

                if (!isNull _cmd && {alive _cmd}) then {
                    private _curMoney = _cmd getVariable ["RP_Money", 2500];
                    _cmd setVariable ["RP_Money", _curMoney + 5000, true];
                    [format ["ZAFER! MESKUN MAHAL ABD / BLUFOR BOLGESI ELE GECIRILDI!
Bolge: %1
Ganimet Odulu: +$5000 (Toplam Kasa: $%2)", _zName, _curMoney + 5000]] remoteExec ["hint", _cmd];
                };
                [format ["[BOLGE KONTROLU] %1 meskun mahal bolgesindeki Amerikan / BLUFOR birlikleri tamamen temizlendi! (+$5000)", _zName]] remoteExec ["systemChat", 0];
            };
        };
    };
};
