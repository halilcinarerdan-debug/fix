// ============================================================================
// Roleplay Menusu ([Num 2]) Istemci Altyapisi
// ============================================================================

if (!hasInterface) exitWith {};

// Varsayilan RP degiskenleri
if (isNil {player getVariable "RP_Role"}) then {
    player setVariable ["RP_Role", "Ozel Harekat Timi", true];
};
if (isNil {player getVariable "RP_Money"}) then {
    player setVariable ["RP_Money", 2500, true];
};
player setVariable ["RP_Cuffed", false, true];
player setVariable ["RP_Surrendered", false, true];

// RP Meslek / Rol Katalogu: [RolAdi, Uniforma, Yelek, Baslik, Maas]
RP_RolesCatalog = [
    ["Ozel Harekat Timi (CTRG/SOF)", "U_B_CTRG_Soldier_Arid_F", "V_PlateCarrier2_blk", "H_HelmetB_light_black", 500],
    ["Askeri Polis / Jandarma", "U_B_CombatUniform_mcam", "V_TacVest_blk_POLICE", "H_Beret_blk", 450],
    ["Sihhiye / Askeri Doktor", "U_B_CombatUniform_mcam_vest", "V_PlateCarrier1_rgr", "H_HelmetB_desert", 450],
    ["Istihbarat Ajani (Gizli)", "U_C_Poloshirt_burgundy", "V_Rangemaster_belt", "H_Cap_blk", 550],
    ["Savas Muhabiri / Basın", "U_C_Journalist", "V_Press_F", "H_Cap_press", 350],
    ["Yerel Rehber / Tercuman", "U_lxWS_Djella_03_Green", "V_BandollierB_khk", "H_ShemagOpen_khk", 300]
];

// Roleplay Menusunu Ac [F2]
fnc_rpOpenDialog = {
    createDialog "RP_Dialog";
    private _disp = findDisplay 98600;
    if (isNull _disp) exitWith {};

    private _role = player getVariable ["RP_Role", "Ozel Harekat Timi"];
    private _money = player getVariable ["RP_Money", 2500];
    (_disp displayCtrl 98601) ctrlSetText format ["  Karakter: %1  |  Aktif Rol: %2  |  RP Bakiye: $%3", name player, _role, _money];

    private _lbRoles = _disp displayCtrl 98610;
    lbClear _lbRoles;
    {
        _x params ["_rName", "_uni", "_vest", "_head", "_salary"];
        private _idx = _lbRoles lbAdd format ["%1  (Maas: $%2)", _rName, _salary];
        _lbRoles lbSetData [_idx, str _forEachIndex];
    } forEach RP_RolesCatalog;
    if (lbSize _lbRoles > 0) then { _lbRoles lbSetCurSel 0; };

    private _lbPlayers = _disp displayCtrl 98620;
    lbClear _lbPlayers;
    {
        private _pRole = _x getVariable ["RP_Role", "Asker"];
        private _dist = round (player distance _x);
        private _idx = _lbPlayers lbAdd format ["%1  [%2]  (%3m)", name _x, _pRole, _dist];
        _lbPlayers lbSetData [_idx, getPlayerUID _x];
    } forEach allPlayers;
    if (lbSize _lbPlayers > 0) then { _lbPlayers lbSetCurSel 0; };
};

// Secili RP Rolunu ve Kiyafetini Uygula
fnc_rpApplySelectedRole = {
    private _disp = findDisplay 98600;
    if (isNull _disp) exitWith {};
    private _lb = _disp displayCtrl 98610;
    private _sel = lbCurSel _lb;
    if (_sel < 0) exitWith {};

    private _idx = parseNumber (_lb lbData _sel);
    private _data = RP_RolesCatalog select _idx;
    _data params ["_rName", "_uni", "_vest", "_head", "_salary"];

    player setVariable ["RP_Role", _rName, true];

    if (isClass (configFile >> "CfgWeapons" >> _uni)) then {
        removeUniform player;
        player forceAddUniform _uni;
    };
    if (isClass (configFile >> "CfgWeapons" >> _vest)) then {
        removeVest player;
        player addVest _vest;
    };
    if (isClass (configFile >> "CfgWeapons" >> _head)) then {
        removeHeadgear player;
        player addHeadgear _head;
    };

    private _money = player getVariable ["RP_Money", 2500];
    (_disp displayCtrl 98601) ctrlSetText format ["  Karakter: %1  |  Aktif Rol: %2  |  RP Bakiye: $%3", name player, _rName, _money];
    hint format ["Roleplay kimliginiz guncellendi: %1", _rName];
};

