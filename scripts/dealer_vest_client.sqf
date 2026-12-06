// ============================================================================
// Canli Bomba Yelegi (PBIED) & Sivil Bulusmali Uyusturucu Ticareti Istemcisi ([Num 7])
// ============================================================================

if (!hasInterface) exitWith {};

DLV_HasSuicideVest = false;
DLV_VestPower = "LIGHT";
DLV_CountdownActive = false;
DLV_ActiveMeetups = []; // [_id, _buyerObj, _pos, _wantedType, _wantedLabel, _wantedQty, _offerPrice, _mkrName, _wp]

fnc_dlvUpdateHud = {
    private _disp = findDisplay 99500;
    if (isNull _disp) exitWith {};

    private _money = player getVariable ["RP_Money", 2500];
    private _pw = player getVariable ["CRT_PackWeed", 0];
    private _ph = player getVariable ["CRT_PackHeroin", 0];
    private _pc = player getVariable ["CRT_PackCoke", 0];
    private _rc = player getVariable ["CRT_RawCanna", 0];

    private _vestStr = if (DLV_HasSuicideVest) then {
        format ["AKTIF (%1)", if (DLV_VestPower == "HEAVY") then { "AGIR C4" } else { "STANDART" }]
    } else {
        "PASIF"
    };

    (_disp displayCtrl 99501) ctrlSetText format [
        "  Nakit: $%1 | Yelek: %2 | Stok: %3 Esrar, %4 Eroin, %5 Kokain (+%6 Ham)",
        _money, _vestStr, _pw, _ph, _pc, _rc
    ];

    private _lb = _disp displayCtrl 99530;
    lbClear _lb;

    // Temizle olmus veya tamamlanmis bulusmalari
    DLV_ActiveMeetups = DLV_ActiveMeetups select {
        _x params ["_id", "_buyer", "_pos", "_wType", "_wLbl", "_wQty", "_price", "_mkr", "_wp"];
        if (isNull _buyer || {!alive _buyer} || {_buyer getVariable ["DLV_TradeDone", false]}) then {
            if (_mkr != "") then { deleteMarkerLocal _mkr; };
            if (count _wp == 2) then { deleteWaypoint _wp; };
            false
        } else {
            true
        };
    };

    {
        _x params ["_id", "_buyer", "_pos", "_wType", "_wLbl", "_wQty", "_price", "_mkr", "_wp"];
        private _dist = round (player distance2D _buyer);
        private _idx = _lb lbAdd format ["%1 | Istek: %2x %3 | Teklif: $%4 (%5m)", name _buyer, _wQty, _wLbl, _price, _dist];
        _lb lbSetData [_idx, _id];
    } forEach DLV_ActiveMeetups;

    if (lbSize _lb == 0) then {
        private _idx = _lb lbAdd "--- Aktif sivil bulusmasi yok. Asagidan yeni bulusma olusturun ---";
        _lb lbSetData [_idx, ""];
    } else {
        _lb lbSetCurSel 0;
    };
};

fnc_dlvOpenDialog = {
    createDialog "DLV_TradeAndVestDialog";
    [] call fnc_dlvUpdateHud;
};

// 1. CANLI BOMBA YELEGI KUSANMA
fnc_dlvEquipSuicideVest = {
    params ["_powerType", "_cost"];
    if (DLV_HasSuicideVest) exitWith {
        hint "Uzerinizde zaten aktif bir canli bomba yelegi var! [Num 7] panelinden veya aksiyon menusunden patlatabilirsiniz.";
    };

    private _money = player getVariable ["RP_Money", 2500];
    if (_money < _cost) exitWith {
        hint format ["Yetersiz bakiye! Canli bomba yelegi icin $%1 gerekiyor.", _cost];
    };

    player setVariable ["RP_Money", _money - _cost, true];
    DLV_HasSuicideVest = true;
    DLV_VestPower = _powerType;
    player setVariable ["DLV_ArmedVest", true, true];

    // Gorsel olarak patlayici yelek giydir
    removeVest player;
    private _vests = ["V_HarnessOGL_brn", "V_HarnessOGL_gry", "V_Chestrig_khk"];
    {
        if (isClass (configFile >> "CfgWeapons" >> _x)) exitWith {
            player addVest _x;
        };
    } forEach _vests;

    hint format [
        "CANLI BOMBA YELEGI KUSANILDI! (%1)\nHedefinize yaklasip tekerlek menusunden veya [Num 7] panelinden patlatabilirsiniz.",
        if (_powerType == "HEAVY") then { "AGIR C4 - 35m Yikici Etki" } else { "STANDART - 15m Etki" }
    ];
    [] call fnc_dlvUpdateHud;
};

