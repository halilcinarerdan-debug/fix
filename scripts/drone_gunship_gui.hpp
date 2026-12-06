// ============================================================================
// SILAHLI DRONE (UCAV / AC-130 GUNSHIP) TERMAL KAMERA & ATIS PANELI
// Dialog IDD: 99900
// ============================================================================

class DRONE_ControlDialog {
    idd = 99900;
    movingEnable = 1;
    enableSimulation = 1;

    class ControlsBackground {
        class MainBG: SBX_RscText {
            idc = -1;
            x = 0.14;
            y = 0.14;
            w = 0.72;
            h = 0.70;
            colorBackground[] = {0.04, 0.06, 0.08, 0.96};
        };
        class TopHeader: SBX_RscText {
            idc = -1;
            x = 0.14;
            y = 0.14;
            w = 0.72;
            h = 0.048;
            sizeEx = 0.026;
            colorBackground[] = {0.10, 0.38, 0.24, 1};
            text = "  SILAHLI DRONE (UCAV / AC-130 GUNSHIP) TERMAL KAMERA & ATIS PANELI ([Num /])";
        };
    };

    class Controls {
        class LblDroneStatus: SBX_RscText {
            idc = 99901;
            x = 0.16;
            y = 0.200;
            w = 0.68;
            h = 0.038;
            sizeEx = 0.022;
            colorBackground[] = {0.10, 0.15, 0.20, 0.95};
            colorText[] = {0.30, 1.0, 0.55, 1};
            text = "  Durum: HAZIR | Lazer Gerekmez - Baktigin Yere Patlayici Atar (CoD AC-130 / Mobil Drone Modu)";
        };

        // 1. KAMERA KONUMLANDIRMA MODU
        class LblCamModes: SBX_RscText {
            idc = -1;
            x = 0.16;
            y = 0.252;
            w = 0.33;
            h = 0.034;
            sizeEx = 0.021;
            colorBackground[] = {0.14, 0.30, 0.44, 0.95};
            text = "  1. KAMERA KONUMLANDIRMA MODU";
        };

        class BtnLaunchEnemyFocus: SBX_RscButton {
            idc = 99920;
            x = 0.16;
            y = 0.296;
            w = 0.33;
            h = 0.048;
            sizeEx = 0.022;
            colorBackground[] = {0.68, 0.16, 0.12, 1};
            text = "DUSMAN KONUMUNA ODAKLI DRONE AC";
            action = "closeDialog 0; ['ENEMY_FOCUS'] call fnc_droneEnterCamera;";
        };

        class BtnLaunchFixedOverhead: SBX_RscButton {
            idc = 99921;
            x = 0.16;
            y = 0.354;
            w = 0.33;
            h = 0.048;
            sizeEx = 0.022;
            colorBackground[] = {0.14, 0.46, 0.62, 1};
            text = "UST KAMERADAN SABIT DRONE AC";
            action = "closeDialog 0; ['FIXED_OVERHEAD'] call fnc_droneEnterCamera;";
        };

        class BtnLaunchPlayerOverhead: SBX_RscButton {
            idc = 99922;
            x = 0.16;
            y = 0.412;
            w = 0.33;
            h = 0.044;
            sizeEx = 0.021;
            colorBackground[] = {0.18, 0.38, 0.48, 1};
            text = "OYUNCU USTUNDEN HAVA DESTEGI AC";
            action = "closeDialog 0; ['PLAYER_OVERHEAD'] call fnc_droneEnterCamera;";
        };

        // 2. TERMAL & IRTIFA AYARLARI
        class LblSettingsHeader: SBX_RscText {
            idc = -1;
            x = 0.51;
            y = 0.252;
            w = 0.33;
            h = 0.034;
            sizeEx = 0.021;
            colorBackground[] = {0.14, 0.30, 0.44, 0.95};
            text = "  2. TERMAL GORUNTU & IRTIFA AYARLARI";
        };

        class BtnThermalMode: SBX_RscButton {
            idc = 99930;
            x = 0.51;
            y = 0.296;
            w = 0.33;
            h = 0.044;
            sizeEx = 0.021;
            colorBackground[] = {0.20, 0.46, 0.28, 1};
            text = "TERMAL MODU: WHITE-HOT (BEYAZ SICAK)";
            action = "[] call fnc_droneCycleThermalMode;";
        };