// RP Telsiz / Eylem Anonsu Gonder
fnc_rpSendBroadcast = {
    private _disp = findDisplay 98600;
    if (isNull _disp) exitWith {};
    private _msg = ctrlText (_disp displayCtrl 98612);
    if (_msg == "") exitWith { hint "Lutfen bir mesaj veya RP eylemi yazin!"; };

    private _role = player getVariable ["RP_Role", "Ozel Harekat"];
    [name player, _role, _msg] remoteExec ["fnc_srvRpBroadcast", 2];
    (_disp displayCtrl 98612) ctrlSetText "";
};

// Listeden Secili Oyuncuyu Bul Yardimcisi
fnc_rpGetSelectedPlayer = {
    private _disp = findDisplay 98600;
    if (isNull _disp) exitWith { objNull };
    private _lb = _disp displayCtrl 98620;
    private _sel = lbCurSel _lb;
    if (_sel < 0) exitWith { objNull };

    private _uid = _lb lbData _sel;
    private _target = objNull;
    {
        if (getPlayerUID _x == _uid) exitWith { _target = _x; };
    } forEach allPlayers;
    _target
};

// Para Transferi
fnc_rpSendMoney = {
    private _disp = findDisplay 98600;
    if (isNull _disp) exitWith {};
    private _target = [] call fnc_rpGetSelectedPlayer;
    if (isNull _target || {_target == player}) exitWith { hint "Para gondermek icin listeden baska bir oyuncu secin!"; };

    private _amt = round (parseNumber (ctrlText (_disp displayCtrl 98621)));
    if (_amt <= 0) exitWith { hint "Gecerli bir miktar girin!"; };

    [player, _target, _amt] remoteExec ["fnc_srvRpTransferMoney", 2];
    closeDialog 0;
};

