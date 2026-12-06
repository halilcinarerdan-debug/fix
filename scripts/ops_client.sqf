// ============================================================================
// Moral Sistemi, Sivil Ev Bombalama, Canli Bomba, CIA Ticareti & BLUFOR Us Ele Gecirme ([Num 5])
// ============================================================================

if (!hasInterface) exitWith {};

if (isNil {missionNamespace getVariable "OPS_CivMorale"}) then {
    missionNamespace setVariable ["OPS_CivMorale", 50, true];
};

OPS_HouseCache = [];
OPS_MapActionMode = "";

OPS_BomberCatalog = [
    ["STEALTH_CIV", "Sivil Gorunumlu Canli Bomba (PBIED)", 800],
    ["HEAVY_VEST",  "Agir Yelekli Canli Bomba (Cift GBU Gucu)", 1500],
    ["FAST_RUNNER", "Hizli Kosucu Fedai Canli Bomba (+%35 Hiz)", 1100]
];

OPS_CiaWeaponsCatalog = [
    ["CIA_ASSAULT",     "CIA Ozel Taarruz Kasasi (4x SPAR-16 + 4x MX + Susturucu)", 1800],
    ["CIA_HEAVY_AT",    "CIA Agir Tanksavar Kasasi (3x MAAWS + 3x NLAW + Mk200)", 3200],
    ["CIA_SNIPER_SPEC", "CIA Keskin Nisanci Kasasi (2x M320 LRR + 2x Cyrus + Termal)", 2800],
    ["CIA_EXPLOSIVES",  "CIA Sabotaj & Patlayici Kasasi (15x C4 + 8x Satchel + Mayin)", 1600]
];

OPS_BluforPredefinedZones = [
    ["BLUFOR_1", "Kuzey Kasaba Karargahi (Meskun Mahal CQB - 16 ABD + Zirhli)"],
    ["BLUFOR_2", "Merkez Pazar & Belediye Binasi (Meskun Mahal - 16 ABD + MRAP)"],
    ["BLUFOR_3", "Guney Koy Yerleskesi (Meskun Mahal CQB - 16 ABD + HMG)"],
    ["BLUFOR_4", "Bati Mahalle Tahkimati (Meskun Mahal CQB - 16 ABD + Zirhli)"]
];