// 2. YELEGI CIKAR
fnc_dlvRemoveVest = {
    if (!DLV_HasSuicideVest) exitWith { hint "Uzerinizde aktif bir bomba yelegi yok."; };
    DLV_HasSuicideVest = false;
    DLV_CountdownActive = false;
    player setVariable ["DLV_ArmedVest", false, true];
    hint "Canli bomba yelegi devre disi birakildi.";
    [] call fnc_dlvUpdateHud;
};

// 3. ANINDA DETONASYON
fnc_dlvDetonateNow = {
    if (!DLV_HasSuicideVest) exitWith {
        hint "Once [Num 7] menusunden bir canli bomba yelegi kusanmalisiniz!";
    };
    if (!alive player) exitWith {};

    closeDialog 0;
    private _pos = getPosATL player;
    private _power = DLV_VestPower;

    DLV_HasSuicideVest = false;
    DLV_CountdownActive = false;
    player setVariable ["DLV_ArmedVest", false, true];

    [_pos, _power, player] remoteExec ["fnc_srvDetonateSuicideVest", 2];
};

// 4. 5 SANIYE GERI SAYIMLI DETONASYON
fnc_dlvTriggerCountdown = {
    params [["_sec", 5]];
    if (!DLV_HasSuicideVest) exitWith {
        hint "Once [Num 7] menusunden bir canli bomba yelegi kusanmalisiniz!";
    };
    if (DLV_CountdownActive) exitWith {
        hint "Geri sayim zaten basladi!";
    };

    closeDialog 0;
    DLV_CountdownActive = true;
    [_sec] spawn {
        params ["_t"];
        for "_i" from _t to 1 step -1 do {
            if (!alive player || {!DLV_HasSuicideVest} || {!DLV_CountdownActive}) exitWith {};
            hintSilent format ["!!! CANLI BOMBA TETIKLENDI !!!\nPATLAMAYA: %1 SANIYE", _i];
            playSound "FD_CP_Clear_F";
            sleep 1;
        };
        if (alive player && {DLV_HasSuicideVest} && {DLV_CountdownActive}) then {
            [] call fnc_dlvDetonateNow;
        };
    };
};

// 5. HIZLI TOPTAN UYUSTURUCU TEDARIGI
fnc_dlvBuyWholesalePack = {
    private _money = player getVariable ["RP_Money", 2500];
    if (_money < 600) exitWith {
        hint "Toptan mal paketi icin $600 gerekiyor!";
    };

    player setVariable ["RP_Money", _money - 600, true];
    player setVariable ["CRT_PackWeed", (player getVariable ["CRT_PackWeed", 0]) + 3, true];
    player setVariable ["CRT_PackHeroin", (player getVariable ["CRT_PackHeroin", 0]) + 2, true];
    player setVariable ["CRT_PackCoke", (player getVariable ["CRT_PackCoke", 0]) + 1, true];

    hint "Toptancidan mal teslim alindi!\n+3 Paket Esrar, +2 Paket Eroin, +1 Paket Kokain eklendi.";
    [] call fnc_dlvUpdateHud;
    [true] call fnc_saveAllProgress;
};

