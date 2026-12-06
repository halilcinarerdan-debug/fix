// ============================================================================
// Dusman Devriyeleri (Patrol) Tamamen Devre Disi - Yalnizca Ele Gecirme Gorevleri Aktif
// ============================================================================

if (!isServer) exitWith {};

SBX_EnableEnemyPatrols = false;
publicVariable "SBX_EnableEnemyPatrols";

SBX_ShowEnemyMarkers = false;
publicVariable "SBX_ShowEnemyMarkers";

// Eski panel/script cagrilari hata vermesin diye bos stub fonksiyonlar
fnc_getFixedEnemyBases = { [] };
fnc_spawnEnemyPatrol = {
    params [["_targetAreaPos", [0,0,0]], ["_patrolRadius", 400]];
    grpNull
};
fnc_srvToggleEnemyMapMarkers = {
    params [["_caller", objNull]];
    if (!isNull _caller) then {
        ["[BILGI] Dusman devriyeleri tamamen kapatildi. Yalnizca Bolge Ele Gecirme gorevleri aktiftir."] remoteExec ["hint", _caller];
    };
};