fnc_opsRefreshDialog = {
    private _disp = findDisplay 99100;
    if (isNull _disp) exitWith {};

    private _money = player getVariable ["RP_Money", 2500];
    private _morale = missionNamespace getVariable ["OPS_CivMorale", 50];
    private _moraleStatus = switch (true) do {
        case (_morale >= 75): { "YUKSEK BAGLILIK (Siviller Destekliyor)" };
        case (_morale >= 40): { "DENGELI / NOTR" };
        case (_morale >= 20): { "DUSUK MORAL (Korku ve Huzursuzluk)" };
        default               { "COKMUS MORAL (Isyan ve Kacis Riski)" };
    };

    (_disp displayCtrl 99101) ctrlSetText format [
        "  Kasa: $%1  |  Sivil Morali: %%%2 (%3)",
        _money, _morale, _moraleStatus
    ];

    private _moraleCtrl = _disp displayCtrl 99110;
    _moraleCtrl ctrlSetText format ["  SIVIL MORALI: %%%1  |  Ev Bombalama: -%%15", _morale];
    if (_morale >= 60) then {
        _moraleCtrl ctrlSetBackgroundColor [0.14, 0.45, 0.20, 0.95];
    } else {
        if (_morale >= 30) then {
            _moraleCtrl ctrlSetBackgroundColor [0.45, 0.35, 0.10, 0.95];
        } else {
            _moraleCtrl ctrlSetBackgroundColor [0.65, 0.14, 0.12, 0.95];
        };
    };

    // Sivil ev listesini doldur
    private _lbHouses = _disp displayCtrl 99111;
    lbClear _lbHouses;
    {
        _x params ["_bld", "_hName", "_hPos"];
        private _dist = round (player distance _hPos);
        private _isDestroyed = (damage _bld >= 0.9);
        private _tag = if (_isDestroyed) then { "[YIKILDI]" } else { "[SAGLAM]" };
        private _idx = _lbHouses lbAdd format ["%1 (%2m) %3", _hName, _dist, _tag];
        _lbHouses lbSetValue [_idx, _forEachIndex];
    } forEach OPS_HouseCache;
    if (lbSize _lbHouses > 0) then { _lbHouses lbSetCurSel 0; };

    // Canli bomba katalogu
    private _lbBomber = _disp displayCtrl 99120;
    lbClear _lbBomber;
    {
        _x params ["_id", "_label", "_cost"];
        private _idx = _lbBomber lbAdd format ["$%1 - %2", _cost, _label];
        _lbBomber lbSetData [_idx, _id];
        _lbBomber lbSetValue [_idx, _cost];
    } forEach OPS_BomberCatalog;
    if (lbSize _lbBomber > 0) then { _lbBomber lbSetCurSel 0; };

    // CIA silah katalogu
    private _lbCia = _disp displayCtrl 99132;
    lbClear _lbCia;
    {
        _x params ["_id", "_label", "_cost"];
        private _idx = _lbCia lbAdd format ["$%1 - %2", _cost, _label];
        _lbCia lbSetData [_idx, _id];
        _lbCia lbSetValue [_idx, _cost];
    } forEach OPS_CiaWeaponsCatalog;
    if (lbSize _lbCia > 0) then { _lbCia lbSetCurSel 0; };

    private _ciaPos = missionNamespace getVariable ["OPS_CiaMeetPos", []];
    if (count _ciaPos >= 2) then {
        (_disp displayCtrl 99130) ctrlSetText format ["  CIA Ajani Sahada! Mesafe: %1m", round (player distance2D _ciaPos)];
    } else {
        (_disp displayCtrl 99130) ctrlSetText "  CIA Durumu: Gorevi Baslatin";
    };

    // BLUFOR Sahara Usleri listesi
    private _lbBlu = _disp displayCtrl 99141;
    lbClear _lbBlu;
    {
        _x params ["_id", "_label"];
        private _idx = _lbBlu lbAdd _label;
        _lbBlu lbSetData [_idx, _id];
    } forEach OPS_BluforPredefinedZones;
    if (lbSize _lbBlu > 0) then { _lbBlu lbSetCurSel 0; };

    private _bluActive = missionNamespace getVariable ["OPS_BluforZoneActive", false];
    if (_bluActive) then {
        private _zName = missionNamespace getVariable ["OPS_BluforZoneName", "ABD Ussu"];
        (_disp displayCtrl 99140) ctrlSetText format ["  AKTIF HEDEF: %1", _zName];
    } else {
        (_disp displayCtrl 99140) ctrlSetText "  Hedef Us: Goreve Hazir (+$5000)";
    };
};

// Sivil evlerini tara
fnc_opsScanCivilianHouses = {
    OPS_HouseCache = [];
    private _buildings = nearestObjects [player, ["House", "Building"], 650];
    private _valid = _buildings select {
        (count (_x buildingPos -1) >= 1) && (damage _x < 0.9)
    };

    private _maxCount = (count _valid) min 15;
    for "_i" from 0 to (_maxCount - 1) do {
        private _bld = _valid select _i;
        private _hPos = getPosATL _bld;
        private _hName = format ["Sivil Konutu #%1 (Grid %2)", _i + 1, mapGridPosition _hPos];
        OPS_HouseCache pushBack [_bld, _hName, _hPos];
    };

    [] call fnc_opsRefreshDialog;
    hint format ["650m cevrede %1 adet sivil evi tespit edildi! Listeden secip bombalayabilirsiniz (Her ev -%%15 moral).", count OPS_HouseCache];
};

// Secili sivil evini bombala
fnc_opsBombSelectedHouse = {
    private _disp = findDisplay 99100;
    if (isNull _disp) exitWith {};
    private _lb = _disp displayCtrl 99111;
    private _sel = lbCurSel _lb;
    if (_sel < 0 || {count OPS_HouseCache == 0}) exitWith {
        hint "Once 'SIVIL EVLERINI TARA' butonuna basin ve listeden bir ev secin!";
    };

    private _idx = _lb lbValue _sel;
    private _entry = OPS_HouseCache select _idx;
    _entry params ["_bld", "_hName", "_hPos"];

    if (damage _bld >= 0.9) exitWith {
        hint "Bu sivil evi zaten bombalanip yikildi!";
    };

    [_hPos, _hName, player] remoteExec ["fnc_srvBombCivilianHouse", 2];
    [] spawn {
        sleep 3.6;
        [] call fnc_opsRefreshDialog;
        [true] call fnc_saveAllProgress;
    };
};

