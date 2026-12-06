// ============================================================================
// Canli Bomba Yelegi (PBIED) & Sivil Bulusmali Uyusturucu Ticareti Sunucusu (v16)
// ============================================================================

if (!isServer) exitWith {};

DLV_MeetupCounter = 0;

// 1. CANLI BOMBA YELEGI DETONASYONU (SUNUCU TARAFLI PATLAMA)
fnc_srvDetonateSuicideVest = {
    params ["_pos", "_powerType", "_bomber"];
    if (count _pos < 2) exitWith {};

    private _safePos = [_pos select 0, _pos select 1, (_pos select 2) max 0];

    if (_powerType == "HEAVY") then {
        // Agir C4 / Ucak bombasi gucunde patlama (35m yaricap)
        "Bo_GBU12_LGB" createVehicle _safePos;
        "HelicopterExploBig" createVehicle _safePos;
        {
            if (alive _x && {_x != _bomber}) then {
                _x setDamage 1;
            };
        } forEach (nearestObjects [_safePos, ["Man", "Car", "Truck"], 24]);
        {
            if (alive _x) then {
                _x setDamage ((damage _x + 0.75) min 1);
            };
        } forEach (nearestObjects [_safePos, ["Tank", "Wheeled_APC_F"], 18]);
    } else {
        // Standart yelek patlamasi (15m yaricap)
        "DemoCharge_Remote_Ammo_Scripted" createVehicle _safePos;
        "HelicopterExploSmall" createVehicle _safePos;
        {
            if (alive _x && {_x != _bomber}) then {
                _x setDamage 1;
            };
        } forEach (nearestObjects [_safePos, ["Man"], 14]);
        {
            if (alive _x) then {
                _x setDamage ((damage _x + 0.55) min 1);
            };
        } forEach (nearestObjects [_safePos, ["Car", "Truck"], 10]);
    };

    if (!isNull _bomber && {alive _bomber}) then {
        _bomber setDamage 1;
    };

    ["[ISTIHBARAT] Bolgede siddetli bir canli bomba (PBIED) patlamasi meydana geldi!"] remoteExec ["systemChat", 0];
};

// 2. SIVIL BULUSMA NOKTASI & ALICI OLUSTURMA
fnc_srvCreateCivilianMeetup = {
    params ["_caller"];
    if (isNull _caller) exitWith {};

    DLV_MeetupCounter = DLV_MeetupCounter + 1;
    private _meetId = format ["MEET_%1_%2", DLV_MeetupCounter, round diag_tickTime];

    // Oyuncudan 90m - 260m uzakta guvenli bir sivil bulusma noktasi bul
    private _pPos = getPosATL _caller;
    private _meetPos = [];
    private _nearRoads = _pPos nearRoads 260;
    private _validRoads = _nearRoads select { (_x distance2D _pPos) > 85 };

    if (count _validRoads > 0) then {
        _meetPos = getPosATL (selectRandom _validRoads);
    } else {
        _meetPos = [_pPos, 95, 220, 2, 0, 0.5, 0] call BIS_fnc_findSafePos;
    };
    _meetPos = [_meetPos select 0, _meetPos select 1, 0];

    private _civGrp = createGroup [civilian, true];
    private _civPool = ["C_Takistani_01_A_lxWS", "C_Takistani_02_A_lxWS", "C_Takistani_03_A_lxWS", "C_man_1", "C_man_polo_2_F"];
    private _cls = "C_man_1";
    { if (isClass (configFile >> "CfgVehicles" >> _x)) exitWith { _cls = _x; }; } forEach _civPool;

    private _buyer = _civGrp createUnit [_cls, _meetPos, [], 1, "NONE"];
    _buyer setPosATL _meetPos;
    _buyer disableAI "MOVE";
    _buyer disableAI "FSM";
    _buyer setCaptive true;
    _buyer setDir (_buyer getDir _caller);

    // Rastgele talep paketi (Pazarlikli 1.6x yuksek kazanc)
    private _orders = [
        ["WEED", "Paket Esrar", 2, 1450],
        ["WEED", "Paket Esrar", 3, 2150],
        ["HEROIN", "Saf Eroin Paketi", 2, 2600],
        ["COKE", "Kokain Paketi", 1, 1950],
        ["COKE", "Kokain Paketi", 2, 3800]
    ];
    (selectRandom _orders) params ["_wType", "_wLbl", "_wQty", "_offerPrice"];

    [_meetId, _buyer, _meetPos, _wType, _wLbl, _wQty, _offerPrice] remoteExec ["fnc_cltRegisterCivilianMeetup", _caller];
};

// 3. TICARET TAMAMLANINCA ALICIYI BOLGEDEN YURUTEREK UZAKLASTIR
fnc_srvFinishCivilianMeetup = {
    params ["_buyer"];
    if (isNull _buyer || {!alive _buyer}) exitWith {};

    _buyer enableAI "MOVE";
    _buyer enableAI "FSM";
    _buyer setCaptive false;
    private _walkPos = _buyer getPos [250, random 360];
    _buyer doMove _walkPos;

    [_buyer] spawn {
        params ["_u"];
        sleep 25;
        if (!isNull _u) then { deleteVehicle _u; };
    };
};
