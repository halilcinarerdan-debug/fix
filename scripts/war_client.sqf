// ============================================================================
// Cephe Hatti & OPFOR Yardim Kuvveti Destek Paneli Istemcisi ([Num 6]) - Crash Korumali v15
// ============================================================================

if (!hasInterface) exitWith {};

WAR_SelectedClashPos = [];
WAR_SelectedClashTitle = "";
WAR_NavMarker = "";
WAR_NavWaypoint = [];

fnc_warRefreshDialog = {
    private _disp = findDisplay 99400;
    if (isNull _disp) exitWith {};

    private _lb = _disp displayCtrl 99410;
    lbClear _lb;
    WAR_SelectedClashPos = [];
    WAR_SelectedClashTitle = "";

    private _clashes = missionNamespace getVariable ["WAR_ActiveSkirmishes", []];
    {
        if (count _x >= 5) then {
            _x params ["_sId", "_sTitle", "_sPos", "_uGrp", "_oGrp"];
            private _uAlive = if (!isNull _uGrp) then { { alive _x } count (units _uGrp) } else { 0 };
            private _oAlive = if (!isNull _oGrp) then { { alive _x } count (units _oGrp) } else { 0 };
            if (_uAlive > 0 && _oAlive > 0 && {count _sPos >= 2}) then {
                private _cleanPos = [_sPos select 0, _sPos select 1, 0];
                private _dist = round (player distance2D _cleanPos);
                private _idx = _lb lbAdd format ["[CEPHE] %1  |  OPFOR:%2 vs ABD:%3  (%4m)", _sTitle, _oAlive, _uAlive, _dist];
                _lb lbSetData [_idx, str _cleanPos];
            };
        };
    } forEach _clashes;

    // Sahadaki dost OPFOR devriye mangalarini da listele (yardima gidilebilecek takimlar)
    private _teamIdx = 0;
    {
        private _grp = _x;
        if (!isNull _grp && {side _grp == east} && {_grp != group player} && {({ alive _x } count (units _grp)) > 0}) then {
            _teamIdx = _teamIdx + 1;
            private _ldr = leader _grp;
            if (!isNull _ldr) then {
                private _rawPos = getPosATL _ldr;
                private _cleanPos = [_rawPos select 0, _rawPos select 1, 0];
                private _aliveCnt = { alive _x } count (units _grp);
                private _inCombat = (behaviour _ldr == "COMBAT");
                private _stateTxt = if (_inCombat) then { "CATISMADA!" } else { "Devriyede" };
                private _idx = _lb lbAdd format ["[OPFOR TAKIM #%1] %2 (%3 Asker) - %4m", _teamIdx, _stateTxt, _aliveCnt, round (player distance2D _cleanPos)];
                _lb lbSetData [_idx, str _cleanPos];
            };
        };
    } forEach allGroups;

    if (lbSize _lb == 0) then {
        private _idx = _lb lbAdd "--- Su an aktif catisma yok. Asagidan yeni catisma baslatabilirsiniz ---";
        _lb lbSetData [_idx, "[]"];
    } else {
        _lb lbSetCurSel 0;
    };
};

fnc_warOnSelectClash = {
    params ["_ctrl", "_sel"];
    if (_sel < 0) exitWith {};
    private _posStr = _ctrl lbData _sel;
    if (_posStr == "" || _posStr == "[]") exitWith {};

    private _pos = parseSimpleArray _posStr;
    if (!isNil "_pos" && {_pos isEqualType []} && {count _pos >= 2}) then {
        private _safePos = [_pos select 0, _pos select 1, 0];
        WAR_SelectedClashPos = _safePos;
        WAR_SelectedClashTitle = _ctrl lbText _sel;

        private _disp = findDisplay 99400;
        if (!isNull _disp) then {
            private _mapCtrl = _disp displayCtrl 99430;
            if (!isNull _mapCtrl) then {
                _mapCtrl ctrlMapAnimAdd [0.25, 0.08, _safePos];
                ctrlMapAnimCommit _mapCtrl;
            };
        };
    };
};

