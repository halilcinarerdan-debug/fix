// ============================================================================
// Afganistan (Sefrou-Ramal) - Catisma Bolge Ele Gecirme, Cift Tarafli SOF & Zeus Altyapi
// ============================================================================

[] execVM "scripts\map_optimizer.sqf";
[] execVM "scripts\ragdoll_physics.sqf";
[] execVM "scripts\ballistic_armor.sqf";

if (isServer) then {
    [] execVM "scripts\enemy_patrols.sqf";
    [] execVM "scripts\sling_supply.sqf";
    [] execVM "scripts\fire_support.sqf";
    [] execVM "scripts\heli_evac.sqf";
    [] execVM "scripts\mission_hvt_manager.sqf";
    [] execVM "scripts\roleplay_server.sqf";
    [] execVM "scripts\cartel_server.sqf";
    [] execVM "scripts\insurgent_server.sqf";
    [] execVM "scripts\ops_server.sqf";
    [] execVM "scripts\war_server.sqf";
    [] execVM "scripts\dealer_vest_server.sqf";
    [] execVM "scripts\specops_server.sqf";
    [] execVM "scripts\zeus_server.sqf";
    [] execVM "scripts\auto_reinforce_server.sqf";
    [] execVM "scripts\radio_tower_server.sqf";
    [] execVM "scripts\doctrine_ai_server.sqf";

    // Gorev baslangicinda oyuncu gruplarindaki ve araclarindaki fazla AI murettebati temizle
    [] spawn {
        sleep 1.0;
        {
            private _p = _x;
            {
                if (!isPlayer _x && {_x != _p}) then {
                    deleteVehicle _x;
                };
            } forEach (units group _p);
            if (vehicle _p != _p) then {
                {
                    if (!isPlayer _x && {_x != _p}) then {
                        deleteVehicle _x;
                    };
                } forEach (crew (vehicle _p));
            };
        } forEach allPlayers;
    };
};

if (hasInterface) then {
    [] spawn {
        waitUntil {!isNull player && !isNull (findDisplay 46)};
        sleep 0.5;
        [] execVM "scripts\mp_respawn_arsenal.sqf";
        [] execVM "scripts\persistence_client.sqf";
        [] execVM "scripts\sandbox_menu.sqf";
        [] execVM "scripts\roleplay_client.sqf";
        [] execVM "scripts\cartel_client.sqf";
        [] execVM "scripts\insurgent_client.sqf";
        [] execVM "scripts\ops_client.sqf";
        [] execVM "scripts\war_client.sqf";
        [] execVM "scripts\dealer_vest_client.sqf";
        [] execVM "scripts\specops_client.sqf";
        [] execVM "scripts\tactical_anim_client.sqf";
        [] execVM "scripts\weapon_sling.sqf";
        [] execVM "scripts\zeus_client.sqf";
        [] execVM "scripts\drone_gunship_client.sqf";
        [] execVM "scripts\bullet_tracer_client.sqf";
        [] execVM "scripts\squad_command_client.sqf";

        fnc_cltClearOwnSquad = {
            if (isNull player) exitWith {};
            {
                if (!isPlayer _x && {_x != player}) then {
                    deleteVehicle _x;
                };
            } forEach (units group player);

            if (vehicle player != player) then {
                {
                    if (!isPlayer _x && {_x != player}) then {
                        deleteVehicle _x;
                    };
                } forEach (crew (vehicle player));
            };
        };

        [] call fnc_cltClearOwnSquad;
        [] spawn {
            sleep 1.5;
            [] call fnc_cltClearOwnSquad;
        };

        player addEventHandler ["Respawn", {
            [] spawn {
                sleep 0.5;
                [] call fnc_cltClearOwnSquad;
            };
        }];

        systemChat "[SEFROU-RAMAL] Menuler Numpad Tuslarina (Num 1-9, Num 0, Num /) ve Tekerlek Menusune Atandi | [Num 1] Komuta | [Num 8] BLUFOR/OPFOR | [Num 0] ZEUS | [Num /] DRONE | [Num *] GOPRO | [Num 7] TAKIM KOMUTA | [Num +] IP TRACER";
    };
};