// Canli bomba yetistir
fnc_opsTrainSuicideBomber = {
    private _disp = findDisplay 99100;
    if (isNull _disp) exitWith {};
    private _lb = _disp displayCtrl 99120;
    private _sel = lbCurSel _lb;
    if (_sel < 0) exitWith {};

    private _bType = _lb lbData _sel;
    private _cost = _lb lbValue _sel;
    private _money = player getVariable ["RP_Money", 2500];

    if (_money < _cost) exitWith {
        hint format ["Canli bomba yetistirmek icin yetersiz bakiye! Gereken: $%1", _cost];
    };

    player setVariable ["RP_Money", _money - _cost, true];
    [_bType, player] remoteExec ["fnc_srvTrainSuicideBomber", 2];
    [] call fnc_opsRefreshDialog;
    [true] call fnc_saveAllProgress;
};

// Canli bomba yakininda patlatma aksiyonu
fnc_cltAddBomberActions = {
    params ["_bomber"];
    if (isNull _bomber) exitWith {};
    _bomber addAction [
        "<t color='#FF2222' size='1.2'>[CANLI BOMBAYI SIMDI PATLAT (PBIED)]</t>",
        {
            params ["_target"];
            [_target] remoteExec ["fnc_srvDetonateBomberUnit", 2];
        },
        nil,
        120,
        true,
        true,
        "",
        "alive _target && (_this distance _target < 35)"
    ];
};

// CIA Silah Ticareti Gorevi Baslat
fnc_opsStartCiaTradeMission = {
    [player] remoteExec ["fnc_srvStartCiaTradeMission", 2];
    [] spawn {
        sleep 0.5;
        [] call fnc_opsRefreshDialog;
    };
};

// CIA'dan Silah Kasasi Satin Al
fnc_opsBuyCiaPackage = {
    private _disp = findDisplay 99100;
    if (isNull _disp) exitWith {};
    private _lb = _disp displayCtrl 99132;
    private _sel = lbCurSel _lb;
    if (_sel < 0) exitWith {};

    private _packId = _lb lbData _sel;
    private _cost = _lb lbValue _sel;
    private _money = player getVariable ["RP_Money", 2500];
    if (_money < _cost) exitWith {
        hint format ["CIA silah kasasi icin yetersiz bakiye! Gereken: $%1", _cost];
    };

    player setVariable ["RP_Money", _money - _cost, true];
    [_packId, player] remoteExec ["fnc_srvDeliverCiaWeaponCrate", 2];
    [] call fnc_opsRefreshDialog;
    [true] call fnc_saveAllProgress;
};

