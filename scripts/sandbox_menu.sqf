// ============================================================================
// Komuta, Meskun Mahal VIP Avlama/Kurtarma & Harita Hedef Secim Altyapisi (v8)
// ============================================================================

if (!hasInterface) exitWith {};

SBX_CurrentCat = "SECTORS";
SBX_CacheReady = false;
SBX_ListCars = [];
SBX_ListArmor = [];
SBX_ListAir = [];
SBX_ListUnits = [];
SBX_ActiveEvacHeli = objNull;
SBX_SelectedHvtForMap = "";

// Meskun mahal bina ici Rehine / VIP kurtarma aksiyonu
fnc_cltAddRescueAction = {
    params ["_hostage", ["_isVip", false]];
    if (isNull _hostage) exitWith {};
    private _label = if (_isVip) then {
        "<t color='#33CCFF' size='1.2'>[VIP Hedefi Kurtar &amp; Guvenli Bolgeye Gotur]</t>"
    } else {
        "<t color='#00FF66' size='1.15'>[Rehineyi Kurtar &amp; Coz]</t>"
    };

    _hostage addAction [
        _label,
        {
            params ["_target", "_caller", "_actionId"];
            _target setVariable ["SBX_Rescued", true, true];
            _target setCaptive false;
            _target enableAI "MOVE";
            _target switchMove "";
            [_target] joinSilent (group _caller);
            _target removeAction _actionId;
            hint "VIP / Rehine kurtarildi! Bolgeden 250m uzaklastirin veya bolgedeki dusmanlari temizleyin.";
        },
        nil,
        120,
        true,
        true,
        "",
        "alive _target && !(_target getVariable ['SBX_Rescued', false]) && (_this distance _target < 5)"
    ];
};

fnc_sbxBuildDatabase = {
    if (SBX_CacheReady) exitWith {};

    private _cfg = configFile >> "CfgVehicles";
    for "_i" from 0 to (count _cfg - 1) do {
        private _entry = _cfg select _i;
        if (isClass _entry) then {
            private _scope = getNumber (_entry >> "scope");
            if (_scope == 2) then {
                private _cls = configName _entry;
                private _dispName = getText (_entry >> "displayName");
                if (_dispName != "") then {
                    private _faction = getText (_entry >> "faction");
                    private _factionName = getText (configFile >> "CfgFactionClasses" >> _faction >> "displayName");
                    if (_factionName == "") then { _factionName = _faction; };
                    private _label = format ["%1  [%2]", _dispName, _factionName];

                    switch (true) do {
                        case (_cls isKindOf "CAManBase"): {
                            if !(_cls isKindOf "Animal" || _cls isKindOf "VirtualMan_F") then {
                                SBX_ListUnits pushBack [_label, _cls];
                            };
                        };
                        case (_cls isKindOf "Tank" || _cls isKindOf "Wheeled_APC_F"): {
                            SBX_ListArmor pushBack [_label, _cls];
                        };
                        case (_cls isKindOf "Car"): {
                            SBX_ListCars pushBack [_label, _cls];
                        };
                        case (_cls isKindOf "Air"): {
                            if !(_cls isKindOf "ParachuteBase") then {
                                SBX_ListAir pushBack [_label, _cls];
                            };
                        };
                    };
                };
            };
        };
    };

    SBX_ListCars sort true;
    SBX_ListArmor sort true;
    SBX_ListAir sort true;
    SBX_ListUnits sort true;
    SBX_CacheReady = true;
};

