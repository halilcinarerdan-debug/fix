// ============================================================================
// Taktiksel Animasyon & Weapon CQB Stance Paneli Istemcisi ([Num 9])
// - Vanilla Arma 3 CfgMovesMaleSdr / Gesture tabanli CQB Low Ready, High Ready,
//   Weapon CQB Stand, Tactical Pace, Duvar Siperi, Isaret & Durus Pozlari
// - Tek tusla ([Num 9] veya W/S/A/D/Ates) ani tepki ve kilitsiz cikis korumasi
// ============================================================================

if (!hasInterface) exitWith {};

TANIM_ActivePose = "Standart Durus (Normal)";
TANIM_LoopActive = false;

// [Kategori, Poz Adi, Mod ("MOVE" | "PLAYMOVE" | "ACTION" | "SLING"), AnimClass, Aciklama]
TANIM_Catalog = [
    ["CQB SILAH", "1. CQB Low Ready (Namlu Asagi Taktik Tutus)", "ACTION", "WeaponLightOff", "Dar koridor ve bina ici girislerde namluyu asagi egik tutar (Hareket serbest)"],
    ["CQB SILAH", "2. CQB High Ready / Namluyu Yukari Tutus", "MOVE", "AmovPercMstpSrasWrflDnon_AmovPercMstpSlowWrflDnon", "Silahi gogus hizasinda CQB hazir durusta tutar"],
    ["CQB SILAH", "3. Weapon CQB Stand (Sabit CQB Hazir Durus)", "MOVE", "AmovPercMstpSrasWrflDnon", "Tufek omuzda, CQB nisan almaya aninda hazir dik durus"],
    ["CQB SILAH", "4. Weapon CQB Crouch (Comelerek CQB Durusu)", "MOVE", "AmovPknlMstpSrasWrflDnon", "Alcak siper arkasi CQB nisan durusu"],
    ["CQB SILAH", "5. Weapon CQB Prone (Yatarak Taktik Nisan)", "MOVE", "AmovPpneMstpSrasWrflDnon", "Surunme ve uzak mesafe atis sabitleme durusu"],
    ["CQB SILAH", "6. Tactical Front Sling (Silahi On Zirha As)", "SLING", "FRONT_SLING", "Tufegi sirt yerine on hucum yelegine asar (Eller serbest CQB)"],
    ["CQB SILAH", "7. Silah Indirilmis Devriye Durusu (Safe Carry)", "PLAYMOVE", "AmovPercMstpSlowWrflDnon", "Silahi guvenli devriye pozisyonuna indirir"],
    ["CQB SILAH", "8. CQB Silah Kontrol / Sarjor Yoklama", "ACTION", "GestureReloadMX", "CQB oncesi silah ve mekanizma kontrol hareketi"],
    ["TAKIM ISARET", "9. Takim El Isareti: DUR / BEKLE (Halt)", "ACTION", "GestureFreeze", "Arkandaki time sessizce durma el isareti verir"],
    ["TAKIM ISARET", "10. Takim El Isareti: ILERLE / DEVAM ET", "ACTION", "GestureGo", "Time sessizce ileri hareket el isareti verir"],
    ["TAKIM ISARET", "11. Takim El Isareti: YAKLAS / TOPLAN", "ACTION", "GestureFollow", "Ekibi yanina cagirma taktiksel el isareti"],
    ["TAKIM ISARET", "12. Takim El Isareti: SIPER AL / EGIL", "ACTION", "GestureCover", "Tehlike aninda siper alma el isareti"],
    ["TAKIM ISARET", "13. Takim El Isareti: HEDEFE YONEL / SALDIR", "ACTION", "GestureAdvance", "Bina baskini oncesi taarruz isareti"],
    ["ROLEPLAY & DURUS", "14. Diz Cokup Cevre Gozleme (Tactical Kneel)", "MOVE", "AmovPknlMstpSlowWrflDnon", "Molada veya pusu noktasinda diz cokerek gozlem"],
    ["ROLEPLAY & DURUS", "15. Yere Oturma / Dinlenme Pozu", "MOVE", "AmovPsitMstpSnonWnonDnon_ground", "Kamp veya karakolda oturma animasyonu"],
    ["ROLEPLAY & DURUS", "16. Askeri Selam Durusu (Salute)", "ACTION", "Salute", "Komutana veya birlige resmi askeri selam"],
    ["ROLEPLAY & DURUS", "17. Elleri Kaldir / Teslim Ol (Surrender)", "ACTION", "Surrender", "Eller havada teslim olma veya rehine pozu"]
];

fnc_tanimUpdateHud = {
    private _disp = findDisplay 99810;
    if (isNull _disp) exitWith {};
    (_disp displayCtrl 99801) ctrlSetText format [
        "  Aktif Durus / Animasyon: %1  |  Hizli Iptal: Hareket Et (W/A/S/D) veya 'DURUSU SIFIRLA'",
        TANIM_ActivePose
    ];
};

