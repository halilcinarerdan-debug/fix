// ============================================================================
// DRONE GUNSHIP (AC-130 / UCAV FLIR TERMAL NISANGAH HUD KATMANI)
// RscTitles IDD: 99910
// ============================================================================

class DRONE_GunshipHUD {
    idd = 99910;
    movingEnable = 0;
    enableSimulation = 1;
    duration = 1e+011;
    fadein = 0;
    fadeout = 0;
    onLoad = "uiNamespace setVariable ['DRONE_HudDisplay', _this select 0];";
    onUnload = "uiNamespace setVariable ['DRONE_HudDisplay', displayNull];";

    class ControlsBackground {
        class TopFrame: SBX_RscText {
            idc = -1;
            x = 0.0; y = 0.0; w = 1.0; h = 0.048;
            colorBackground[] = {0.02, 0.03, 0.04, 0.88};
        };
        class BottomFrame: SBX_RscText {
            idc = -1;
            x = 0.0; y = 0.905; w = 1.0; h = 0.095;
            colorBackground[] = {0.02, 0.03, 0.04, 0.90};
        };
        // AC-130 Kose cerceve cizgileri
        class CornerTL_H: SBX_RscText {
            idc = -1;
            x = 0.18; y = 0.16; w = 0.05; h = 0.003;
            colorBackground[] = {0.85, 0.95, 0.85, 0.75};
        };
        class CornerTL_V: SBX_RscText {
            idc = -1;
            x = 0.18; y = 0.16; w = 0.002; h = 0.07;
            colorBackground[] = {0.85, 0.95, 0.85, 0.75};
        };
        class CornerTR_H: SBX_RscText {
            idc = -1;
            x = 0.77; y = 0.16; w = 0.05; h = 0.003;
            colorBackground[] = {0.85, 0.95, 0.85, 0.75};
        };
        class CornerTR_V: SBX_RscText {
            idc = -1;
            x = 0.818; y = 0.16; w = 0.002; h = 0.07;
            colorBackground[] = {0.85, 0.95, 0.85, 0.75};
        };
        class CornerBL_H: SBX_RscText {
            idc = -1;
            x = 0.18; y = 0.82; w = 0.05; h = 0.003;
            colorBackground[] = {0.85, 0.95, 0.85, 0.75};
        };
        class CornerBL_V: SBX_RscText {
            idc = -1;
            x = 0.18; y = 0.75; w = 0.002; h = 0.07;
            colorBackground[] = {0.85, 0.95, 0.85, 0.75};
        };
        class CornerBR_H: SBX_RscText {
            idc = -1;
            x = 0.77; y = 0.82; w = 0.05; h = 0.003;
            colorBackground[] = {0.85, 0.95, 0.85, 0.75};
        };
        class CornerBR_V: SBX_RscText {
            idc = -1;
            x = 0.818; y = 0.75; w = 0.002; h = 0.07;
            colorBackground[] = {0.85, 0.95, 0.85, 0.75};
        };

        // Merkez AC-130 Artı Nisangah (Crosshair)
        class CrossH_Left: SBX_RscText {
            idc = -1;
            x = 0.445; y = 0.499; w = 0.042; h = 0.0025;
            colorBackground[] = {0.2, 1.0, 0.4, 0.92};
        };
        class CrossH_Right: SBX_RscText {
            idc = -1;
            x = 0.513; y = 0.499; w = 0.042; h = 0.0025;
            colorBackground[] = {0.2, 1.0, 0.4, 0.92};
        };
        class CrossV_Top: SBX_RscText {
            idc = -1;
            x = 0.4992; y = 0.435; w = 0.0018; h = 0.050;
            colorBackground[] = {0.2, 1.0, 0.4, 0.92};
        };
        class CrossV_Bot: SBX_RscText {
            idc = -1;
            x = 0.4992; y = 0.515; w = 0.0018; h = 0.050;
            colorBackground[] = {0.2, 1.0, 0.4, 0.92};
        };
        class CrossCenterDot: SBX_RscText {
            idc = -1;
            x = 0.4982; y = 0.4975; w = 0.0036; h = 0.005;
            colorBackground[] = {1.0, 0.25, 0.20, 1.0};
        };
    };

    class Controls {
        class LblTopTele: SBX_RscText {
            idc = 99911;
            x = 0.02; y = 0.006; w = 0.96; h = 0.036;
            sizeEx = 0.023;
            colorText[] = {0.25, 1.0, 0.45, 1};
            text = "  [UCAV-130 GUNSHIP FLIR]  MOD: DUSMAN ODAKLI  |  GORUS: TERMAL (WHITE-HOT)  |  IRTIFA: 220m  |  ZOOM: 1.0x";
        };

        class LblTargetLock: SBX_RscText {
            idc = 99912;
            x = 0.28; y = 0.056; w = 0.44; h = 0.032;
            style = 2;
            sizeEx = 0.022;
            colorBackground[] = {0.04, 0.08, 0.06, 0.72};
            colorText[] = {1.0, 0.85, 0.25, 1};
            text = "LAZERSIZ SERBEST ATIS HAZIR (SOL TIK / BOSLUK: ATES)";
        };

        class LblWeaponBar: SBX_RscText {
            idc = 99913;
            x = 0.02; y = 0.912; w = 0.96; h = 0.036;
            sizeEx = 0.023;
            colorText[] = {0.95, 0.95, 0.95, 1};
            text = "  [1] 25mm GATLING   |   [2] 40mm BOFORS   |   [3] 105mm OBUS   |   [4] HELLFIRE FUZE   |   [5] GBU-12 BOMBA";
        };

        class LblControlsHelp: SBX_RscText {
            idc = 99914;
            x = 0.02; y = 0.952; w = 0.96; h = 0.034;
            sizeEx = 0.020;
            colorText[] = {0.65, 0.90, 1.0, 1};
            text = "  [FARE/WASD] Kamera Kaydir | [SOL TIK/SPACE] Baktigin Yere Ates Et | [N] Termal | [T] Dusmana Odakla | [M] Sabit/Takip | [SAG TIK/TEKER] Zoom | [C] Isaretler | [BACKSPACE/Num /] Cikis";
        };
    };
};