// 6. SIVIL BULUSMA NOKTASI OLUSTURMA
fnc_dlvRequestCivilianMeetup = {
    if (count DLV_ActiveMeetups >= 4) exitWith {
        hint "Ayni anda en fazla 4 aktif sivil bulusmaniz olabilir! Once mevcut bulusmalara gidin.";
    };
    closeDialog 0;
    [player] remoteExec ["fnc_srvCreateCivilianMeetup", 2];
};

// Sunucudan gelen yeni sivil bulusma kaydini istemciye ekle
fnc_cltRegisterCivilianMeetup = {
    params ["_meetId", "_buyer", "_pos", "_wType", "_wLbl", "_wQty", "_offerPrice"];
    if (isNull _buyer) exitWith {};

    private _mkrName = format ["DLV_Meetup_%1", _meetId];
    private _mkr = createMarkerLocal [_mkrName, _pos];
    _mkr setMarkerShapeLocal "ICON";
    _mkr setMarkerTypeLocal "hd_pickup";
    _mkr setMarkerColorLocal "ColorGreen";
    _mkr setMarkerTextLocal format ["BULUSMA: %1 (%2x %3 - $%4)", name _buyer, _wQty, _wLbl, _offerPrice];

    private _wp = [];
    private _pGrp = group player;
    if (!isNull _pGrp) then {
        _wp = _pGrp addWaypoint [_pos, 0];
        _wp setWaypointType "MOVE";
        _wp setWaypointDescription format ["Ticaret Bulusmasi: %1", name _buyer];
        _wp setWaypointVisible true;
        _pGrp setCurrentWaypoint _wp;
    };

    DLV_ActiveMeetups pushBack [_meetId, _buyer, _pos, _wType, _wLbl, _wQty, _offerPrice, _mkrName, _wp];

    // Sivil alicinin uzerine bulusma & ticaret aksiyonu ekle
    _buyer addAction [
        format ["<t color='#44FF66' size='1.25'>[Siville Bulus &amp; Ticareti Yap (%1x %2 -> +$%3)]</t>", _wQty, _wLbl, _offerPrice],
        {
            params ["_target", "_caller", "_actionId", "_args"];
            _args params ["_meetId", "_wType", "_wLbl", "_wQty", "_offerPrice", "_mkrName", "_wp"];

            private _varName = switch (_wType) do {
                case "WEED":   { "CRT_PackWeed" };
                case "HEROIN": { "CRT_PackHeroin" };
                case "COKE":   { "CRT_PackCoke" };
                default        { "CRT_PackWeed" };
            };

            private _curStock = _caller getVariable [_varName, 0];
            if (_curStock < _wQty) exitWith {
                hint format [
                    "ALICI (%1): 'Anlastigimiz mal eksik! Bana %2 adet %3 lazim, sende %4 adet var.'\n([Num 7] veya [Num 3] menusunden mal hazirlayip tekrar gelin)",
                    name _target, _wQty, _wLbl, _curStock
                ];
            };

            _caller setVariable [_varName, _curStock - _wQty, true];
            private _money = _caller getVariable ["RP_Money", 2500];
            _caller setVariable ["RP_Money", _money + _offerPrice, true];
            _target setVariable ["DLV_TradeDone", true, true];
            _target removeAction _actionId;

            if (_mkrName != "") then { deleteMarkerLocal _mkrName; };
            if (count _wp == 2) then { deleteWaypoint _wp; };

            // Sivil Morali yukselt
            private _moraleGain = (5 + (_wQty * 2)) min 18;
            private _curMorale = missionNamespace getVariable ["OPS_CivMorale", 50];
            private _newMorale = ((_curMorale + _moraleGain) min 100) max 0;
            missionNamespace setVariable ["OPS_CivMorale", _newMorale, true];
            [_moraleGain, "Sivil Bulusmali Uyusturucu Ticareti"] remoteExec ["fnc_srvAdjustCivMorale", 2];

            [_target] remoteExec ["fnc_srvFinishCivilianMeetup", 2];

            hint format [
                "SIVIL BULUSMASI & TICARET TAMAMLANDI!\nAlici: %1\nTeslim Edilen: %2x %3\nKazanilan Nakit: +$%4 (Yeni Bakiye: $%5)\nSivil Morali: +%%%6 (Guncel: %%%7)",
                name _target, _wQty, _wLbl, _offerPrice, _money + _offerPrice, _moraleGain, _newMorale
            ];
            [true] call fnc_saveAllProgress;
        },
        [_meetId, _wType, _wLbl, _wQty, _offerPrice, _mkrName, _wp],
        125,
        true,
        true,
        "",
        "alive _target && !(_target getVariable ['DLV_TradeDone', false]) && (_this distance _target < 5)"
    ];

    hint format [
        "YENI SIVIL BULUSMASI AYARLANDI!\nAlici: %1\nIstegi: %2 adet %3  |  Teklifi: $%4\nMesafe: %5m (Grid %6)\nHarita ve pusulanizdaki yesil noktaya gidip ticaret yapin!",
        name _buyer, _wQty, _wLbl, _offerPrice, round (player distance2D _pos), mapGridPosition _pos
    ];
};

