// ============================================================================
// Kenevir & Uyusturucu Yetistirme, Sivillere Satis & Sahara Milis Menusu ([Num 3])
// ============================================================================

if (!hasInterface) exitWith {};

if (isNil {player getVariable "RP_Money"}) then { player setVariable ["RP_Money", 2500, true]; };
if (isNil {player getVariable "CRT_RawCanna"}) then { player setVariable ["CRT_RawCanna", 0, true]; };
if (isNil {player getVariable "CRT_RawOpium"}) then { player setVariable ["CRT_RawOpium", 0, true]; };
if (isNil {player getVariable "CRT_RawCoca"}) then { player setVariable ["CRT_RawCoca", 0, true]; };
if (isNil {player getVariable "CRT_PackWeed"}) then { player setVariable ["CRT_PackWeed", 0, true]; };
if (isNil {player getVariable "CRT_PackHeroin"}) then { player setVariable ["CRT_PackHeroin", 0, true]; };
if (isNil {player getVariable "CRT_PackCoke"}) then { player setVariable ["CRT_PackCoke", 0, true]; };

// Western Sahara DLC (Tura / SFIA) Taliban Gorunumlu Milis Katalogu
CRT_MercCatalog = [
    ["GUARD_HEAVY", "Agir Makineli Sahara Milis Savascisi (350 HP)", 1200],
    ["SQUAD_ELITE", "4 Kisilik Tura/Taliban Milis Timi (4x 300 HP + RPG)", 3500],
    ["TECH_ARMORED", "Sahara Zirhli Silahli Pikap (Technical) + 2x 300 HP", 4800],
    ["APC_STRIKE", "SFIA Zirhli Muharebe Araci (BTR) + 3x 400 HP Milis", 8500],
    ["HELI_GUNSHIP", "Silahli Taarruz Helikopteri + 2x 400 HP Milis Pilot", 11000]
];

fnc_crtUpdateHud = {
    private _disp = findDisplay 98800;
    if (isNull _disp) exitWith {};

    private _money = player getVariable ["RP_Money", 2500];
    private _rc = player getVariable ["CRT_RawCanna", 0];
    private _ro = player getVariable ["CRT_RawOpium", 0];
    private _rk = player getVariable ["CRT_RawCoca", 0];
    private _pw = player getVariable ["CRT_PackWeed", 0];
    private _ph = player getVariable ["CRT_PackHeroin", 0];
    private _pc = player getVariable ["CRT_PackCoke", 0];

    (_disp displayCtrl 98801) ctrlSetText format [
        "  Bakiye: $%1 | Ham: %2 Kenevir, %3 Afyon, %4 Koka | Islenmis: %5 Esrar, %6 Eroin, %7 Kokain",
        _money, _rc, _ro, _rk, _pw, _ph, _pc
    ];
};

fnc_crtOpenDialog = {
    createDialog "CRT_CartelDialog";
    private _disp = findDisplay 98800;
    if (isNull _disp) exitWith {};

    [] call fnc_crtUpdateHud;

    private _lb = _disp displayCtrl 98830;
    lbClear _lb;
    {
        _x params ["_id", "_label", "_price"];
        private _idx = _lb lbAdd format ["$%1  -  %2", _price, _label];
        _lb lbSetData [_idx, _id];
        _lb lbSetValue [_idx, _price];
    } forEach CRT_MercCatalog;
    if (lbSize _lb > 0) then { _lb lbSetCurSel 0; };
};

fnc_crtBuyAndPlant = {
    params ["_cropType", "_cost"];
    private _money = player getVariable ["RP_Money", 2500];
    if (_money < _cost) exitWith {
        hint format ["Yetersiz bakiye! Gereken: $%1", _cost];
    };

    player setVariable ["RP_Money", _money - _cost, true];
    private _plantPos = player getPos [3, getDir player];
    [_cropType, _plantPos, player, 0] remoteExec ["fnc_srvPlantCrop", 2];
    [] call fnc_crtUpdateHud;
    [true] call fnc_saveAllProgress;
};

