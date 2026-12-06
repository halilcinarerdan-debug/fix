// ============================================================================
// OTOMATIK DOST YAPAY ZEKA TAKVIYE & BOLGE TAARRUZ SISTEMI (BLUFOR & OPFOR UYUMLU)
// - Oyuncu hangi takimdaysa (BLUFOR veya OPFOR), her goreve girildiginde hedef
//   bolgeye otomatik olarak dost yapay zeka taarruz mangasi gonderir.
// - FPS korumasi icin maksimum aktif dost AI limiti (14 asker) uygulanir ve
//   gorev bitiminde/uzaklasildiginda eski takviyeler temizlenir.
// ============================================================================

if (!isServer) exitWith {};

REINF_ActiveGroups = [];

fnc_srvDispatchAutoFriendlyAttack = {
    params ["_targetPos", ["_caller", objNull], ["_missionLabel", "Hedef Bolge"]];
    if (count _targetPos < 2) exitWith {};
    _targetPos = [_targetPos select 0, _targetPos select 1, 0];

    // Oyuncunun tarafini belirle (BLUFOR = west, OPFOR = east)
    private _friendlySide = if (!isNull _caller) then {
        side group _caller
    } else {
        if (count allPlayers > 0) then { side group (allPlayers select 0) } else { west }
    };
    if !(_friendlySide in [west, east]) then { _friendlySide = west; };

    // Eski/olu takviye gruplarini temizle ve aktif dost AI sayisini kontrol et (FPS kilidi)
    REINF_ActiveGroups = REINF_ActiveGroups select {
        !isNull _x && {({ alive _x } count (units _x)) > 0}
    };

    private _aliveFriendlyAI = {
        alive _x && {!isPlayer _x} && {side group _x == _friendlySide}
    } count allUnits;

    // Eger sahada zaten 14+ dost AI varsa en eski takviye grubunu temizleyip yer ac
    if (_aliveFriendlyAI >= 14 && {count REINF_ActiveGroups > 0}) then {
        private _oldestGrp = REINF_ActiveGroups deleteAt 0;
        { if (!isNull _x) then { deleteVehicle _x; }; } forEach (units _oldestGrp);
        deleteGroup _oldestGrp;
    };

    private _pools = [_friendlySide] call fnc_srvGetEnemyPoolsForSide;
    _pools params ["_infPool", "_vehPool"];

    // Oyuncu ile hedef bolge arasinda veya hedefin 210-290m gerisinde guvenli intikal noktasi sec
    private _approachDir = if (!isNull _caller) then {
        _targetPos getDir (getPosATL _caller)
    } else {
        random 360
    };
    private _rawSpawn = _targetPos getPos [230 + random 60, _approachDir + (random 40 - 20)];
    _rawSpawn set [2, 0];

    private _spawnPos = [_rawSpawn, 0, 55, 3, 0, 0.45, 0] call BIS_fnc_findSafePos;
    if (count _spawnPos < 2) then { _spawnPos = _rawSpawn; };
    _spawnPos set [2, 0];

    private _atkGrp = createGroup [_friendlySide, true];
    _atkGrp enableDynamicSimulation true;

    // 6 kisilik tam donanimli taarruz mangasi (BLUFOR veya OPFOR)
    private _squadSize = 6;
    for "_i" from 1 to _squadSize do {
        private _cls = selectRandom _infPool;
        private _u = _atkGrp createUnit [_cls, _spawnPos, [], 8, "FORM"];
        if (!isNull _u) then {
            if (_friendlySide == west) then { [_u] call fnc_srvApplyUSSOFDoctrine; } else { _u setSkill 0.35; };
        };
    };

    // Bolgeye dogrudan koordineli taarruz (SAD - Seek & Destroy) emri ver
    _atkGrp setBehaviour "AWARE";
    _atkGrp setCombatMode "RED";
    _atkGrp setSpeedMode "FULL";

    private _wpAssault = _atkGrp addWaypoint [_targetPos, 15];
    _wpAssault setWaypointType "SAD";
    _wpAssault setWaypointFormation "WEDGE";
    _wpAssault setWaypointBehaviour "COMBAT";
    _wpAssault setWaypointSpeed "FULL";

    REINF_ActiveGroups pushBack _atkGrp;

    private _sideTitle = if (_friendlySide == west) then { "BLUFOR (ABD Kuvvetleri)" } else { "OPFOR (Direnis Kuvvetleri)" };
    [format [
        "[OTOMATIK TAKVIYE] %1 taarruz mangasi '%2' bolgesine otomatik saldiri icin sevk edildi!",
        _sideTitle, _missionLabel
    ]] remoteExec ["systemChat", 0];

    _atkGrp
};