fnc_dlvCancelSelectedMeetup = {
    private _disp = findDisplay 99500;
    if (isNull _disp) exitWith {};
    private _lb = _disp displayCtrl 99530;
    private _sel = lbCurSel _lb;
    if (_sel >= 0) then {
        private _id = _lb lbData _sel;
        if (_id != "") then {
            {
                _x params ["_mId", "_buyer", "_pos", "_wType", "_wLbl", "_wQty", "_price", "_mkr", "_wp"];
                if (_mId == _id) then {
                    if (_mkr != "") then { deleteMarkerLocal _mkr; };
                    if (count _wp == 2) then { deleteWaypoint _wp; };
                    if (!isNull _buyer) then { deleteVehicle _buyer; };
                };
            } forEach DLV_ActiveMeetups;
            DLV_ActiveMeetups = DLV_ActiveMeetups select { (_x select 0) != _id };
        };
    };
    [] call fnc_dlvUpdateHud;
};

fnc_dlvInitControls = {
    player addAction [
        "<t color='#FF3344' size='1.15'>[CANLI BOMBA YELEGI &amp; SIVIL TICARET BULUSMA PANELI (Num 7)]</t>",
        { [] call fnc_dlvOpenDialog; },
        nil,
        107.1,
        false,
        true,
        "",
        "_this == _target"
    ];

    // Yelek aktifken direkt scroll menusunden hizli patlatma secenegi
    player addAction [
        "<t color='#FF1111' size='1.35'>[!!! CANLI BOMBA YELEGINI PATLAT !!!]</t>",
        { [] call fnc_dlvDetonateNow; },
        nil,
        130,
        true,
        true,
        "",
        "alive _this && (_this getVariable ['DLV_ArmedVest', false])"
    ];

    if (!isNil "DLV_F7Handler") then {
        (findDisplay 46) displayRemoveEventHandler ["KeyDown", DLV_F7Handler];
    };
    DLV_F7Handler = (findDisplay 46) displayAddEventHandler ["KeyDown", {
        params ["_ctrl", "_dik"];
        // Numpad 7 tusu (DIK_NUMPAD7 = 71)
        if (_dik == 71 && {alive player}) then {
            if (isNull (findDisplay 99500)) then {
                [] call fnc_dlvOpenDialog;
            } else {
                closeDialog 0;
            };
            true
        } else {
            false
        };
    }];
};

call fnc_dlvInitControls;
player addEventHandler ["Respawn", {
    DLV_HasSuicideVest = false;
    DLV_CountdownActive = false;
    player setVariable ["DLV_ArmedVest", false, true];
    [] spawn {
        uiSleep 2.8;
        call fnc_dlvInitControls;
    };
}];
