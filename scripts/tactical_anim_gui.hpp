// ============================================================================
// TAKTIKSEL ANIMASYON & WEAPON CQB STANCE PANELI ([Num 9]) - IDD: 99800
// ============================================================================
class TANIM_StanceDialog {
    idd = 99800;
    movingEnable = 1;
    enableSimulation = 1;

    class ControlsBackground {
        class MainBG: SBX_RscText {
            idc = -1;
            x = 0.05;
            y = 0.06;
            w = 0.90;
            h = 0.88;
            colorBackground[] = {0.05, 0.06, 0.08, 0.97};
        };
        class TopHeader: SBX_RscText {
            idc = -1;
            x = 0.05;
            y = 0.06;
            w = 0.90;
            h = 0.048;
            sizeEx = 0.025;
            colorBackground[] = {0.52, 0.34, 0.10, 1};
            text = "  SEFROU-RAMAL TAKTIKSEL ANIMASYON & WEAPON CQB STANCE PANELI ([Num 9])";
        };
    };

    class Controls {
        class LblCurrentPose: SBX_RscText {
            idc = 99801;
            x = 0.07;
            y = 0.118;
            w = 0.86;
            h = 0.036;
            sizeEx = 0.022;
            colorBackground[] = {0.12, 0.15, 0.20, 0.95};
            text = "  Aktif Durus / Animasyon: Standart Durus (Normal)";
        };

        // SOL SUTUN: TUM TAKTIKSEL & CQB DURUS LISTESI
        class LblListTitle: SBX_RscText {
            idc = -1;
            x = 0.07;
            y = 0.164;
            w = 0.52;
            h = 0.034;
            sizeEx = 0.022;
            colorBackground[] = {0.24, 0.32, 0.42, 0.95};
            text = "  1. WEAPON CQB STAND, LOW READY & TAKTIKSEL DURUSLAR";
        };
        class ListPoses: SBX_RscListBox {
            idc = 99810;
            x = 0.07;
            y = 0.204;
            w = 0.52;
            h = 0.48;
            sizeEx = 0.022;
            onLBSelChanged = "_this call fnc_tanimOnSelect;";
        };
        class LblPoseDesc: SBX_RscText {
            idc = 99815;
            x = 0.07;
            y = 0.692;
            w = 0.52;
            h = 0.054;
            style = 16;
            sizeEx = 0.020;
            colorBackground[] = {0.10, 0.12, 0.16, 0.95};
            text = "Listeden bir CQB silah durusu veya taktiksel el isareti secin.";
        };
        class BtnApplyPose: SBX_RscButton {
            idc = 99811;
            x = 0.07;
            y = 0.754;
            w = 0.255;
            h = 0.044;
            sizeEx = 0.021;
            colorBackground[] = {0.16, 0.52, 0.26, 1};
            text = "SECILI DURUSU UYGULA";
            action = "[false] call fnc_tanimApplySelected;";
        };
        class BtnApplyAndClose: SBX_RscButton {
            idc = 99812;
            x = 0.335;
            y = 0.754;
            w = 0.255;
            h = 0.044;
            sizeEx = 0.021;
            colorBackground[] = {0.14, 0.42, 0.62, 1};
            text = "UYGULA & PANELI KAPAT";
            action = "[true] call fnc_tanimApplySelected;";
        };

        // SAG SUTUN: TEK TIK HIZLI CQB & TAKIM KOMUTLARI
        class LblQuickTitle: SBX_RscText {
            idc = -1;
            x = 0.61;
            y = 0.164;
            w = 0.32;
            h = 0.034;
            sizeEx = 0.022;
            colorBackground[] = {0.46, 0.26, 0.10, 0.95};
            text = "  2. TEK TIK HIZLI WEAPON CQB KISAYOLLARI";
        };
        class BtnQuickLowReady: SBX_RscButton {
            idc = 99820;
            x = 0.61;
            y = 0.208;
            w = 0.32;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.18, 0.38, 0.48, 1};
            text = "CQB LOW READY (NAMLU ASAGI)";
            action = "[0, true] call fnc_tanimApplyIndex;";
        };
        class BtnQuickCqbStand: SBX_RscButton {
            idc = 99821;
            x = 0.61;
            y = 0.258;
            w = 0.32;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.18, 0.46, 0.32, 1};
            text = "WEAPON CQB STAND (HAZIR DURUS)";
            action = "[2, true] call fnc_tanimApplyIndex;";
        };
        class BtnQuickFrontSling: SBX_RscButton {
            idc = 99822;
            x = 0.61;
            y = 0.308;
            w = 0.32;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.48, 0.34, 0.12, 1};
            text = "TACTICAL FRONT SLING (SILAHI ON ZIRHA AS)";
            action = "[5, true] call fnc_tanimApplyIndex;";
        };
        class BtnQuickHalt: SBX_RscButton {
            idc = 99823;
            x = 0.61;
            y = 0.358;
            w = 0.155;
            h = 0.040;
            sizeEx = 0.020;
            text = "EL ISARETI: DUR";
            action = "[8, true] call fnc_tanimApplyIndex;";
        };
        class BtnQuickAdvance: SBX_RscButton {
            idc = 99824;
            x = 0.775;
            y = 0.358;
            w = 0.155;
            h = 0.040;
            sizeEx = 0.020;
            text = "EL ISARETI: ILERLE";
            action = "[9, true] call fnc_tanimApplyIndex;";
        };
        class BtnSquadCqb: SBX_RscButton {
            idc = 99825;
            x = 0.61;
            y = 0.408;
            w = 0.32;
            h = 0.042;
            sizeEx = 0.020;
            colorBackground[] = {0.22, 0.34, 0.52, 1};
            text = "TUM TIME CQB LOW-READY DURUSU VER";
            action = "[] call fnc_tanimApplyToSquadCQB;";
        };
        class BtnResetPose: SBX_RscButton {
            idc = 99826;
            x = 0.61;
            y = 0.460;
            w = 0.32;
            h = 0.046;
            sizeEx = 0.022;
            colorBackground[] = {0.64, 0.22, 0.12, 1};
            text = "DURUSU SIFIRLA (NORMALE DON)";
            action = "[] call fnc_tanimResetStance;";
        };

        class BtnCloseTanim: SBX_RscButton {
            idc = 99899;
            x = 0.61;
            y = 0.85;
            w = 0.32;
            h = 0.046;
            sizeEx = 0.023;
            colorBackground[] = {0.60, 0.15, 0.15, 1};
            text = "ANIMASYON PANELINI KAPAT [ESC]";
            action = "closeDialog 0;";
        };
    };
};
