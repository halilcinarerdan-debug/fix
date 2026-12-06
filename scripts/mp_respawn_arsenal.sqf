// ============================================================================
// Coklu Oyuncu (MP) & Tekli Oyuncu Garantili Respawn + Hizli ACE Arsenal (v51)
// ============================================================================

if (!hasInterface) exitWith {};

MP_SavedArsenalLoadout = [];
MP_RespawnInProgress = false;
MP_LastDeathPos = [];
MP_ArsenalWarmed = false;

// 0. Haritada respawn_west / respawn_east marker'lari eksikse otomatik olustur (Respawn olmama sorununu kokten cozer)
fnc_mpEnsureRespawnMarkers = {
    private _basePos = if (!isNull player && {alive player}) then {
        getPosATL player
    } else {
        getArray (configFile >> "CfgWorlds" >> worldName >> "centerPosition")
    };
    if (count _basePos < 2) then { _basePos = [4000, 4000, 0]; };

    {
        if (getMarkerColor _x == "") then {
            private _m = createMarkerLocal [_x, _basePos];
            _m setMarkerTypeLocal "Empty";
            _m setMarkerAlphaLocal 0;
        };
    } forEach ["respawn_west", "respawn_east", "respawn_guerrila", "respawn_civilian"];
};
[] call fnc_mpEnsureRespawnMarkers;

// ACE Arsenal veritabanini arka planda onbellekle (ilk acilistaki donmayi/gecikmeyi giderir)
[] spawn {
    uiSleep 2.0;
    if (!isNil "ace_arsenal_fnc_initBox" && {!MP_ArsenalWarmed}) then {
        MP_ArsenalWarmed = true;
        // Dummy lokal obje uzerinde ACE Arsenal cache'ini 1 kez hazirla
        private _dummy = "Land_HelipadEmpty_F" createVehicleLocal [0, 0, -50];
        [_dummy, true, false] call ace_arsenal_fnc_initBox;
        uiSleep 0.5;
        deleteVehicle _dummy;
    };
};

// Mevcut teçhizati RAM hafizasina hizli kaydet (Disk yazma donmasi yok)
fnc_mpSaveArsenalLoadout = {
    if (isNull player || {!alive player}) exitWith {};
    private _loadout = getUnitLoadout player;
    if (player getVariable ["FS_Active", false]) then {
        private _savedWep = player getVariable ["FS_SavedWeapon", []];
        if (count _savedWep == 4) then {
            _savedWep params ["_prim", "_items", "_mags", "_ammo"];
            private _magArr = if (count _mags > 0 && {(_mags select 0) != ""}) then { [_mags select 0, _ammo] } else { [] };
            _loadout set [0, [
                _prim,
                _items param [0, ""],
                _items param [1, ""],
                _items param [2, ""],
                _magArr,
                [],
                _items param [3, ""]
            ]];
        };
    };
    MP_SavedArsenalLoadout = _loadout;
};

// Kayitli teçhizati oyuncuya donma yapmadan geri giydir
fnc_mpRestoreArsenalLoadout = {
    if (isNull player || {!alive player}) exitWith {};
    private _loadout = MP_SavedArsenalLoadout;
    if (count _loadout > 0) then {
        player setUnitLoadout [_loadout, false];
    };
};

// 1. ACE Arsenal kapatildiginda otomatik kaydet
if (!isNil "CBA_fnc_addEventHandler") then {
    ["ace_arsenal_displayClosed", {
        [] call fnc_mpSaveArsenalLoadout;
        hint "ACE Arsenal techizatiniz kaydedildi!";
    }] call CBA_fnc_addEventHandler;
};

// Vanilla Arsenal kapatildiginda da kaydet
[missionNamespace, "arsenalClosed", {
    [] call fnc_mpSaveArsenalLoadout;
}] call BIS_fnc_addScriptedEventHandler;