fnc_sbxRefreshList = {
    private _disp = findDisplay 98500;
    if (isNull _disp) exitWith {};

    private _lb = _disp displayCtrl 98520;
    private _filter = toLower (ctrlText (_disp displayCtrl 98501));
    lbClear _lb;

    if (SBX_CurrentCat == "SECTORS") exitWith {
        private _catalog = missionNamespace getVariable ["SBX_Sector_Catalog", []];
        {
            _x params ["_id", "_name", "_title", "_diff", "_guards", "_hasArmor", "_reward"];
            private _label = format ["[BOLGE] %1  |  %2  |  Zorluk: %3  |  Garnizon: %4  |  Odul: $%5", _name, _title, _diff, _guards, _reward];
            if (_filter == "" || {_filter in (toLower _label)}) then {
                private _idx = _lb lbAdd _label;
                _lb lbSetData [_idx, _id];
            };
        } forEach _catalog;
        if (lbSize _lb > 0) then { _lb lbSetCurSel 0; };
    };

    if (SBX_CurrentCat == "MISSIONS") exitWith {
        private _active = missionNamespace getVariable ["SBX_ActiveMissions", []];
        if (count _active == 0) then {
            private _idx = _lb lbAdd "--- Su an aktif gorev yok. Sag menuden Catisma Bolge Ele Gecirme baslatin ---";
            _lb lbSetData [_idx, ""];
        } else {
            {
                _x params ["_mId", "_type", "_title", "_pos"];
                private _dist = round (player distance2D _pos);
                private _label = format ["[%1] %2  -  Mesafe: %3m  (AKTIF)", _mId, _title, _dist];
                if (_filter == "" || {_filter in (toLower _label)}) then {
                    private _idx = _lb lbAdd _label;
                    _lb lbSetData [_idx, _mId];
                };
            } forEach _active;
        };
        if (lbSize _lb > 0) then { _lb lbSetCurSel 0; };
    };

    private _source = switch (SBX_CurrentCat) do {
        case "CARS": { SBX_ListCars };
        case "ARMOR": { SBX_ListArmor };
        case "AIR": { SBX_ListAir };
        case "UNITS": { SBX_ListUnits };
        default { SBX_ListCars };
    };

    {
        _x params ["_label", "_cls"];
        if (_filter == "" || {(_filter in (toLower _label)) || (_filter in (toLower _cls))}) then {
            private _idx = _lb lbAdd _label;
            _lb lbSetData [_idx, _cls];
        };
    } forEach _source;

    if (lbSize _lb > 0) then {
        _lb lbSetCurSel 0;
    };
};

fnc_sbxLaunchSelectedHvt = {
    params ["_pickOnMap"];
    private _disp = findDisplay 98500;
    if (isNull _disp) exitWith {};

    if (SBX_CurrentCat != "HVT") exitWith {
        SBX_CurrentCat = "SECTORS";
        [] call fnc_sbxRefreshList;
        hint "VIP Avlama listesi acildi. Listeden bir hedef secip tekrar basin.";
    };

    private _lb = _disp displayCtrl 98520;
    private _sel = lbCurSel _lb;
    if (_sel < 0) exitWith { hint "Listeden ele gecirilecek catisma bolgesini secin!"; };

    private _hvtId = _lb lbData _sel;
    if (_hvtId == "") exitWith {};

    if (_pickOnMap) then {
        SBX_SelectedHvtForMap = _hvtId;
        closeDialog 0;
        ["HVT_PLACE"] call fnc_cltSelectMapTarget;
    } else {
        [_hvtId, player, []] remoteExec ["fnc_srvStartSectorCaptureMission", 2];
        [] spawn {
            sleep 0.4;
            SBX_CurrentCat = "MISSIONS";
            [] call fnc_sbxRefreshList;
        };
    };
};

fnc_sbxCancelSelectedMission = {
    private _disp = findDisplay 98500;
    if (isNull _disp) exitWith {};

    if (SBX_CurrentCat != "MISSIONS") exitWith {
        SBX_CurrentCat = "MISSIONS";
        [] call fnc_sbxRefreshList;
        hint "Aktif Gorev Yonetim listesi acildi.";
    };

    private _lb = _disp displayCtrl 98520;
    private _sel = lbCurSel _lb;
    if (_sel < 0) exitWith { hint "Listeden bir gorev secin!"; };

    private _mId = _lb lbData _sel;
    if (_mId == "") exitWith { hint "Iptal edilecek aktif gorev yok."; };

    [_mId, player] remoteExec ["fnc_srvCancelMission", 2];
    [] spawn {
        sleep 0.4;
        [] call fnc_sbxRefreshList;
    };
};

// Sade Panel Harita Secimli Hava Bomba & Hedef Secim Sistemi (IDD 99300 - Tam Ekran Harita / Isinlanma Yok)
SBX_PanelMapSelectedPos = [];
SBX_PanelMapMode = "AIRSTRIKE";
SBX_PanelMapMarker = "";

