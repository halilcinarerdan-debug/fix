// ============================================================================
// KALICI KAYIT (PERSISTENCE) SISTEMI - profileNamespace (Oyun Kapanip Acilsa Bile)
// Para, Envanter/Teçhizat, Konum, Rol, Ham/Islenmis Mahsul, Aktif Tarlalar, Parali Milisler & Araclar
// ============================================================================

if (!hasInterface) exitWith {};

// Verileri profileNamespace uzerine kaydet
fnc_saveAllProgress = {
    params [["_silent", true]];
    if (isNull player || {!alive player}) exitWith {};

    private _saveData = createHashMap;

    // 1. Konum, Yon, Can ve Kimlik/Rol
    _saveData set ["pos", getPosATL player];
    _saveData set ["dir", getDir player];
    _saveData set ["damage", damage player];
    _saveData set ["loadout", getUnitLoadout player];
    _saveData set ["role", player getVariable ["RP_Role", "Ozel Harekat / Operasyonel"]];

    // 2. Ekonomi & Kenevir/Uyusturucu Envanteri
    _saveData set ["money", player getVariable ["RP_Money", 2500]];
    _saveData set ["civMorale", missionNamespace getVariable ["OPS_CivMorale", 50]];
    _saveData set ["rawCanna", player getVariable ["CRT_RawCanna", 0]];
    _saveData set ["rawOpium", player getVariable ["CRT_RawOpium", 0]];
    _saveData set ["rawCoca", player getVariable ["CRT_RawCoca", 0]];
    _saveData set ["packWeed", player getVariable ["CRT_PackWeed", 0]];
    _saveData set ["packHeroin", player getVariable ["CRT_PackHeroin", 0]];
    _saveData set ["packCoke", player getVariable ["CRT_PackCoke", 0]];

    // 3. Aktif Kenevir / Afyon / Koka Tarlalari
    private _plots = [];
    {
        private _pid = _x getVariable ["CRT_PlotId", ""];
        if (_pid != "") then {
            _plots pushBack [
                _x getVariable ["CRT_CropType", "CANNA"],
                getPosATL _x,
                _x getVariable ["CRT_Growth", 0]
            ];
        };
    } forEach (allMissionObjects "Land_WaterBarrel_F");
    _saveData set ["plots", _plots];

    // 4. Oyuncunun Grubundaki Sahara Milis Askerleri & Sahip Oldugu Araclar
    private _squadList = [];
    {
        if (_x != player && {alive _x} && {isNull objectParent _x}) then {
            _squadList pushBack [
                typeOf _x,
                getPosATL _x,
                _x getVariable ["CRT_HpMult", 3.0],
                name _x
            ];
        };
    } forEach (units group player);
    _saveData set ["squad", _squadList];

    private _vehList = [];
    {
        if (_x getVariable ["CRT_OwnedVeh", false] && {alive _x}) then {
            private _crewData = [];
            {
                if (alive _x && {!isPlayer _x}) then {
                    _crewData pushBack [typeOf _x, _x getVariable ["CRT_HpMult", 3.0], name _x];
                };
            } forEach (crew _x);
            _vehList pushBack [
                typeOf _x,
                getPosATL _x,
                getDir _x,
                damage _x,
                fuel _x,
                _crewData
            ];
        };
    } forEach vehicles;
    _saveData set ["vehicles", _vehList];

    profileNamespace setVariable ["SEFROU_SAVE_V10", _saveData];
    saveProfileNamespace;

    if (!_silent) then {
        hint "TUM ILERLEME KAYDEDILDI!
(Para, Silah/Techizat, Konum, Tarlalar, Milisler ve Araclar kalici hafizaya yazildi.)";
    };
};

// Kayitli verileri oyun acildiginda geri yukle
fnc_loadAllProgress = {
    private _saveData = profileNamespace getVariable ["SEFROU_SAVE_V10", nil];
    if (isNil "_saveData") exitWith {
        systemChat "[KAYIT SISTEMI] Yeni oturum baslatildi. Ilerlemeniz otomatik olarak kaydedilecektir.";
    };

    // 1. Konum, Yon ve Techizat
    private _pos = _saveData getOrDefault ["pos", []];
    if (count _pos == 3 && {(_pos select 0) > 0}) then {
        player setPosATL _pos;
        player setDir (_saveData getOrDefault ["dir", 0]);
    };
    private _loadout = _saveData getOrDefault ["loadout", []];
    if (count _loadout > 0) then {
        player setUnitLoadout [_loadout, false];
    };
    player setDamage (_saveData getOrDefault ["damage", 0]);
    player setVariable ["RP_Role", _saveData getOrDefault ["role", "Ozel Harekat / Operasyonel"], true];

    // 2. Para ve Urun Envanteri
    player setVariable ["RP_Money", _saveData getOrDefault ["money", 2500], true];
    missionNamespace setVariable ["OPS_CivMorale", _saveData getOrDefault ["civMorale", 50], true];
    player setVariable ["CRT_RawCanna", _saveData getOrDefault ["rawCanna", 0], true];
    player setVariable ["CRT_RawOpium", _saveData getOrDefault ["rawOpium", 0], true];
    player setVariable ["CRT_RawCoca", _saveData getOrDefault ["rawCoca", 0], true];
    player setVariable ["CRT_PackWeed", _saveData getOrDefault ["packWeed", 0], true];
    player setVariable ["CRT_PackHeroin", _saveData getOrDefault ["packHeroin", 0], true];
    player setVariable ["CRT_PackCoke", _saveData getOrDefault ["packCoke", 0], true];

    // 3. Tarlalari, Milis Askerleri ve Araclari Sunucuda Yeniden Olustur
    private _plots = _saveData getOrDefault ["plots", []];
    private _squad = []; // Oyun acildiginda/yeniden basladiginda gruptaki eski adamlar yuklenmez
    private _vehs  = _saveData getOrDefault ["vehicles", []];

    private _cleanVehs = [];
    {
        private _vEntry = +_x;
        if (count _vEntry >= 6) then { _vEntry set [5, []]; };
        _cleanVehs pushBack _vEntry;
    } forEach _vehs;
    [_plots, [], _cleanVehs, player] remoteExec ["fnc_srvRestoreSavedWorld", 2];
    [] call fnc_cltClearOwnSquad;

    systemChat format [
        "[KAYIT YUKLENDI] Bakiye: $%1 | Tarla: %2 | Milis: %3 | Arac: %4 basariyla geri yuklendi!",
        _saveData getOrDefault ["money", 2500],
        count _plots,
        count _squad,
        count _vehs
    ];
};

// Kaydi sifirla (Istege bagli)
fnc_resetSavedProgress = {
    profileNamespace setVariable ["SEFROU_SAVE_V10", nil];
    saveProfileNamespace;
    hint "Kayitli profil verileri sifirlandi!";
};

// Acilista 1.5 saniye sonra otomatik yukle ve her 20 saniyede bir otomatik kaydet
[] spawn {
    sleep 1.5;
    [] call fnc_loadAllProgress;

    // Otomatik 20sn disk yazma dongusu FPS/Respawn donmasini onlemek icin kapatildi.
    // Kayit islemi manuel buton veya gorev cikisinda (Ended) otomatik yapilir.
};

// Gorevden cikarken / oyun kapanirken aninda kaydet
addMissionEventHandler ["Ended", {
    [true] call fnc_saveAllProgress;
}];
