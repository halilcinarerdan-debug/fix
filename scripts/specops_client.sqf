// ============================================================================
// Cift Tarafli (BLUFOR ABD Kuvvetleri & OPFOR) Ozel Kuvvetler & VIP Paneli ([Num 8])
// ============================================================================

if (!hasInterface) exitWith {};

SPEC_SelectedSideTab = "BLUFOR";
SPEC_SelectedMissionCode = "";

// Taraf degistirildiginde uygun ozel kuvvetler techizatini giydir
fnc_cltApplyFactionLoadout = {
    params ["_unit", "_sideStr"];
    if (_unit != player) exitWith {};

    // Eger silah on zirhta asiliysa once cikar
    if (player getVariable ["FS_Active", false]) then {
        [player, true] call fnc_frontSlingDetach;
    };

    removeAllWeapons player;
    removeAllItems player;
    removeAllAssignedItems player;
    removeUniform player;
    removeVest player;
    removeBackpack player;
    removeHeadgear player;

    if (_sideStr == "WEST") then {
        // BLUFOR - ABD Ozel Kuvvetleri (SOCOM / JSOC) Techizati
        player forceAddUniform "U_B_CTRG_Soldier_Arid_F";
        player addVest "V_PlateCarrier2_blk";
        player addHeadgear "H_HelmetB_light_desert";
        player addBackpack "B_AssaultPack_cbr";
        for "_i" from 1 to 6 do { player addItemToVest "30Rnd_65x39_caseless_mag"; };
        for "_i" from 1 to 3 do { player addItemToVest "16Rnd_9x21_Mag"; };
        player addItemToVest "HandGrenade";
        player addItemToVest "SmokeShell";
        for "_i" from 1 to 4 do { player addItemToUniform "FirstAidKit"; };
        player addWeapon "arifle_MXC_F";
        player addPrimaryWeaponItem "acc_pointer_IR";
        player addPrimaryWeaponItem "optic_Holosight_blk_F";
        player addPrimaryWeaponItem "muzzle_snds_H";
        player addWeapon "hgun_P07_F";
        player linkItem "ItemMap";
        player linkItem "ItemCompass";
        player linkItem "ItemWatch";
        player linkItem "ItemRadio";
        player linkItem "ItemGPS";
        player linkItem "NVGoggles_OPFOR";
    } else {
        // OPFOR - Direnis / Ozel Tim Techizati (Western Sahara / AK)
        private _uni = if (isClass (configFile >> "CfgWeapons" >> "U_lxWS_Djella_03_Green")) then { "U_lxWS_Djella_03_Green" } else { "U_O_CombatUniform_ocamo" };
        private _head = if (isClass (configFile >> "CfgWeapons" >> "H_ShemagOpen_tan")) then { "H_ShemagOpen_tan" } else { "H_Shemag_olive" };
        player forceAddUniform _uni;
        player addVest "V_TacVest_khk";
        player addHeadgear _head;
        player addBackpack "B_FieldPack_khk";
        for "_i" from 1 to 6 do { player addItemToVest "30Rnd_762x39_Mag_F"; };
        for "_i" from 1 to 3 do { player addItemToVest "16Rnd_9x21_Mag"; };
        player addItemToVest "HandGrenade";
        player addItemToVest "SmokeShell";
        for "_i" from 1 to 4 do { player addItemToUniform "FirstAidKit"; };
        player addWeapon "arifle_AKM_F";
        player addWeapon "hgun_Rook40_F";
        player linkItem "ItemMap";
        player linkItem "ItemCompass";
        player linkItem "ItemWatch";
        player linkItem "ItemRadio";
        player linkItem "ItemGPS";
    };

    if (!isNil "fnc_mpSaveArsenalLoadout") then {
        [] call fnc_mpSaveArsenalLoadout;
    };
};