// 2. Oyuncu oldugunde veya ACE bilinc kaybinda takilma olursa garantili respawn tetikle
fnc_mpBindDeathHandlers = {
    params ["_unit"];
    if (isNull _unit) exitWith {};
    if (_unit getVariable ["MP_DeathBound", false]) exitWith {};
    _unit setVariable ["MP_DeathBound", true];

    _unit addEventHandler ["Killed", {
        params ["_deadUnit", "_killer"];
        MP_LastDeathPos = getPosATL _deadUnit;
        [] call fnc_mpEnsureRespawnMarkers;

        // 6 saniye icinde motor otomatik respawn etmezse (SP/MP takilma korumasi) zorla respawn tetikle
        [_deadUnit] spawn {
            params ["_corpse"];
            uiSleep 6.0;
            if (!alive player || {player == _corpse}) then {
                setPlayerRespawnTime 0;
                forceRespawn player;
            };
        };

        // Eski cesedi performans icin 40 saniye sonra temizle
        [_deadUnit] spawn {
            params ["_corpse"];
            uiSleep 40;
            if (!isNull _corpse) then { deleteVehicle _corpse; };
        };
    }];
};

[player] call fnc_mpBindDeathHandlers;

// 3. Optimize Respawn Olayi (Tek kilitli, sifir donma)
player addEventHandler ["Respawn", {
    params ["_newUnit", "_corpse"];
    if (MP_RespawnInProgress) exitWith {};
    MP_RespawnInProgress = true;

    [_newUnit, _corpse] spawn {
        params ["_unit", "_oldBody"];
        uiSleep 0.3;

        [_unit] call fnc_mpBindDeathHandlers;
        [] call fnc_mpEnsureRespawnMarkers;

        // Teçhizati tek seferde geri yukle
        [] call fnc_mpRestoreArsenalLoadout;

        // Degiskenleri yeni karaktere aktar
        if (!isNull _oldBody) then {
            _unit setVariable ["RP_Money", _oldBody getVariable ["RP_Money", 2500], true];
            _unit setVariable ["RP_Role", _oldBody getVariable ["RP_Role", "Ozel Harekat Timi"], true];
            _unit setVariable ["CRT_RawCanna", _oldBody getVariable ["CRT_RawCanna", 0], true];
            _unit setVariable ["CRT_RawOpium", _oldBody getVariable ["CRT_RawOpium", 0], true];
            _unit setVariable ["CRT_RawCoca", _oldBody getVariable ["CRT_RawCoca", 0], true];
            _unit setVariable ["CRT_PackWeed", _oldBody getVariable ["CRT_PackWeed", 0], true];
            _unit setVariable ["CRT_PackHeroin", _oldBody getVariable ["CRT_PackHeroin", 0], true];
            _unit setVariable ["CRT_PackCoke", _oldBody getVariable ["CRT_PackCoke", 0], true];
        };

        // Gruptaki fazla AI murettebati temizle
        if (!isNil "fnc_cltClearOwnSquad") then {
            [] call fnc_cltClearOwnSquad;
        };

        uiSleep 0.4;
        MP_RespawnInProgress = false;
    };
}];

// ACE Medical bilinc kaybi (unconscious) olumsuzluk kilidinde kalmayi onle: 8 sn baygin kalirsa olume gecirip respawn et
[] spawn {
    while {true} do {
        if (!isNull player && {alive player} && {player getVariable ["ACE_isUnconscious", false]}) then {
            uiSleep 8.0;
            if (!isNull player && {alive player} && {player getVariable ["ACE_isUnconscious", false]}) then {
                player setDamage 1;
            };
        };
        uiSleep 1.5;
    };
};

// Ilk giriste mevcut teçhizati RAM'e yedekle
[] spawn {
    uiSleep 1.2;
    if (count MP_SavedArsenalLoadout == 0) then {
        [] call fnc_mpSaveArsenalLoadout;
    };
};
