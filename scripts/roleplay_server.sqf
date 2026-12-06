// ============================================================================
// Roleplay (RP) Sunucu Altyapisi (v8)
// - Oyuncu Rol/Meslek Atama (Ozel Harekat, Askeri Polis/Jandarma, Muhabir,
//   Doktor/Sihhiye, Sivil/Tercuman, Istihbarat Ajani)
// - RP Bakiye / Odul Sistemi ve Para Transferi
// - Kelepceleme / Kelepce Cozme / Ust Arama Senkronizasyonu
// ============================================================================

if (!isServer) exitWith {};

// Yeni baglanan oyunculara baslangic RP bakiyesi ver
addMissionEventHandler ["PlayerConnected", {
    params ["_id", "_uid", "_name", "_jip", "_owner"];
    // Istemci kendi degiskenini baslatir
}];

// Oyuncular arasi RP para transferi
fnc_srvRpTransferMoney = {
    params ["_sender", "_receiver", "_amount"];
    if (isNull _sender || isNull _receiver || _amount <= 0) exitWith {};

    private _sMoney = _sender getVariable ["RP_Money", 2500];
    if (_sMoney < _amount) exitWith {
        ["Yetersiz RP bakiyesi!"] remoteExec ["hint", _sender];
    };

    private _rMoney = _receiver getVariable ["RP_Money", 2500];
    _sender setVariable ["RP_Money", _sMoney - _amount, true];
    _receiver setVariable ["RP_Money", _rMoney + _amount, true];

    [format ["%1 adli kisiye $%2 gonderildi.", name _receiver, _amount]] remoteExec ["hint", _sender];
    [format ["%1 size $%2 RP parasi gonderdi!", name _sender, _amount]] remoteExec ["hint", _receiver];
};

// Kelepceleme / Cozme (Polis / Askeri Polis RP)
fnc_srvRpToggleCuff = {
    params ["_officer", "_target"];
    if (isNull _officer || isNull _target) exitWith {};

    private _isCuffed = _target getVariable ["RP_Cuffed", false];
    if (!_isCuffed) then {
        _target setVariable ["RP_Cuffed", true, true];
        [_target, true] remoteExec ["fnc_cltApplyCuffState", _target];
        [format ["%1 kelepcelendi.", name _target]] remoteExec ["hint", _officer];
    } else {
        _target setVariable ["RP_Cuffed", false, true];
        [_target, false] remoteExec ["fnc_cltApplyCuffState", _target];
        [format ["%1 kelepcesi cozuldu.", name _target]] remoteExec ["hint", _officer];
    };
};

// RP Duyuru / Telsiz Anonsu
fnc_srvRpBroadcast = {
    params ["_senderName", "_roleName", "_msg"];
    private _formatted = format ["[RP - %1 | %2]: %3", _roleName, _senderName, _msg];
    [_formatted] remoteExec ["systemChat", 0];
};