fnc_crtUseFertilizer = {
    private _money = player getVariable ["RP_Money", 2500];
    if (_money < 150) exitWith { hint "Gubre icin $150 gerekiyor!"; };

    private _nearBarrels = nearestObjects [player, ["Land_WaterBarrel_F"], 12];
    private _targetPlot = objNull;
    {
        if ((_x getVariable ["CRT_PlotId", ""]) != "") exitWith { _targetPlot = _x; };
    } forEach _nearBarrels;

    if (isNull _targetPlot) exitWith {
        hint "12 metre yakininda aktif bir kenevir/mahsul tarlasi bulunamadi!";
    };

    player setVariable ["RP_Money", _money - 150, true];
    [_targetPlot, player] remoteExec ["fnc_srvFertilizePlot", 2];
    [] call fnc_crtUpdateHud;
};

fnc_cltAddHarvestAction = {
    params ["_centerObj"];
    if (isNull _centerObj) exitWith {};

    _centerObj addAction [
        "<t color='#66FF66' size='1.15'>[Mahsulu Hasat Et / Durumu Gor]</t>",
        {
            params ["_target", "_caller", "_actionId"];
            private _growth = _target getVariable ["CRT_Growth", 0];
            private _cName = _target getVariable ["CRT_CropName", "Kenevir Tarlasi"];
            private _cType = _target getVariable ["CRT_CropType", "CANNA"];

            if (_growth < 100) exitWith {
                hint format ["%1 henuz olgunlasmadi!
Buyume Orani: %%%2", _cName, _growth];
            };

            private _yield = 4 + floor (random 4);
            switch (_cType) do {
                case "CANNA": {
                    private _cur = _caller getVariable ["CRT_RawCanna", 0];
                    _caller setVariable ["CRT_RawCanna", _cur + _yield, true];
                    hint format ["HASAT TAMAMLANDI!
+%1 adet Ham Kenevir toplandi.", _yield];
                };
                case "OPIUM": {
                    private _cur = _caller getVariable ["CRT_RawOpium", 0];
                    _caller setVariable ["CRT_RawOpium", _cur + _yield, true];
                    hint format ["HASAT TAMAMLANDI!
+%1 adet Ham Afyon toplandi.", _yield];
                };
                case "COCA": {
                    private _cur = _caller getVariable ["CRT_RawCoca", 0];
                    _caller setVariable ["CRT_RawCoca", _cur + _yield, true];
                    hint format ["HASAT TAMAMLANDI!
+%1 adet Ham Koka Yapragi toplandi.", _yield];
                };
            };

            [_target] remoteExec ["fnc_srvHarvestComplete", 2];
            [true] call fnc_saveAllProgress;
        },
        nil,
        115,
        true,
        true,
        "",
        "(_this distance _target) < 5"
    ];
};

fnc_crtProcessDrug = {
    params ["_drugType"];
    switch (_drugType) do {
        case "WEED": {
            private _raw = player getVariable ["CRT_RawCanna", 0];
            if (_raw <= 0) exitWith { hint "Islenecek Ham Kenevir yok!"; };
            private _pack = player getVariable ["CRT_PackWeed", 0];
            player setVariable ["CRT_RawCanna", 0, true];
            player setVariable ["CRT_PackWeed", _pack + _raw, true];
            hint format ["%1 adet Ham Kenevir islendi -> %1 Paket Esrar hazir!", _raw];
        };
        case "HEROIN": {
            private _raw = player getVariable ["CRT_RawOpium", 0];
            if (_raw <= 0) exitWith { hint "Islenecek Ham Afyon yok!"; };
            private _pack = player getVariable ["CRT_PackHeroin", 0];
            player setVariable ["CRT_RawOpium", 0, true];
            player setVariable ["CRT_PackHeroin", _pack + _raw, true];
            hint format ["%1 adet Ham Afyon islendi -> %1 Paket Saf Eroin hazir!", _raw];
        };
        case "COKE": {
            private _raw = player getVariable ["CRT_RawCoca", 0];
            if (_raw <= 0) exitWith { hint "Islenecek Koka Yapragi yok!"; };
            private _pack = player getVariable ["CRT_PackCoke", 0];
            player setVariable ["CRT_RawCoca", 0, true];
            player setVariable ["CRT_PackCoke", _pack + _raw, true];
            hint format ["%1 adet Koka Yapragi islendi -> %1 Paket Kokain hazir!", _raw];
        };
    };
    [] call fnc_crtUpdateHud;
    [true] call fnc_saveAllProgress;
};

fnc_crtSellToCivilianUnit = {
    params ["_civ"];
    if (isNull _civ || {!alive _civ}) exitWith { hint "Gecerli bir sivil musteri bulunamadi!"; };
    if (_civ getVariable ["CRT_AlreadyBought", false]) exitWith {
        hint "Bu sivil az once alisveris yapti, baska bir sivile gidin!";
    };

    private _rc = player getVariable ["CRT_RawCanna", 0];
    private _ro = player getVariable ["CRT_RawOpium", 0];
    private _rk = player getVariable ["CRT_RawCoca", 0];
    private _pw = player getVariable ["CRT_PackWeed", 0];
    private _ph = player getVariable ["CRT_PackHeroin", 0];
    private _pc = player getVariable ["CRT_PackCoke", 0];

    private _totalItems = _rc + _ro + _rk + _pw + _ph + _pc;
    if (_totalItems <= 0) exitWith {
        hint "Uzerinizde satilacak kenevir veya uyusturucu yok!";
    };

    private _earn = (_rc * 180) + (_ro * 300) + (_rk * 450) + (_pw * 450) + (_ph * 800) + (_pc * 1200);

    player setVariable ["CRT_RawCanna", 0, true];
    player setVariable ["CRT_RawOpium", 0, true];
    player setVariable ["CRT_RawCoca", 0, true];
    player setVariable ["CRT_PackWeed", 0, true];
    player setVariable ["CRT_PackHeroin", 0, true];
    player setVariable ["CRT_PackCoke", 0, true];

    private _money = player getVariable ["RP_Money", 2500];
    player setVariable ["RP_Money", _money + _earn, true];
    _civ setVariable ["CRT_AlreadyBought", true, true];

    // Sivil Morali Yukselt (+4% taban + paket basina +1%, tek satista max +15%)
    private _moraleGain = (4 + _totalItems) min 15;
    private _curMorale = missionNamespace getVariable ["OPS_CivMorale", 50];
    private _newMorale = ((_curMorale + _moraleGain) min 100) max 0;
    missionNamespace setVariable ["OPS_CivMorale", _newMorale, true];
    [_moraleGain, "Sivillere Uyusturucu Satisi"] remoteExec ["fnc_srvAdjustCivMorale", 2];

    hint format ["SIVILE SATIS BASARILI!
Satilan Paket: %1 adet
Kazanilan Nakit: +$%2 (Toplam: $%3)
Sivil Morali Yukseldi: +%%%4 (Guncel Moral: %%%5)", _totalItems, _earn, _money + _earn, _moraleGain, _newMorale];
    [] call fnc_crtUpdateHud;
    [true] call fnc_saveAllProgress;
};

fnc_crtSellToNearbyCivilian = {
    private _civs = (nearestObjects [player, ["Civilian"], 15]) select { alive _x && !isPlayer _x && !(_x getVariable ["CRT_AlreadyBought", false]) };
    if (count _civs == 0) exitWith {
        hint "15 metre yakininda alici sivil yok! Kasabadaki sivillere yaklasin veya '+ BOLGEYE SIVIL MUSTERI CAGIR' butonuna basin.";
    };
    [_civs select 0] call fnc_crtSellToCivilianUnit;
};

fnc_crtSpawnCivilianClients = {
    private _civGrp = createGroup [civilian, true];
    private _civPool = ["C_Takistani_01_A_lxWS", "C_Takistani_02_A_lxWS", "C_Takistani_03_A_lxWS", "C_man_1", "C_man_polo_1_F"];
    for "_i" from 1 to 4 do {
        private _pos = player getPos [8 + random 15, random 360];
        private _cls = "C_man_1";
        { if (isClass (configFile >> "CfgVehicles" >> _x)) exitWith { _cls = _x; }; } forEach _civPool;
        private _c = _civGrp createUnit [_cls, _pos, [], 2, "FORM"];
    };
    hint "Bolgeye 4 adet yerel sivil musteri geldi!";
};

fnc_crtPurchaseSelectedMerc = {
    private _disp = findDisplay 98800;
    if (isNull _disp) exitWith {};

    private _lb = _disp displayCtrl 98830;
    private _sel = lbCurSel _lb;
    if (_sel < 0) exitWith { hint "Listeden bir Sahara milis paketi secin!"; };

    private _pkgId = _lb lbData _sel;
    private _price = _lb lbValue _sel;
    private _money = player getVariable ["RP_Money", 2500];

    if (_money < _price) exitWith {
        hint format ["Yetersiz bakiye! Gereken: $%1 | Mevcut: $%2", _price, _money];
    };

    player setVariable ["RP_Money", _money - _price, true];
    [_pkgId, player] remoteExec ["fnc_srvBuyMercenaryPackage", 2];
    [] call fnc_crtUpdateHud;
    [] spawn { sleep 1.0; [true] call fnc_saveAllProgress; };
};

fnc_crtInitControls = {
    player addAction [
        "<t color='#55FF55' size='1.15'>[KENEVIR &amp; UYUSTURUCU / SAHARA MILIS MENUSU (Num 3)]</t>",
        { [] call fnc_crtOpenDialog; },
        nil,
        107.8,
        false,
        true,
        "",
        "_this == _target"
    ];

    player addAction [
        "<t color='#FFAA00' size='1.15'>[Sivile Uyusturucu / Kenevir Sat]</t>",
        {
            private _civs = (nearestObjects [player, ["Civilian"], 5]) select { alive _x && !isPlayer _x };
            if (count _civs > 0) then {
                [_civs select 0] call fnc_crtSellToCivilianUnit;
            };
        },
        nil,
        112,
        true,
        true,
        "",
        "count ((nearestObjects [_this, ['Civilian'], 5]) select { alive _x && !isPlayer _x && !(_x getVariable ['CRT_AlreadyBought', false]) }) > 0 && ((_this getVariable ['CRT_RawCanna',0]) + (_this getVariable ['CRT_RawOpium',0]) + (_this getVariable ['CRT_RawCoca',0]) + (_this getVariable ['CRT_PackWeed',0]) + (_this getVariable ['CRT_PackHeroin',0]) + (_this getVariable ['CRT_PackCoke',0])) > 0"
    ];

    if (!isNil "CRT_F3Handler") then {
        (findDisplay 46) displayRemoveEventHandler ["KeyDown", CRT_F3Handler];
    };
    CRT_F3Handler = (findDisplay 46) displayAddEventHandler ["KeyDown", {
        params ["_ctrl", "_dik"];
        // Numpad 3 tusu (DIK_NUMPAD3 = 81)
        if (_dik == 81 && {alive player}) then {
            if (isNull (findDisplay 98800)) then {
                [] call fnc_crtOpenDialog;
            } else {
                closeDialog 0;
            };
            true
        } else {
            false
        };
    }];
};

call fnc_crtInitControls;
player addEventHandler ["Respawn", {
    [] spawn {
        uiSleep 2.4;
        call fnc_crtInitControls;
    };
}];