// Isinlanma olmadan secili OPFOR takimina / cepheye destek rotasi ciz (Crash korumali async akis)
fnc_warSetSupportWaypoint = {
    if (count WAR_SelectedClashPos < 2) exitWith {
        hint "Listeden destek verilecek bir OPFOR takimi veya catisma cephesi secin!";
    };

    private _targetPos = [WAR_SelectedClashPos select 0, WAR_SelectedClashPos select 1, 0];
    private _targetTitle = WAR_SelectedClashTitle;

    // Once RscMapControl iceren dialogu guvenli sekilde kapat, sonra harita isareti ve waypoint ekle
    closeDialog 0;

    [_targetPos, _targetTitle] spawn {
        params ["_pos", "_title"];
        sleep 0.15;

        // 1. Harita uzerinde guvenli destek noktasi isareti
        if (WAR_NavMarker != "") then {
            deleteMarkerLocal WAR_NavMarker;
            WAR_NavMarker = "";
        };
        private _mkrName = format ["WAR_SupportRoute_%1", round (diag_tickTime * 10)];
        private _mkr = createMarkerLocal [_mkrName, _pos];
        _mkr setMarkerShapeLocal "ICON";
        _mkr setMarkerTypeLocal "mil_join";
        _mkr setMarkerColorLocal "ColorOPFOR";
        _mkr setMarkerSizeLocal [1.1, 1.1];
        _mkr setMarkerTextLocal "DESTEK ROTASI: OPFOR TAKIMINA YARDIM ET";
        WAR_NavMarker = _mkr;

        // 2. Oyuncu grubuna dogrudan 3D HUD & pusula destek noktasi (Waypoint) ekle (BIS_fnc_taskCreate crash riski olmadan)
        if (count WAR_NavWaypoint == 2) then {
            deleteWaypoint WAR_NavWaypoint;
            WAR_NavWaypoint = [];
        };
        private _pGrp = group player;
        if (!isNull _pGrp) then {
            private _wp = _pGrp addWaypoint [_pos, 0];
            _wp setWaypointType "MOVE";
            _wp setWaypointDescription "OPFOR Destek Noktasi";
            _wp setWaypointVisible true;
            _pGrp setCurrentWaypoint _wp;
            WAR_NavWaypoint = _wp;
        };

        hint format [
            "DESTEK ROTASI OLUSTURULDU!
Hedef: %1
Koordinat: Grid %2  |  Mesafe: %3m
Harita ve pusulanizdaki isareti takip ederek destege gidebilirsiniz.",
            _title,
            mapGridPosition _pos,
            round (player distance2D _pos)
        ];
    };
};

fnc_warDispatchReinforcementsToClash = {
    if (count WAR_SelectedClashPos < 2) exitWith {
        hint "Listeden takviye gonderilecek cepheyi secin!";
    };
    private _safePos = [WAR_SelectedClashPos select 0, WAR_SelectedClashPos select 1, 0];
    ["CLASH_SUPPORT", _safePos, player] remoteExec ["fnc_srvSendOpforReinforcements", 2];
};

fnc_warAirStrikeSelectedClash = {
    if (count WAR_SelectedClashPos < 2) exitWith {
        hint "Listeden hava bombasi atilacak cepheyi secin!";
    };
    private _pos = [WAR_SelectedClashPos select 0, WAR_SelectedClashPos select 1, 0];
    closeDialog 0;
    [_pos] spawn {
        params ["_p"];
        sleep 0.1;
        [_p, player] remoteExec ["fnc_srvCallAirStrike", 2];
    };
};

fnc_warOpenDialog = {
    createDialog "WAR_SupportDialog";
    [] call fnc_warRefreshDialog;
};

fnc_warInitControls = {
    player addAction [
        "<t color='#FF6633' size='1.15'>[CEPHE &amp; OPFOR YARDIM KUVVETI PANELI (Num 6)]</t>",
        { [] call fnc_warOpenDialog; },
        nil,
        107.3,
        false,
        true,
        "",
        "_this == _target"
    ];

    if (!isNil "WAR_F6Handler") then {
        (findDisplay 46) displayRemoveEventHandler ["KeyDown", WAR_F6Handler];
    };
    WAR_F6Handler = (findDisplay 46) displayAddEventHandler ["KeyDown", {
        params ["_ctrl", "_dik"];
        // Numpad 6 tusu (DIK_NUMPAD6 = 77)
        if (_dik == 77 && {alive player}) then {
            if (isNull (findDisplay 99400)) then {
                [] call fnc_warOpenDialog;
            } else {
                closeDialog 0;
            };
            true
        } else {
            false
        };
    }];
};

call fnc_warInitControls;
player addEventHandler ["Respawn", {
    [] spawn {
        uiSleep 2.0;
        call fnc_warInitControls;
    };
}];