fnc_openBombMapDialog = {
    params [["_mode", "AIRSTRIKE"]];
    SBX_PanelMapMode = _mode;
    SBX_PanelMapSelectedPos = [];

    createDialog "SBX_BombMapDialog";
    private _disp = findDisplay 99300;
    if (isNull _disp) exitWith {};

    private _mapCtrl = _disp displayCtrl 99310;
    _mapCtrl ctrlMapAnimAdd [0, 0.14, getPosATL player];
    ctrlMapAnimCommit _mapCtrl;

    private _btnAir = _disp displayCtrl 99320;
    private _btnMortar = _disp displayCtrl 99321;

    switch (_mode) do {
        case "HVT_PLACE": {
            (_disp displayCtrl 99301) ctrlSetText "  CATISMA BOLGE ELE GECIRME KONUMU SECIMI (PANEL HARITASI)";
            _btnAir ctrlSetText "SECILI BOLGEDE CATISMA BASLAT";
            _btnMortar ctrlShow false;
        };
        case "EVAC_LZ": {
            (_disp displayCtrl 99301) ctrlSetText "  HELIKOPTER TAHLIYE BOLGESI (LZ) SECIMI";
            _btnAir ctrlSetText "HELIKOPTERI BURAYA CAGIR";
            _btnMortar ctrlShow false;
        };
        case "EVAC_DEST": {
            (_disp displayCtrl 99301) ctrlSetText "  HELIKOPTER INIS HEDEFI SECIMI";
            _btnAir ctrlSetText "HELIKOPTERI BURAYA UCUR";
            _btnMortar ctrlShow false;
        };
        case "BOMB_HOUSE": {
            (_disp displayCtrl 99301) ctrlSetText "  SIVIL EVI BOMBALAMA HEDEF HARITASI (-%15 MORAL)";
            _btnAir ctrlSetText "BU BOLGEDEKI EVI BOMBALA";
            _btnMortar ctrlShow false;
        };
        case "SEND_BOMBER": {
            (_disp displayCtrl 99301) ctrlSetText "  CANLI BOMBA (PBIED) SALDIRI HEDEFI SECIMI";
            _btnAir ctrlSetText "CANLI BOMBAYI BURAYA YOLLA";
            _btnMortar ctrlShow false;
        };
        case "BLUFOR_BASE": {
            (_disp displayCtrl 99301) ctrlSetText "  MESKUN MAHAL ABD / BLUFOR BOLGESI SECIMI (SAHARA)";
            _btnAir ctrlSetText "SECILI KASABADA ABD BOLGESI KUR";
            _btnMortar ctrlShow false;
        };
        case "SPEC_CUSTOM": {
            (_disp displayCtrl 99301) ctrlSetText "  OZEL KUVVETLER / VIP GOREV BOLGESI SECIMI (MESKUN MAHAL)";
            _btnAir ctrlSetText "SECILI BOLGEDE OZEL GOREVI BASLAT";
            _btnMortar ctrlShow false;
        };
        default {
            (_disp displayCtrl 99301) ctrlSetText "  SADE PANEL HARITA SECIMLI HAVA BOMBA SISTEMI (4x GBU / 82MM)";
            _btnAir ctrlSetText "HAVA BOMBASI AT (4x GBU)";
            _btnMortar ctrlShow true;
        };
    };
};

fnc_bombMapPanelClick = {
    params ["_ctrl", "_btn", "_xPos", "_yPos"];
    if (_btn != 0) exitWith {};
    private _worldPos = _ctrl ctrlMapScreenToWorld [_xPos, _yPos];
    _worldPos set [2, 0];
    SBX_PanelMapSelectedPos = _worldPos;

    if (SBX_PanelMapMarker != "") then { deleteMarkerLocal SBX_PanelMapMarker; };
    SBX_PanelMapMarker = createMarkerLocal ["SBX_PanelTargetMark", _worldPos];
    SBX_PanelMapMarker setMarkerTypeLocal "mil_destroy";
    SBX_PanelMapMarker setMarkerColorLocal "ColorRed";
    SBX_PanelMapMarker setMarkerTextLocal "SECILI HEDEF";

    private _disp = findDisplay 99300;
    if (!isNull _disp) then {
        private _locs = nearestLocations [_worldPos, ["NameCityCapital", "NameCity", "NameVillage", "NameLocal"], 600];
        private _areaName = if (count _locs > 0 && {text (_locs select 0) != ""}) then { text (_locs select 0) } else { "Acik Arazi" };
        (_disp displayCtrl 99302) ctrlSetText format [
            "  Secili Koordinat: Grid %1 (%2)  |  Mesafe: %3m",
            mapGridPosition _worldPos, _areaName, round (player distance2D _worldPos)
        ];
    };
};

