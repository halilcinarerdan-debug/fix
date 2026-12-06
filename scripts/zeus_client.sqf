// ============================================================================
// Tam Yetkili Zeus Menusu & Hizli Komuta Kontrol Paneli ([Num 0])
// ============================================================================

if (!hasInterface) exitWith {};

ZEUS_MapSelectedPos = [];
ZEUS_MapMarker = "";
ZEUS_GodModeActive = false;

fnc_cltOpenZeusCamera = {
    params [["_curator", objNull]];
    closeDialog 0;
    [] spawn {
        sleep 0.1;
        openCuratorInterface;
    };
};

fnc_zeusMapClick = {
    params ["_ctrl", "_btn", "_xPos", "_yPos"];
    if (_btn != 0) exitWith {};
    private _worldPos = _ctrl ctrlMapScreenToWorld [_xPos, _yPos];
    _worldPos set [2, 0];
    ZEUS_MapSelectedPos = _worldPos;

    if (ZEUS_MapMarker != "") then { deleteMarkerLocal ZEUS_MapMarker; };
    ZEUS_MapMarker = createMarkerLocal ["ZEUS_TargetMark", _worldPos];
    ZEUS_MapMarker setMarkerTypeLocal "mil_objective";
    ZEUS_MapMarker setMarkerColorLocal "ColorYellow";
    ZEUS_MapMarker setMarkerTextLocal "ZEUS HEDEF NOKTASI";

    private _disp = findDisplay 99800;
    if (!isNull _disp) then {
        (_disp displayCtrl 99802) ctrlSetText format [
            "  Secili Zeus Koordinati: Grid %1  |  Oyuncuya Mesafe: %2m",
            mapGridPosition _worldPos, round (player distance2D _worldPos)
        ];
    };
};

fnc_zeusRunQuickAction = {
    params ["_actType"];
    private _pos = if (count ZEUS_MapSelectedPos >= 2) then { ZEUS_MapSelectedPos } else { player getPos [35, getDir player] };
    [_actType, _pos, player] remoteExec ["fnc_srvZeusQuickAction", 2];
};

fnc_zeusTeleportToMap = {
    if (count ZEUS_MapSelectedPos < 2) exitWith {
        hint "Once Zeus haritasindan bir nokta secin!";
    };
    private _p = [ZEUS_MapSelectedPos select 0, ZEUS_MapSelectedPos select 1, 0];
    if (vehicle player != player) then {
        (vehicle player) setPosATL _p;
    } else {
        player setPosATL _p;
    };
    closeDialog 0;
    hint format ["Zeus isinlanma tamamlandi: Grid %1", mapGridPosition _p];
};

fnc_zeusToggleGodMode = {
    ZEUS_GodModeActive = !ZEUS_GodModeActive;
    player allowDamage (!ZEUS_GodModeActive);
    if (ZEUS_GodModeActive) then {
        player setDamage 0;
        hint "[ZEUS] Olumsuzluk (God Mode): ACIK";
    } else {
        hint "[ZEUS] Olumsuzluk (God Mode): KAPALI";
    };
    private _disp = findDisplay 99800;
    if (!isNull _disp) then {
        (_disp displayCtrl 99825) ctrlSetText (if (ZEUS_GodModeActive) then { "OLUMSUZLUK (GOD MODE): ACIK" } else { "OLUMSUZLUK (GOD MODE): KAPALI" });
    };
};

fnc_zeusOpenDialog = {
    ZEUS_MapSelectedPos = [];
    createDialog "ZEUS_ControlDialog";
    private _disp = findDisplay 99800;
    if (isNull _disp) exitWith {};

    private _mapCtrl = _disp displayCtrl 99810;
    _mapCtrl ctrlMapAnimAdd [0, 0.14, getPosATL player];
    ctrlMapAnimCommit _mapCtrl;

    (_disp displayCtrl 99825) ctrlSetText (if (ZEUS_GodModeActive) then { "OLUMSUZLUK (GOD MODE): ACIK" } else { "OLUMSUZLUK (GOD MODE): KAPALI" });
};

fnc_zeusInitControls = {
    // Oyun basladiginda Zeus yetkisini otomatik hazirla
    [player, false] remoteExec ["fnc_srvAssignZeusToPlayer", 2];

    player addAction [
        "<t color='#FFD700' size='1.18'>[ZEUS KOMUTA &amp; TANRI MODU MENUSU (Num 0)]</t>",
        { [] call fnc_zeusOpenDialog; },
        nil,
        108,
        false,
        true,
        "",
        "_this == _target"
    ];

    if (!isNil "ZEUS_F11Handler") then {
        (findDisplay 46) displayRemoveEventHandler ["KeyDown", ZEUS_F11Handler];
    };
    ZEUS_F11Handler = (findDisplay 46) displayAddEventHandler ["KeyDown", {
        params ["_ctrl", "_dik"];
        // DIK_NUMPAD0 = 82
        if (_dik == 82 && {alive player}) then {
            if (isNull (findDisplay 99800)) then {
                [] call fnc_zeusOpenDialog;
            } else {
                closeDialog 0;
            };
            true
        } else {
            false
        };
    }];
};

call fnc_zeusInitControls;
player addEventHandler ["Respawn", {
    [] spawn {
        uiSleep 0.8;
        call fnc_zeusInitControls;
    };
}];