fnc_specRefreshDialog = {
    private _disp = findDisplay 99700;
    if (isNull _disp) exitWith {};

    private _curSideTxt = switch (side group player) do {
        case west: { "BLUFOR (ABD Ozel Kuvvetleri)" };
        case east: { "OPFOR (Direnis / Ozel Kuvvet)" };
        default    { str (side group player) };
    };
    private _money = player getVariable ["RP_Money", 2500];
    (_disp displayCtrl 99701) ctrlSetText format [
        "  Aktif Tarafiniz: %1  |  Secili Gorev Listesi: %2  |  Kasa: $%3",
        _curSideTxt, SPEC_SelectedSideTab, _money
    ];

    private _lb = _disp displayCtrl 99710;
    lbClear _lb;

    private _catalog = if (SPEC_SelectedSideTab == "BLUFOR") then {
        missionNamespace getVariable ["SPEC_BluforCatalog", []]
    } else {
        missionNamespace getVariable ["SPEC_OpforCatalog", []]
    };

    {
        _x params ["_code", "_title", "_diff", "_guards", "_reward"];
        private _idx = _lb lbAdd format ["%1  [Zorluk: %2 | Odul: $%3]", _title, _diff, _reward];
        _lb lbSetData [_idx, _code];
    } forEach _catalog;

    if (lbSize _lb > 0) then {
        _lb lbSetCurSel 0;
        SPEC_SelectedMissionCode = _lb lbData 0;
    };

    // Aktif Ozel Kuvvetler Gorevlerini sag alt listede goster
    private _lbAct = _disp displayCtrl 99720;
    lbClear _lbAct;
    private _actList = missionNamespace getVariable ["SPEC_ActiveMissions", []];
    if (count _actList == 0) then {
        _lbAct lbAdd "--- Henuz aktif ozel kuvvetler gorevi yok ---";
    } else {
        {
            _x params ["_mId", "_code", "_title", "_pos"];
            private _dist = round (player distance2D _pos);
            private _idx = _lbAct lbAdd format ["[%1] %2 (%3m)", _mId, _title, _dist];
            _lbAct lbSetData [_idx, _mId];
        } forEach _actList;
    };
};

fnc_specOpenDialog = {
    SPEC_SelectedSideTab = if (side group player == east) then { "OPFOR" } else { "BLUFOR" };
    createDialog "SPEC_DualOpsDialog";
    [] call fnc_specRefreshDialog;
};

fnc_specSwitchSide = {
    params ["_sideStr", "_withKit"];
    [player, _sideStr, _withKit] remoteExec ["fnc_srvSwitchPlayerFaction", 2];
    SPEC_SelectedSideTab = if (_sideStr == "WEST") then { "BLUFOR" } else { "OPFOR" };
    [] spawn {
        sleep 0.35;
        [] call fnc_specRefreshDialog;
    };
};

fnc_specStartSelected = {
    params ["_onMap"];
    private _disp = findDisplay 99700;
    if (isNull _disp) exitWith {};
    private _lb = _disp displayCtrl 99710;
    private _sel = lbCurSel _lb;
    if (_sel < 0) exitWith { hint "Listeden bir Ozel Kuvvetler / VIP gorevi secin!"; };

    private _code = _lb lbData _sel;
    if (_code == "") exitWith {};

    closeDialog 0;
    if (_onMap) then {
        SPEC_SelectedMissionCode = _code;
        ["SPEC_CUSTOM"] call fnc_openBombMapDialog;
    } else {
        [_code, player, []] remoteExec ["fnc_srvStartSpecOpsMission", 2];
    };
};

fnc_specInitControls = {
    player addAction [
        "<t color='#33CCFF' size='1.15'>[BLUFOR &amp; OPFOR Ozel Kuvvetler / VIP Paneli (Num 8)]</t>",
        { [] call fnc_specOpenDialog; },
        nil,
        106.5,
        false,
        true,
        "",
        "_this == _target"
    ];

    if (!isNil "SPEC_F9Handler") then {
        (findDisplay 46) displayRemoveEventHandler ["KeyDown", SPEC_F9Handler];
    };
    SPEC_F9Handler = (findDisplay 46) displayAddEventHandler ["KeyDown", {
        params ["_ctrl", "_dik"];
        // DIK_NUMPAD8 = 72
        if (_dik == 72 && {alive player}) then {
            if (isNull (findDisplay 99700)) then {
                [] call fnc_specOpenDialog;
            } else {
                closeDialog 0;
            };
            true
        } else {
            false
        };
    }];
};

call fnc_specInitControls;
player addEventHandler ["Respawn", {
    [] spawn {
        uiSleep 1.0;
        call fnc_specInitControls;
    };
}];