fnc_bombMapConfirmLaunch = {
    params [["_btnType", "AIRSTRIKE"]];
    if (count SBX_PanelMapSelectedPos < 2) exitWith {
        hint "Once panel icindeki haritaya tiklayarak hedef bolgeyi secin!";
    };
    private _pos = [SBX_PanelMapSelectedPos select 0, SBX_PanelMapSelectedPos select 1, 0];
    private _mode = SBX_PanelMapMode;
    if (SBX_PanelMapMarker != "") then { deleteMarkerLocal SBX_PanelMapMarker; SBX_PanelMapMarker = ""; };
    closeDialog 0;

    [_pos, _btnType, _mode] spawn {
        params ["_pos", "_btnType", "_mode"];
        sleep 0.1;
        switch (_mode) do {
        case "HVT_PLACE": {
            [SBX_SelectedHvtForMap, player, _pos] remoteExec ["fnc_srvStartSectorCaptureMission", 2];
        };
        case "EVAC_LZ": {
            [_pos, player] remoteExec ["fnc_srvRequestHeliEvac", 2];
        };
        case "EVAC_DEST": {
            if (!isNull SBX_ActiveEvacHeli && {alive SBX_ActiveEvacHeli}) then {
                [SBX_ActiveEvacHeli, _pos, player] remoteExec ["fnc_srvEvacFlyToDest", 2];
            } else {
                hint "Tahliye helikopteri bulunamadi!";
            };
        };
        case "BOMB_HOUSE": {
            [_pos, format ["Harita Konumu (%1)", mapGridPosition _pos], player] remoteExec ["fnc_srvBombCivilianHouse", 2];
        };
        case "SEND_BOMBER": {
            [_pos, player] remoteExec ["fnc_srvDispatchBomberToPos", 2];
        };
        case "BLUFOR_BASE": {
            [_pos, format ["Ozel Meskun Mahal ABD Bolgesi (%1)", mapGridPosition _pos], player, true] remoteExec ["fnc_srvStartBluforBaseCapture", 2];
        };
        case "SPEC_CUSTOM": {
            [SPEC_SelectedMissionCode, player, _pos] remoteExec ["fnc_srvStartSpecOpsMission", 2];
        };
        default {
            if (_btnType == "MORTAR") then {
                [_pos, player] remoteExec ["fnc_srvCallMortarStrike", 2];
            } else {
                [_pos, player] remoteExec ["fnc_srvCallAirStrike", 2];
            };
        };
    };
    };
};

fnc_cltSelectMapTarget = {
    params ["_mode"];
    [_mode] call fnc_openBombMapDialog;
};

fnc_cltSetupEvacFlightActions = {
    params ["_heli", "_heliGrp", "_homePos", "_helipad"];
    SBX_ActiveEvacHeli = _heli;

    player addAction [
        "<t color='#00FFCC' size='1.1'>[Grubu Helikoptere Bindir &amp; Hedef Sec]</t>",
        {
            params ["_target", "_caller", "_actionId"];
            private _heli = SBX_ActiveEvacHeli;
            if (!isNull _heli && {alive _heli}) then {
                {
                    if (_x != player && {vehicle _x == _x}) then {
                        _x assignAsCargo _heli;
                        [_x] orderGetIn true;
                        _x moveInCargo _heli;
                    };
                } forEach (units group player);
                if (vehicle player == player) then {
                    player moveInCargo _heli;
                    // Yolcu koltugu dolu/uygun degilse herhangi bir bos koltuga bin
                    if (vehicle player == player) then {
                        player moveInAny _heli;
                    };
                };
                ["EVAC_DEST"] call fnc_cltSelectMapTarget;
            };
            player removeAction _actionId;
        },
        nil,
        110,
        true,
        true,
        "",
        "!isNull SBX_ActiveEvacHeli && {alive SBX_ActiveEvacHeli} && {(player distance SBX_ActiveEvacHeli) < 60}"
    ];
};

fnc_sbxSpawnSelected = {
    params ["_joinOrCrew"];
    private _disp = findDisplay 98500;
    if (isNull _disp) exitWith {};

    if (SBX_CurrentCat == "SECTORS") exitWith {
        [false] call fnc_sbxLaunchSelectedHvt;
    };
    if (SBX_CurrentCat == "MISSIONS") exitWith {
        hint "Isinlanma kapali! Gorev bolgesine aracla veya helikopterle intikal edin.";
    };

    private _lb = _disp displayCtrl 98520;
    private _sel = lbCurSel _lb;
    if (_sel < 0) exitWith { hint "Listeden bir oge secin!"; };

    private _cls = _lb lbData _sel;
    private _name = _lb lbText _sel;
    private _pos = player getPos [10, getDir player];

    if (_cls isKindOf "CAManBase") then {
        private _unit = (group player) createUnit [_cls, _pos, [], 3, "FORM"];
        [_unit] joinSilent (group player);
        _unit setSkill 0.65;
        hint format ["Grubunuza katildi: %1", _name];
    } else {
        private _veh = createVehicle [_cls, _pos, [], 0, "NONE"];
        _veh setDir (getDir player);
        if (_joinOrCrew) then {
            private _crewGrp = createVehicleCrew _veh;
            (crew _veh) joinSilent (group player);
            deleteGroup _crewGrp;
            hint format ["Murettebatli arac indirildi (Grubunuza bagli): %1", _name];
        } else {
            hint format ["Bos arac indirildi: %1", _name];
        };
    };
};