// Kimlik Goster
fnc_rpShowIdToTarget = {
    private _target = cursorTarget;
    if (isNull _target || {!isPlayer _target}) then {
        _target = [] call fnc_rpGetSelectedPlayer;
    };
    private _role = player getVariable ["RP_Role", "Ozel Harekat Timi"];
    private _idText = format ["=== RESMI KIMLIK KARTI ===
Isim: %1
Gorev / Birim: %2
Bolge: Sefrou-Ramal Operasyon Sahasi", name player, _role];

    if (!isNull _target && {_target != player}) then {
        [_idText] remoteExec ["hint", _target];
        hint format ["Kimliginizi %1 adli kisiye gosterdiniz.", name _target];
    } else {
        hint _idText;
    };
};

// Elleri Kaldir / Teslim Ol
fnc_rpToggleSurrender = {
    private _cur = player getVariable ["RP_Surrendered", false];
    if (!_cur) then {
        player setVariable ["RP_Surrendered", true, true];
        player playAction "Surrender";
        hint "Ellerinizi kaldirdiniz (Teslim olma modu).";
    } else {
        player setVariable ["RP_Surrendered", false, true];
        player switchMove "";
        hint "Ellerinizi indirdiniz.";
    };
    closeDialog 0;
};

// Kelepceleme / Cozme
fnc_rpCuffSelected = {
    private _target = cursorTarget;
    if (isNull _target || {!isPlayer _target}) then {
        _target = [] call fnc_rpGetSelectedPlayer;
    };
    if (isNull _target || {_target == player}) exitWith { hint "Kelepcelemek icin yakindaki bir oyuncuyu secin!"; };
    if ((player distance _target) > 6) exitWith { hint "Hedef cok uzakta (En fazla 6m)!"; };

    [player, _target] remoteExec ["fnc_srvRpToggleCuff", 2];
    closeDialog 0;
};

// Kelepce Durumu Uygulama (Hedef istemcide calisir)
fnc_cltApplyCuffState = {
    params ["_unit", "_state"];
    if (_state) then {
        _unit setCaptive true;
        _unit playAction "Surrender";
        hint "Kelepcelendiniz! Hareket kisitlandi.";
    } else {
        _unit setCaptive false;
        _unit switchMove "";
        hint "Kelepceniz cozuldu.";
    };
};

// Ust / Canta Arama
fnc_rpSearchSelected = {
    private _target = cursorTarget;
    if (isNull _target || {!isPlayer _target}) then {
        _target = [] call fnc_rpGetSelectedPlayer;
    };
    if (isNull _target || {_target == player}) exitWith { hint "Arama yapmak icin bir oyuncu secin!"; };
    if ((player distance _target) > 6) exitWith { hint "Hedef cok uzakta (En fazla 6m)!"; };

    private _weps = weapons _target;
    private _items = items _target;
    hint format ["[UST ARAMASI: %1]
Silahlar: %2
Esyalar: %3", name _target, _weps, _items];
    [format ["%1 uzerinizi ariyor...", name player]] remoteExec ["hint", _target];
};

// Doktor Tedavisi
fnc_rpHealTarget = {
    private _target = cursorTarget;
    if (isNull _target || {!(_target isKindOf "CAManBase")}) then {
        _target = [] call fnc_rpGetSelectedPlayer;
    };
    if (isNull _target) then { _target = player; };

    _target setDamage 0;
    if (!isNil "ace_medical_treatment_fnc_fullHealLocal") then {
        [_target] remoteExec ["ace_medical_treatment_fnc_fullHealLocal", _target];
    };
    hint format ["%1 tamamen tedavi edildi!", name _target];
    closeDialog 0;
};

// Arac Kilitle / Ac
fnc_rpToggleVehicleLock = {
    private _veh = if (vehicle player != player) then { vehicle player } else { cursorTarget };
    if (isNull _veh || {!(_veh isKindOf "LandVehicle" || _veh isKindOf "Air" || _veh isKindOf "Ship")}) exitWith {
        hint "Kilitlemek/acmak icin bir araca bakin veya icinde olun!";
    };
    if ((player distance _veh) > 10) exitWith { hint "Araca daha fazla yaklasin!"; };

    if (locked _veh == 2) then {
        _veh lock 0;
        hint "Arac kilitleri ACILDI.";
    } else {
        _veh lock 2;
        hint "Arac KILITLENDI.";
    };
    closeDialog 0;
};

// Kontroller & Tus Atamalari ([F2] Roleplay Menusu)
fnc_rpInitControls = {
    player addAction [
        "<t color='#00FF99' size='1.15'>[ROLEPLAY MENUSU AC (Num 2)]</t>",
        { [] call fnc_rpOpenDialog; },
        nil,
        108,
        false,
        true,
        "",
        "_this == _target"
    ];



    if (!isNil "RP_F2Handler") then {
        (findDisplay 46) displayRemoveEventHandler ["KeyDown", RP_F2Handler];
    };
    RP_F2Handler = (findDisplay 46) displayAddEventHandler ["KeyDown", {
        params ["_ctrl", "_dik"];
        // Numpad 2 tusu (DIK_NUMPAD2 = 80)
        if (_dik == 80 && {alive player}) then {
            if (isNull (findDisplay 98600)) then {
                [] call fnc_rpOpenDialog;
            } else {
                closeDialog 0;
            };
            true
        } else {
            false
        };
    }];

    // Otomatik RP Maas Dongusu (Her 10 dakikada bir)
    if (isNil "RP_SalaryLoopRunning") then {
        RP_SalaryLoopRunning = true;
        [] spawn {
            while {true} do {
                sleep 600;
                if (alive player) then {
                    private _curMoney = player getVariable ["RP_Money", 2500];
                    player setVariable ["RP_Money", _curMoney + 450, true];
                    systemChat "[RP EKONOMI] Operasyon maasiniz hesabiniza yatti: +$450";
                };
            };
        };
    };
};

call fnc_rpInitControls;
player addEventHandler ["Respawn", {
    [] spawn {
        uiSleep 2.2;
        call fnc_rpInitControls;
    };
}];