// CIA Ajanina Toplu Uyusturucu Satisi (2x Fiyat + Sivil Morali +8)
fnc_opsSellDrugsToCia = {
    private _rc = player getVariable ["CRT_RawCanna", 0];
    private _ro = player getVariable ["CRT_RawOpium", 0];
    private _rk = player getVariable ["CRT_RawCoca", 0];
    private _pw = player getVariable ["CRT_PackWeed", 0];
    private _ph = player getVariable ["CRT_PackHeroin", 0];
    private _pc = player getVariable ["CRT_PackCoke", 0];

    private _total = _rc + _ro + _rk + _pw + _ph + _pc;
    if (_total <= 0) exitWith {
        hint "CIA ajanina satilacak kenevir/uyusturucu paketiniz yok! ([Num 3] menusunden uretin)";
    };

    private _earn = ((_rc * 180) + (_ro * 300) + (_rk * 450) + (_pw * 450) + (_ph * 800) + (_pc * 1200)) * 2;
    player setVariable ["CRT_RawCanna", 0, true];
    player setVariable ["CRT_RawOpium", 0, true];
    player setVariable ["CRT_RawCoca", 0, true];
    player setVariable ["CRT_PackWeed", 0, true];
    player setVariable ["CRT_PackHeroin", 0, true];
    player setVariable ["CRT_PackCoke", 0, true];

    private _money = player getVariable ["RP_Money", 2500];
    player setVariable ["RP_Money", _money + _earn, true];

    [8, "CIA Gizli Sevkiyat Anlasmasi"] remoteExec ["fnc_srvAdjustCivMorale", 2];

    hint format ["CIA SILAH & UYUSTURUCU TAKASI TAMAMLANDI!
Teslim Edilen Paket: %1 adet
CIA Odemesi (2x): +$%2
Sivil Morali: +%%8", _total, _earn];
    [] call fnc_opsRefreshDialog;
    [true] call fnc_saveAllProgress;
};

// CIA Ajanina 3D etkilesim aksiyonlari
fnc_cltAddCiaActions = {
    params ["_agent"];
    if (isNull _agent) exitWith {};
    _agent addAction [
        "<t color='#33CCFF' size='1.2'>[CIA Ajanindan Silah Kasasi Al &amp; Takas Yap (Num 5)]</t>",
        { [] call fnc_opsOpenDialog; },
        nil,
        120,
        true,
        true,
        "",
        "(_this distance _target) < 6"
    ];
};

// BLUFOR Western Sahara ABD Meskun Mahal Bolgesi Ele Gecirme Gorevi Baslat
fnc_opsStartBluforCapture = {
    private _disp = findDisplay 99100;
    if (isNull _disp) exitWith {};
    private _lb = _disp displayCtrl 99141;
    private _sel = lbCurSel _lb;
    if (_sel < 0) exitWith {};

    private _zId = _lb lbData _sel;
    private _zName = _lb lbText _sel;

    private _dir = switch (_zId) do {
        case "BLUFOR_1": { 0 };
        case "BLUFOR_2": { 90 };
        case "BLUFOR_3": { 180 };
        default         { 270 };
    };
    private _rawPos = (getPosATL player) getPos [550, _dir];

    [_rawPos, _zName, player, false] remoteExec ["fnc_srvStartBluforBaseCapture", 2];
    [] spawn {
        sleep 0.6;
        [] call fnc_opsRefreshDialog;
    };
};

// Bolgeye 6 Sahara milis destegi cagir
fnc_opsCallMilitiaAssault = {
    private _money = player getVariable ["RP_Money", 2500];
    if (_money < 1500) exitWith {
        hint "6 Sahara milis takviyesi icin $1500 gerekiyor!";
    };
    player setVariable ["RP_Money", _money - 1500, true];
    ["SQUAD_ELITE", player] remoteExec ["fnc_srvBuyMercenaryPackage", 2];
    [] call fnc_opsRefreshDialog;
};

// Panel haritasindan hedef secme sistemi (Ev Bombalama, Canli Bomba Yollama, BLUFOR Meskun Mahal Secimi)
fnc_opsSelectMapTarget = {
    params ["_mode"];
    [_mode] call fnc_openBombMapDialog;
};

fnc_opsOpenDialog = {
    createDialog "OPS_MainDialog";
    if (count OPS_HouseCache == 0) then {
        [] call fnc_opsScanCivilianHouses;
    } else {
        [] call fnc_opsRefreshDialog;
    };
};

fnc_opsInitControls = {
    player addAction [
        "<t color='#FF5555' size='1.18'>[MORAL, EV BOMBALAMA, CANLI BOMBA, CIA &amp; BLUFOR US (Num 5)]</t>",
        { [] call fnc_opsOpenDialog; },
        nil,
        107.4,
        false,
        true,
        "",
        "_this == _target"
    ];

    if (!isNil "OPS_F5Handler") then {
        (findDisplay 46) displayRemoveEventHandler ["KeyDown", OPS_F5Handler];
    };
    OPS_F5Handler = (findDisplay 46) displayAddEventHandler ["KeyDown", {
        params ["_ctrl", "_dik"];
        // Numpad 5 tusu (DIK_NUMPAD5 = 76)
        if (_dik == 76 && {alive player}) then {
            if (isNull (findDisplay 99100)) then {
                [] call fnc_opsOpenDialog;
            } else {
                closeDialog 0;
            };
            true
        } else {
            false
        };
    }];
};

call fnc_opsInitControls;
player addEventHandler ["Respawn", {
    [] spawn {
        uiSleep 1.8;
        call fnc_opsInitControls;
    };
}];