fnc_sbxOpenAceArsenal = {
    if (player getVariable ["FS_Active", false]) then {
        [player, true] call fnc_frontSlingDetach;
    };
    [] spawn {
        // Dialog kapanis karesini bekle (UI cakismasini ve donmayi onler)
        uiSleep 0.05;
        if (!isNil "ace_arsenal_fnc_openBox") then {
            if (isNil "SBX_LocalArsenalBox" || {isNull SBX_LocalArsenalBox}) then {
                SBX_LocalArsenalBox = "Land_HelipadEmpty_F" createVehicleLocal [0, 0, -50];
                [SBX_LocalArsenalBox, true, false] call ace_arsenal_fnc_initBox;
            };
            [SBX_LocalArsenalBox, player, true] call ace_arsenal_fnc_openBox;
        } else {
            hint "ACE Arsenal bulunamadi, Vanilla Arsenal aciliyor...";
            ["Open", true] spawn BIS_fnc_arsenal;
        };
    };
};

fnc_sbxFullHeal = {
    player setDamage 0;
    if (!isNil "ace_medical_treatment_fnc_fullHealLocal") then {
        [player] call ace_medical_treatment_fnc_fullHealLocal;
    };
    {
        _x setDamage 0;
        if (!isNil "ace_medical_treatment_fnc_fullHealLocal") then {
            [_x] call ace_medical_treatment_fnc_fullHealLocal;
        };
    } forEach (units group player);
    hint "Siz ve grubunuzdaki tum askerler tamamen iyilestirildi!";
};

fnc_sbxOpenDialog = {
    params [["_defaultTab", ""]];
    if (_defaultTab != "") then {
        SBX_CurrentCat = _defaultTab;
    };
    if (!SBX_CacheReady) then {
        hint "Oyun veritabani yukleniyor...";
        [] call fnc_sbxBuildDatabase;
        hintSilent "";
    };
    createDialog "SBX_SandboxDialog";
    [] call fnc_sbxRefreshList;
};

fnc_sbxInitControls = {
    player addAction [
        "<t color='#FF4444' size='1.15'>[KOMUTA &amp; CATISMA BOLGE ELE GECIRME PANELI (Num 1)]</t>",
        { ["SECTORS"] call fnc_sbxOpenDialog; },
        nil,
        107,
        false,
        true,
        "",
        "_this == _target"
    ];

    player addAction [
        "<t color='#FF5533'>[Hava Bomba Paneli (Harita Secimli)]</t>",
        { ["AIRSTRIKE"] call fnc_openBombMapDialog; },
        nil,
        105,
        false,
        true,
        "",
        "_this == _target"
    ];

    player addAction [
        "<t color='#FF9933'>[Destek: Havan Topu (82mm Mortar)]</t>",
        { ["MORTAR"] call fnc_cltSelectMapTarget; },
        nil,
        104,
        false,
        true,
        "",
        "_this == _target"
    ];

    player addAction [
        "<t color='#33CCFF'>[Tahliye: Helikopter Cagir (EVAC)]</t>",
        { ["EVAC_LZ"] call fnc_cltSelectMapTarget; },
        nil,
        103,
        false,
        true,
        "",
        "_this == _target"
    ];

    if (!isNil "SBX_F1Handler") then {
        (findDisplay 46) displayRemoveEventHandler ["KeyDown", SBX_F1Handler];
    };
    SBX_F1Handler = (findDisplay 46) displayAddEventHandler ["KeyDown", {
        params ["_ctrl", "_dik"];
        if (_dik == 79 && {alive player}) then {
            if (isNull (findDisplay 98500)) then {
                ["SECTORS"] call fnc_sbxOpenDialog;
            } else {
                closeDialog 0;
            };
            true
        } else {
            false
        };
    }];
};

[] spawn {
    sleep 1;
    [] call fnc_sbxBuildDatabase;
};

call fnc_sbxInitControls;
player addEventHandler ["Respawn", {
    [] spawn {
        uiSleep 0.6;
        call fnc_sbxInitControls;
    };
}];
