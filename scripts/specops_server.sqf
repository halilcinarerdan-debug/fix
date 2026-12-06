// ============================================================================
// Cift Tarafli (BLUFOR ABD Kuvvetleri & OPFOR) Ozel Kuvvetler & Catisma Bolge Ele Gecirme Sunucusu ([F9])
// - VIP kurtarma/avlama gorevleri kaldirildi; yerine BLUFOR ve OPFOR taraflarina
//   ozel catisma bolge ele gecirme, us baskini, konvoy pususu ve sabotaj gorevleri eklendi.
// ============================================================================

if (!isServer) exitWith {};

SPEC_ActiveMissions = [];
publicVariable "SPEC_ActiveMissions";
SPEC_MissionCounter = 0;

// BLUFOR (ABD Ozel Kuvvetleri) Catisma & Bolge Ele Gecirme Katalogu
SPEC_BluforCatalog = [
    ["BF_SECTOR_URBAN",  "ABD SOF: Meskun Mahal Catisma Bolgesi Ele Gecirme", "HIGH", 14, 2000],
    ["BF_OUTPOST_SEIZE", "ABD SOF: OPFOR Ileri Karakol & Tahkimat Ele Gecirme", "HIGH", 16, 2200],
    ["BF_COMMS_CAPTURE", "ABD SOF: Komuta & Haberlesme Merkezi Kontrolu", "MEDIUM", 12, 1800],
    ["BF_ARMOR_CLASH",   "ABD SOF: Zirhli & Piyade Ortak Cephe Ele Gecirme", "EXTREME", 18, 2600],
    ["BF_SAM_SABOTAGE",  "ABD SOF: OPFOR Hava Savunma & Havan Mevzi Imha", "HIGH", 14, 2100]
];
publicVariable "SPEC_BluforCatalog";

// OPFOR Ozel Kuvvetler Catisma & Bolge Ele Gecirme Katalogu
SPEC_OpforCatalog = [
    ["OP_SECTOR_URBAN",  "OPFOR SOF: ABD Kontrolundeki Meskun Mahali Ele Gecir", "HIGH", 14, 2000],
    ["OP_OUTPOST_RAID",  "OPFOR SOF: ABD Ileri Karakol Baskini & Bayrak Cekme", "EXTREME", 18, 2500],
    ["OP_CONVOY_AMBUSH", "OPFOR SOF: ABD Zirhli Konvoy & Ikmal Hatti Pususu", "HIGH", 12, 1900],
    ["OP_BASE_CAPTURE",  "OPFOR SOF: ABD Taktik Harekat Merkezi Ele Gecirme", "EXTREME", 18, 2600],
    ["OP_DRONE_INTEL",   "OPFOR SOF: ABD IHA & Radar Istasyonu Ele Gecirme", "MEDIUM", 12, 1800]
];
publicVariable "SPEC_OpforCatalog";

// Oyuncunun tarafini dinamik olarak BLUFOR (ABD Kuvvetleri) veya OPFOR olarak degistir
fnc_srvSwitchPlayerFaction = {
    params ["_player", "_targetSideStr", ["_applyKit", true]];
    if (isNull _player) exitWith {};

    private _targetSide = if (_targetSideStr == "WEST") then { west } else { east };
    private _oldGrp = group _player;
    private _newGrp = createGroup [_targetSide, true];
    [_player] joinSilent _newGrp;

    {
        if (!isPlayer _x && {alive _x}) then {
            [_x] joinSilent _newGrp;
        };
    } forEach (units _oldGrp);

    if (_applyKit) then {
        [_player, _targetSideStr] remoteExec ["fnc_cltApplyFactionLoadout", _player];
    };

    private _sideLabel = if (_targetSide == west) then { "BLUFOR (ABD Ozel Kuvvetleri)" } else { "OPFOR (Direnis / Ozel Tim)" };
    [format ["[TARAF DEGISIKLIGI] Artik %1 tarafinda gorev yapiyorsunuz!", _sideLabel]] remoteExec ["hint", _player];
};

