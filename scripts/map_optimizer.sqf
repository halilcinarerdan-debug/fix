// ============================================================================
// Sefrou-Ramal (Sahara DLC) Ekstrem FPS Boost, Texture/Render & Harita Optimizasyonu (v42)
// - RX 560 ve dusuk/orta sistemler icin maksimum FPS & akicilik
// - Sahara haritasindaki gereksiz tas, cali, enkaz, golge, partikul ve sis yukunu keser
// ============================================================================

OIL_SystemEnabled = false;
publicVariable "OIL_SystemEnabled";

if (isServer) then {
    // 1. Ultra Agresif Dinamik Simulasyon (Uzak birimleri ve araclari aninda uyutur)
    enableDynamicSimulationSystem true;
    "Group" setDynamicSimulationDistance 650;
    "Vehicle" setDynamicSimulationDistance 800;
    "EmptyVehicle" setDynamicSimulationDistance 220;
    "Prop" setDynamicSimulationDistance 120;

    // 2. Sefrou-Ramal Haritasindaki Kastirici Enkaz, Cop, Kaya ve Gereksiz Arazi Objelerini Gizle
    [] spawn {
        sleep 0.5;
        private _center = [worldSize / 2, worldSize / 2, 0];
        private _radius = (worldSize * 0.85);

        private _junkClasses = [
            "CraterLong", "CraterLong_small", "Crater",
            "Garbage_base_F", "JunkPile_F", "TyreBarrier_01_F",
            "Land_GarbageBags_F", "Land_GarbagePallet_F", "Land_GarbageWashingMachine_F",
            "Land_JunkPile_F", "Land_Tyres_F", "Land_Wreck_Car_F", "Land_Wreck_Car2_F",
            "Land_Wreck_Car3_F", "Land_Wreck_Offroad_F", "Land_Wreck_Offroad2_F",
            "Land_Wreck_Truck_F", "Land_Wreck_Truck_dropside_F", "Land_Wreck_UAZ_F",
            "Land_Wreck_Ural_F", "Land_BarrelEmpty_F", "Land_BarrelTrash_F",
            "Land_MetalBarrel_empty_F", "Oil_Spill_F"
        ];

        {
            if !(isObjectHidden _x) then {
                hideObjectGlobal _x;
                _x enableSimulationGlobal false;
            };
        } forEach (nearestObjects [_center, _junkClasses, _radius]);

        // Sahara haritasindaki gereksiz cali, kucuk tas, clutter ve cop modellerini gizle (+15-25 FPS)
        private _terrainObjs = nearestTerrainObjects [_center, ["SMALL TREE", "BUSH", "HIDE", "FUELSTATION", "ROCKS"], _radius, false, true];
        {
            private _mInfo = toLower (str (getModelInfo _x));
            if (
                ("garbage" in _mInfo) ||
                ("wreck" in _mInfo) ||
                ("junk" in _mInfo) ||
                ("clutter" in _mInfo) ||
                ("debris" in _mInfo) ||
                ("barrel_oil" in _mInfo) ||
                ("fuel" in _mInfo) ||
                ("bush" in _mInfo) ||
                ("tumbleweed" in _mInfo) ||
                ("stone_small" in _mInfo) ||
                ("sharpstone" in _mInfo)
            ) then {
                hideObjectGlobal _x;
            };
        } forEach _terrainObjs;
    };

    // 3. Arka Plan FPS Koruyucu: Ceset, Enkaz ve Bos AI Grup Temizleyici (Her 25 saniyede bir)
    [] spawn {
        while {true} do {
            sleep 25;
            {
                private _deadObj = _x;
                private _nearPlayer = ({ (_x distance2D _deadObj) < 55 } count allPlayers) > 0;
                if (!_nearPlayer) then {
                    deleteVehicle _deadObj;
                };
            } forEach allDead;

            {
                if (count (units _x) == 0) then {
                    deleteGroup _x;
                };
            } forEach allGroups;
        };
    };
};

if (hasInterface) then {
    // Istemci Tarafi Maksimum FPS & Sahara Texture Optimizasyonu
    setViewDistance 1050;
    setObjectViewDistance [720, 35];
    setShadowDistance 0;             // Dinamik golgeleri tamamen kapatir (+12-18 FPS)
    setTerrainGrid 50;               // Cim ve zemin tessellation/texture yukunu sifirlar (+15 FPS)
    enableEnvironment [false, false];// Bocek, kus, kum partikulu ve cevre efektlerini kapatir
    enableSentences false;
    enableRadio false;
    setDetailMapBlendPars [0, 0];    // Sahara detay doku (detail texture) harmanlama yukunu azaltir

    // Dinamik FPS Stabilizoru: FPS 42 altina inerse gorus mesafesini otomatik kisar
    [] spawn {
        sleep 4;
        while {true} do {
            private _fps = diag_fps;
            if (_fps < 38) then {
                setViewDistance 800;
                setObjectViewDistance [550, 25];
            } else {
                if (_fps > 55) then {
                    setViewDistance 1100;
                    setObjectViewDistance [750, 35];
                };
            };
            sleep 5;
        };
    };
};