        class BtnAltitudeMode: SBX_RscButton {
            idc = 99931;
            x = 0.51;
            y = 0.350;
            w = 0.33;
            h = 0.044;
            sizeEx = 0.021;
            colorBackground[] = {0.22, 0.34, 0.48, 1};
            text = "DRONE IRTIFASI: 220m";
            action = "[] call fnc_droneCycleAltitude;";
        };

        class BtnEnemyBoxToggle: SBX_RscButton {
            idc = 99932;
            x = 0.51;
            y = 0.404;
            w = 0.33;
            h = 0.044;
            sizeEx = 0.021;
            colorBackground[] = {0.48, 0.28, 0.12, 1};
            text = "DUSMAN TERMAL KARE ISARETI: ACIK";
            action = "[] call fnc_droneToggleEnemyMarkers;";
        };

        // 3. MUHIMMAT SECIMI
        class LblWeaponSelect: SBX_RscText {
            idc = -1;
            x = 0.16;
            y = 0.474;
            w = 0.68;
            h = 0.034;
            sizeEx = 0.021;
            colorBackground[] = {0.46, 0.16, 0.14, 0.95};
            text = "  3. DRONE MUHIMMATINI SEC (KAMERA ICINDE 1-5 TUSLARIYLA ANINDA DEGISIR)";
        };

        class BtnWep1: SBX_RscButton {
            idc = 99941;
            x = 0.16; y = 0.518; w = 0.128; h = 0.044; sizeEx = 0.019;
            text = "[1] 25mm GATLING";
            action = "[1] call fnc_droneSelectWeapon;";
        };
        class BtnWep2: SBX_RscButton {
            idc = 99942;
            x = 0.298; y = 0.518; w = 0.128; h = 0.044; sizeEx = 0.019;
            text = "[2] 40mm BOFORS";
            action = "[2] call fnc_droneSelectWeapon;";
        };
        class BtnWep3: SBX_RscButton {
            idc = 99943;
            x = 0.436; y = 0.518; w = 0.128; h = 0.044; sizeEx = 0.019;
            text = "[3] 105mm OBUS";
            action = "[3] call fnc_droneSelectWeapon;";
        };
        class BtnWep4: SBX_RscButton {
            idc = 99944;
            x = 0.574; y = 0.518; w = 0.128; h = 0.044; sizeEx = 0.019;
            text = "[4] HELLFIRE";
            action = "[4] call fnc_droneSelectWeapon;";
        };
        class BtnWep5: SBX_RscButton {
            idc = 99945;
            x = 0.712; y = 0.518; w = 0.128; h = 0.044; sizeEx = 0.019;
            text = "[5] GBU-12 BOMBA";
            action = "[5] call fnc_droneSelectWeapon;";
        };

        class LblGuideBox: SBX_RscText {
            idc = -1;
            x = 0.16;
            y = 0.578;
            w = 0.68;
            h = 0.145;
            style = 16;
            sizeEx = 0.020;
            colorBackground[] = {0.07, 0.09, 0.12, 0.95};
            colorText[] = {0.85, 0.92, 0.98, 1};
            text = "LAZERSIZ AC-130 / MOBIL DRONE KULLANIMI:\n- Lazer isaretleyici gerekmez! Nisangahi nereye cevirirseniz Sol Tik veya Space tusuyla o noktaya patlayici atar.\n- 'DUSMAN KONUMUNA ODAKLI' kamerayi dogrudan sahadaki dusman birliginin tepesine sabitler.\n- 'UST KAMERADAN SABIT' tepeden kusbakisi sabit acida kalir; Fare veya WASD ile kaydirilir.\n- Kamera icinde [T] siradaki dusmana gecer, [M] Sabit/Takip degistirir, [N] Termal modunu degistirir, [Num / veya ESC] cikar.";
        };

        class BtnCloseDroneDlg: SBX_RscButton {
            idc = 99999;
            x = 0.16;
            y = 0.745;
            w = 0.68;
            h = 0.052;
            sizeEx = 0.023;
            colorBackground[] = {0.58, 0.16, 0.16, 1};
            text = "DRONE PANELINI KAPAT [ESC]";
            action = "closeDialog 0;";
        };
    };
};