// Tarafa gore meskun mahal catisma bolge ele gecirme gorevi baslat
fnc_srvStartSpecOpsMission = {
    params ["_missionCode", ["_caller", objNull], ["_customPos", []]];

    [_missionCode, _caller, _customPos] spawn {
        params ["_missionCode", "_caller", "_customPos"];

        private _isBluforMission = ((_missionCode select [0, 3]) == "BF_");
        private _friendlySide = if (_isBluforMission) then { west } else { east };
        private _enemySide = if (_isBluforMission) then { east } else { west };

        if (!isNull _caller && {side group _caller != _friendlySide}) then {
            private _sStr = if (_isBluforMission) then { "WEST" } else { "EAST" };
            [_caller, _sStr, false] call fnc_srvSwitchPlayerFaction;
            sleep 0.15;
        };

        private _urbanData = [_caller, _customPos] call fnc_srvFindUrbanBuildingPos;
        _urbanData params ["_bld", "_pos", "_bPositions"];
        _pos set [2, 0];

        private _locs = nearestLocations [_pos, ["NameCityCapital", "NameCity", "NameVillage", "NameLocal"], 600];
        private _townName = if (count _locs > 0 && {text (_locs select 0) != ""}) then { text (_locs select 0) } else { format ["Grid %1", mapGridPosition _pos] };

        SPEC_MissionCounter = SPEC_MissionCounter + 1;
        private _mId = format ["SOF_%1", SPEC_MissionCounter];
        private _taskId = format ["TASK_%1", _mId];

        private _enemyGrp = createGroup [_enemySide, true];
        [_enemyGrp, _pos, 14, _enemySide] call fnc_srvPopulateSectorDefenders;

        // Bolge merkezine bayrak ve tahkimat
        private _flagTex = if (_enemySide == west) then { "\A3\Data_F\Flags\Flag_us_CO.paa" } else { "\A3\Data_F\Flags\Flag_red_CO.paa" };
        private _flag = createVehicle ["FlagPole_F", _pos, [], 0, "CAN_COLLIDE"];
        if (!isNull _flag) then { _flag setFlagTexture _flagTex; };

        private _title = "";
        private _desc = "";
        {
            if ((_x select 0) == _missionCode) exitWith { _title = format ["%1 (%2)", _x select 1, _townName]; };
        } forEach (SPEC_BluforCatalog + SPEC_OpforCatalog);
        if (_title == "") then { _title = format ["CATISMA BOLGE ELE GECIRME (%1)", _townName]; };
        _desc = format ["%1 bolgesindeki dusman savunma mevzilerini ve binalari temizleyip bolgeyi ele gecirin.", _townName];

        private _mkrColor = if (_isBluforMission) then { "ColorRed" } else { "ColorBLUFOR" };
        private _mkrName = format ["SPEC_MKR_%1", _mId];
        private _mkr = createMarker [_mkrName, _pos];
        _mkr setMarkerShape "ELLIPSE";
        _mkr setMarkerSize [125, 125];
        _mkr setMarkerColor _mkrColor;
        _mkr setMarkerBrush "DiagGrid";

        private _mkrIcon = format ["SPEC_ICON_%1", _mId];
        private _mkr2 = createMarker [_mkrIcon, _pos];
        _mkr2 setMarkerShape "ICON";
        _mkr2 setMarkerType "mil_flag";
        _mkr2 setMarkerColor _mkrColor;
        _mkr2 setMarkerText _title;

        [_taskId, _title, _desc, _pos, "attack"] remoteExec ["fnc_cltRegisterSafeTask", 0];
        [_pos, _caller, _title] call fnc_srvDispatchAutoFriendlyAttack;

        private _entry = [_mId, _missionCode, _title, _pos, _taskId, _mkrName, _mkrIcon, _enemyGrp, _flag, _friendlySide];
        SPEC_ActiveMissions pushBack _entry;
        publicVariable "SPEC_ActiveMissions";

        if (!isNull _caller) then {
            [format ["CATISMA OPERASYONU BASLADI:
%1
Haritada isaretlendi!", _title]] remoteExec ["hint", _caller];
        };

        private _done = false;
        private _succeeded = false;
        while {!_done && {({ (_x select 0) == _mId } count SPEC_ActiveMissions) > 0}} do {
            sleep 3;
            private _aliveEn = { alive _x && {(_x distance2D _pos) <= 140} } count (units _enemyGrp);
            if (_aliveEn == 0) then {
                if (!isNull _flag) then {
                    private _winTex = if (_friendlySide == west) then { "\A3\Data_F\Flags\Flag_us_CO.paa" } else { "\A3\Data_F\Flags\Flag_green_CO.paa" };
                    _flag setFlagTexture _winTex;
                };
                [_taskId, "Succeeded", []] remoteExec ["fnc_cltUpdateSafeTaskState", 0];
                _succeeded = true;
                _done = true;
            };
        };

        if (_succeeded) then {
            {
                if (side group _x == _friendlySide) then {
                    private _m = _x getVariable ["RP_Money", 2500];
                    _x setVariable ["RP_Money", _m + 2000, true];
                };
            } forEach allPlayers;
            [format ["[BOLGE ELE GECIRILDI] '%1' operasyonu BASARIYLA tamamlandi! Odul: +$2000", _title]] remoteExec ["systemChat", 0];
        };

        sleep 15;
        deleteMarker _mkrName;
        deleteMarker _mkrIcon;
        if (!isNull _flag) then { deleteVehicle _flag; };
        SPEC_ActiveMissions = SPEC_ActiveMissions select { (_x select 0) != _mId };
        publicVariable "SPEC_ActiveMissions";
    };
};
