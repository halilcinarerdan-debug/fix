// ============================================================================
// GERCEKCI RAGDOLL, GBU HAVA BOMBASI FIRLATMA & VURULMA REAKSIYON SISTEMI (v42)
// - GBU-12 / Agir bomba patlamalarinda dusmanlari fiziksel ragdoll ile havaya firlatir
// - Oyuncu vuruldugunda gercekci sarsinti & ragdoll tepkisi verir (kontrol kilitsiz)
// - Yapay zeka vuruldugunda animasyona girip yere duser, sonrasinda kalkar veya olur
// - Olum aninda donuk animasyonlari engelleyip temiz ragdoll gecisi saglar
// ============================================================================

RAGDOLL_ProcessedUnits = [];

// GBU-12 ve agir patlama basinc dalgasiyla dusmanlari havaya firlatma (Sunucu & Lokal)
fnc_ragdollHandleBlastImpulse = {
    params ["_blastPos", ["_radius", 34], ["_forceMult", 1.0]];
    if (count _blastPos < 2) exitWith {};
    _blastPos = [_blastPos select 0, _blastPos select 1, (_blastPos select 2) max 0];

    {
        private _u = _x;
        if (_u isKindOf "Man" && {!isPlayer _u}) then {
            private _dist = _u distance _blastPos;
            if (_dist <= _radius) then {
                private _falloff = ((_radius - _dist) / _radius) max 0.15;
                private _dir = _blastPos getDir (getPosATL _u);
                if (_dist < 1.2) then { _dir = random 360; };

                private _pushHoriz = (14 + random 10) * _falloff * _forceMult;
                private _pushUp    = (11 + random 9)  * _falloff * _forceMult;

                // Olumcul yaricapta ise ragdoll fizigine gecirip havaya firlat
                if (_dist < (_radius * 0.72) && {alive _u}) then {
                    _u setDamage 1;
                };

                [_u, [sin _dir * _pushHoriz, cos _dir * _pushHoriz, _pushUp]] remoteExec ["setVelocity", _u];
                if (alive _u) then {
                    [_u, true] remoteExec ["setUnconscious", _u];
                    [_u] spawn {
                        params ["_targetU"];
                        sleep (2.8 + random 1.5);
                        if (!isNull _targetU && {alive _targetU}) then {
                            [_targetU, false] remoteExec ["setUnconscious", _targetU];
                            [_targetU, "AmovPpneMstpSrasWrflDnon"] remoteExec ["playMoveNow", _targetU];
                        };
                    };
                };
            };
        };
    } forEach (nearestObjects [_blastPos, ["Man"], _radius]);
};
publicVariable "fnc_ragdollHandleBlastImpulse";

// Tekil birime vurulma & ragdoll olaylarini bagla
fnc_ragdollAttachToUnit = {
    params ["_u"];
    if (isNull _u || {_u getVariable ["RAG_Attached", false]}) exitWith {};
    _u setVariable ["RAG_Attached", true];

    // 1. Vurulma (Hit) Olayi:
    // - Oyuncu vurulursa -> gercekci fiziksel sarsinti & kisa ragdoll sendelemesi
    // - Yapay zeka vurulursa -> vurulma animasyonuna girip yere dusme
    _u addEventHandler ["Hit", {
        params ["_unit", "_source", "_damage", "_instigator"];
        if (!alive _unit || {vehicle _unit != _unit}) exitWith {};
        if ((time - (_unit getVariable ["RAG_LastHitTime", -10])) < 2.2) exitWith {};
        _unit setVariable ["RAG_LastHitTime", time];

        if (isPlayer _unit) then {
            // Oyuncu vuruldugunda: kamera sarsintisi + kisa ragdoll tepkisi (kilitsiz)
            if (local _unit && {_damage > 0.08}) then {
                addCamShake [8 + (_damage * 18), 0.75, 22];
                if (_damage > 0.22) then {
                    [_unit] spawn {
                        params ["_p"];
                        _p setUnconscious true;
                        sleep 0.55;
                        if (!isNull _p && {alive _p}) then {
                            _p setUnconscious false;
                            _p playMoveNow "AmovPpneMstpSrasWrflDnon";
                        };
                    };
                };
            };
        } else {
            // Yapay zeka vuruldugunda: vurulma animasyonuyla yere yigilma
            if (local _unit && {_damage > 0.06}) then {
                [_unit, _source] spawn {
                    params ["_ai", "_shooter"];
                    private _hitAnims = [
                        "AmovPercMstpSrasWrflDnon_AinjPpneMstpSrasWrflDnon",
                        "AmovPknlMstpSrasWrflDnon_AinjPpneMstpSrasWrflDnon",
                        "AinjPpneMstpSnonWnonDnon"
                    ];
                    _ai setUnitPos "DOWN";
                    [_ai, selectRandom _hitAnims] remoteExec ["playMoveNow", 0];

                    // Agir mermi darbesinde kisa fiziksel ragdoll dususu
                    if (damage _ai > 0.38) then {
                        _ai setUnconscious true;
                        sleep (1.6 + random 1.4);
                        if (!isNull _ai && {alive _ai}) then {
                            _ai setUnconscious false;
                            [_ai, "AmovPpneMstpSrasWrflDnon"] remoteExec ["playMoveNow", 0];
                        };
                    };
                };
            };
        };
    }];

    // 2. Patlama Hasari (Explosion) Olayi:
    // GBU bombasi veya roket/topcu patlamasinda ragdoll ile havaya ucurma
    _u addEventHandler ["Explosion", {
        params ["_unit", "_damage"];
        if (isPlayer _unit || {vehicle _unit != _unit}) exitWith {};
        if (_damage > 0.12) then {
            private _upForce = (12 + (_damage * 16)) min 26;
            private _ang = random 360;
            private _sideForce = (10 + (_damage * 14)) min 22;
            if (local _unit) then {
                if (_damage > 0.42) then { _unit setDamage 1; };
                _unit setVelocity [sin _ang * _sideForce, cos _ang * _sideForce, _upForce];
            };
        };
    }];

    // 3. Olum (Killed) Olayi:
    // Donuk animasyonlari kirip temiz ragdoll fizigine gecis
    _u addEventHandler ["Killed", {
        params ["_unit", "_killer", "_instigator", "_useEffects"];
        if (vehicle _unit != _unit) exitWith {};
        if (local _unit) then {
            _unit switchMove "";
            private _vel = velocity _unit;
            if ((vectorMagnitude _vel) < 1.2 && {!isNull _killer}) then {
                private _pushDir = (getPosATL _killer) getDir (getPosATL _unit);
                _unit setVelocity [sin _pushDir * 3.2, cos _pushDir * 3.2, 1.4];
            };
        };
    }];
};

// Tum mevcut ve yeni dogan birimlere otomatik ragdoll bagla
[] spawn {
    while {true} do {
        {
            if !(_x getVariable ["RAG_Attached", false]) then {
                [_x] call fnc_ragdollAttachToUnit;
            };
        } forEach allUnits;
        sleep 3;
    };
};
