// ============================================================================
// Gelismis Gerilla / Orgut Komuta & Sivil Yaptirim Menusu ([Num 4] TUSU)
// ============================================================================

if (!hasInterface) exitWith {};

INS_NearbyCivCache = [];

fnc_insRefreshCivList = {
    private _disp = findDisplay 98900;
    if (isNull _disp) exitWith {};

    private _money = player getVariable ["RP_Money", 2500];
    INS_NearbyCivCache = (nearestObjects [player, ["Civilian"], 50]) select { alive _x && !isPlayer _x };

    (_disp displayCtrl 98901) ctrlSetText format [
        "  Orgut Kasasi: $%1  |  50m Yakinindaki Sivil Sayisi: %2",
        _money, count INS_NearbyCivCache
    ];

    private _lb = _disp displayCtrl 98910;
    lbClear _lb;
    {
        private _dist = round (player distance _x);
        private _status = if (captive _x) then { "[GOZALTINDA]" } else { "[SERBEST]" };
        private _idx = _lb lbAdd format ["%1  (%2m)  %3", name _x, _dist, _status];
        _lb lbSetValue [_idx, _forEachIndex];
    } forEach INS_NearbyCivCache;
    if (lbSize _lb > 0) then { _lb lbSetCurSel 0; };
};

fnc_insOpenDialog = {
    createDialog "INS_CommandDialog";
    [] call fnc_insRefreshCivList;
};

// Secili sivile yaptirim / ceza uygula
fnc_insApplyCivilianSanction = {
    params ["_sanctionType"];
    private _disp = findDisplay 98900;
    if (isNull _disp) exitWith {};

    private _lb = _disp displayCtrl 98910;
    private _sel = lbCurSel _lb;
    if (_sel < 0 || {count INS_NearbyCivCache == 0}) exitWith {
        hint "Once listeden yakindaki bir sivili secin! (Yoksa sagdan 'MEYDANA SIVIL KALABALIK TOPLA' butonuna basin)";
    };

    private _idx = _lb lbValue _sel;
    private _civ = INS_NearbyCivCache param [_idx, objNull];
    if (isNull _civ || {!alive _civ}) exitWith { hint "Secili sivil artik mevcut degil!"; };

    // NOT: exitWith bir if-then blogu icinde sadece o blogdan cikar; bu yuzden once ayri bir kontrol yapilir
    // (eski surumde "zaten vergi alindi" uyarisindan sonra bile remoteExec calisip ikinci vergi tahsil ediyordu)
    if (_sanctionType == "TAX" && {_civ getVariable ["INS_Taxed", false]}) exitWith {
        hint "Bu sivilden zaten bolge vergisi tahsil edildi!";
    };

    if (_sanctionType == "TAX") then {
        _civ setVariable ["INS_Taxed", true, true];
        private _money = player getVariable ["RP_Money", 2500];
        player setVariable ["RP_Money", _money + 350, true];
    };

    [_sanctionType, _civ, player] remoteExec ["fnc_srvApplyCivilianSanction", 2];
    [] spawn {
        sleep 0.3;
        [] call fnc_insRefreshCivList;
        [true] call fnc_saveAllProgress;
    };
};

// Gerilla taktiksel operasyonlarini tetikle
fnc_insTriggerTacticalOp = {
    params ["_opType"];
    private _pos = getPosATL player;
    private _dir = getDir player;
    [_opType, _pos, _dir, player] remoteExec ["fnc_srvExecuteInsurgentOp", 2];
    [] spawn {
        sleep 0.5;
        [] call fnc_insRefreshCivList;
    };
};

// VBIED (Bomba yuklu arac) patlatma aksiyonu
fnc_cltAddVbiedAction = {
    params ["_veh"];
    if (isNull _veh) exitWith {};
    _veh addAction [
        "<t color='#FF2222' size='1.25'>[BOMBA YUKLU ARACI PATLAT (VBIED)]</t>",
        {
            params ["_target", "_caller"];
            private _p = getPosATL _target;
            "Bo_GBU12_LGB" createVehicle _p;
            _target setDamage 1;
        },
        nil,
        120,
        true,
        true,
        "",
        "(_this distance _target) < 8"
    ];
};

fnc_insInitControls = {
    player addAction [
        "<t color='#FF7733' size='1.15'>[GELISMIS ORGUT &amp; SIVIL YAPTIRIM MENUSU (Num 4)]</t>",
        { [] call fnc_insOpenDialog; },
        nil,
        107.6,
        false,
        true,
        "",
        "_this == _target"
    ];

    if (!isNil "INS_F4Handler") then {
        (findDisplay 46) displayRemoveEventHandler ["KeyDown", INS_F4Handler];
    };
    INS_F4Handler = (findDisplay 46) displayAddEventHandler ["KeyDown", {
        params ["_ctrl", "_dik"];
        // Numpad 4 tusu (DIK_NUMPAD4 = 75)
        if (_dik == 75 && {alive player}) then {
            if (isNull (findDisplay 98900)) then {
                [] call fnc_insOpenDialog;
            } else {
                closeDialog 0;
            };
            true
        } else {
            false
        };
    }];
};

call fnc_insInitControls;
player addEventHandler ["Respawn", {
    [] spawn {
        uiSleep 2.6;
        call fnc_insInitControls;
    };
}];