fnc_tanimOpenDialog = {
    createDialog "TANIM_StanceDialog";
    private _disp = findDisplay 99810;
    if (isNull _disp) exitWith {};

    private _lb = _disp displayCtrl 99810;
    lbClear _lb;
    {
        _x params ["_cat", "_name", "_mode", "_anim", "_desc"];
        private _idx = _lb lbAdd format ["[%1]  %2", _cat, _name];
        _lb lbSetData [_idx, str _forEachIndex];
    } forEach TANIM_Catalog;

    if (lbSize _lb > 0) then {
        _lb lbSetCurSel 0;
        (_disp displayCtrl 99815) ctrlSetText ((TANIM_Catalog select 0) select 4);
    };
    [] call fnc_tanimUpdateHud;
};

fnc_tanimOnSelect = {
    params ["_ctrl", "_sel"];
    if (_sel < 0 || {_sel >= count TANIM_Catalog}) exitWith {};
    private _disp = findDisplay 99810;
    if (isNull _disp) exitWith {};
    private _desc = (TANIM_Catalog select _sel) select 4;
    (_disp displayCtrl 99815) ctrlSetText _desc;
};

fnc_tanimApplyIndex = {
    params ["_idx", ["_closeAfter", false]];
    if (_idx < 0 || {_idx >= count TANIM_Catalog}) exitWith {};
    if (vehicle player != player) exitWith {
        hint "Arac icindeyken piyade CQB animasyonu uygulanamaz!";
    };

    private _entry = TANIM_Catalog select _idx;
    _entry params ["_cat", "_name", "_mode", "_anim", "_desc"];

    TANIM_LoopActive = false;

    switch (_mode) do {
        case "SLING": {
            if (!isNil "fnc_frontSlingToggle") then {
                [player] call fnc_frontSlingToggle;
            };
        };
        case "ACTION": {
            if (_anim == "WeaponLightOff") then {
                // CQB Low Ready: Silahi indirilmis hazir konuma al
                player action ["WeaponOnBack", player];
                [] spawn {
                    sleep 0.15;
                    player action ["WeaponInHand", player];
                    player playMoveNow "AmovPercMstpSlowWrflDnon";
                };
            } else {
                player playActionNow _anim;
            };
        };
        case "PLAYMOVE": {
            player playMoveNow _anim;
        };
        case "MOVE": {
            player switchMove _anim;
        };
    };

    TANIM_ActivePose = _name;
    [] call fnc_tanimUpdateHud;
    hint format ["Taktiksel Durus Uygulandi:\n%1", _name];

    if (_closeAfter) then {
        closeDialog 0;
    };
};

fnc_tanimApplySelected = {
    params [["_closeAfter", false]];
    private _disp = findDisplay 99810;
    if (isNull _disp) exitWith {};
    private _lb = _disp displayCtrl 99810;
    private _sel = lbCurSel _lb;
    if (_sel < 0) then { _sel = 0; };
    [_sel, _closeAfter] call fnc_tanimApplyIndex;
};

fnc_tanimResetStance = {
    TANIM_LoopActive = false;
    if (player getVariable ["FS_Active", false]) then {
        [player, true] call fnc_frontSlingDetach;
    };
    player switchMove "";
    player playMoveNow "AmovPercMstpSrasWrflDnon";
    TANIM_ActivePose = "Standart Durus (Sifirlandi)";
    [] call fnc_tanimUpdateHud;
    hint "Taktiksel animasyon sifirlandi, normal muharebe durusuna donuldu.";
};

// Sadece yakin takim arkadaslarina da ayni CQB durusunu uygulat (Opsiyonel)
fnc_tanimApplyToSquadCQB = {
    {
        if (!isPlayer _x && {alive _x} && {vehicle _x == _x} && {(_x distance player) < 35}) then {
            _x setBehaviour "AWARE";
            _x playMoveNow "AmovPercMstpSlowWrflDnon";
        };
    } forEach (units group player);
    hint "Yakindaki takim arkadaslari CQB Low-Ready devriye durusuna gecti!";
};

fnc_tanimInitControls = {
    player addAction [
        "<t color='#FFCC33' size='1.1'>[Taktiksel Animasyon &amp; Weapon CQB Paneli (Num 9)]</t>",
        { [] call fnc_tanimOpenDialog; },
        nil,
        95.5,
        false,
        true,
        "",
        "_this == _target"
    ];

    if (!isNil "TANIM_F10Handler") then {
        (findDisplay 46) displayRemoveEventHandler ["KeyDown", TANIM_F10Handler];
    };
    TANIM_F10Handler = (findDisplay 46) displayAddEventHandler ["KeyDown", {
        params ["_ctrl", "_dik"];
        // DIK_NUMPAD9 = 73
        if (_dik == 73 && {alive player}) then {
            if (isNull (findDisplay 99810)) then {
                [] call fnc_tanimOpenDialog;
            } else {
                closeDialog 0;
            };
            true
        } else {
            false
        };
    }];
};

call fnc_tanimInitControls;
player addEventHandler ["Respawn", {
    [] spawn {
        uiSleep 1.6;
        call fnc_tanimInitControls;
    };
}];
