// ============================================================================
// BLUFOR (ABD KUVVETLERI) & OPFOR OZEL KUVVETLER / VIP GOREV PANELI ([Num 8])
// IDD: 99700
// ============================================================================
class SPEC_DualOpsDialog {
    idd = 99700;
    movingEnable = 1;
    enableSimulation = 1;

    class ControlsBackground {
        class MainBG: SBX_RscText {
            idc = -1;
            x = 0.04;
            y = 0.05;
            w = 0.92;
            h = 0.90;
            colorBackground[] = {0.04, 0.05, 0.08, 0.97};
        };
        class TopHeader: SBX_RscText {
            idc = -1;
            x = 0.04;
            y = 0.05;
            w = 0.92;
            h = 0.048;
            sizeEx = 0.025;
            colorBackground[] = {0.12, 0.34, 0.56, 1};
            text = "  SEFROU-RAMAL BLUFOR (ABD) & OPFOR OZEL KUVVETLER / CATISMA & BOLGE ELE GECIRME MERKEZI ([Num 8])";
        };
    };

    class Controls {
        class LblSideStatus: SBX_RscText {
            idc = 99701;
            x = 0.06;
            y = 0.108;
            w = 0.88;
            h = 0.036;
            sizeEx = 0.023;
            colorBackground[] = {0.10, 0.14, 0.20, 0.95};
            text = "  Aktif Tarafiniz: BLUFOR (ABD Ozel Kuvvetleri)  |  Kasa: $2500";
        };

        // TARAF SECIMI (BLUFOR ABD KUVVETLERI <-> OPFOR)
        class BtnSwitchBluforKit: SBX_RscButton {
            idc = 99702;
            x = 0.06;
            y = 0.154;
            w = 0.215;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.12, 0.38, 0.68, 1};
            text = "BLUFOR (ABD SOF) OL + TECHIZAT";
            action = "['WEST', true] call fnc_specSwitchSide;";
        };
        class BtnSwitchBluforKeep: SBX_RscButton {
            idc = 99703;
            x = 0.282;
            y = 0.154;
            w = 0.215;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.16, 0.30, 0.48, 1};
            text = "BLUFOR TARAFINA GEC (ESYA KORU)";
            action = "['WEST', false] call fnc_specSwitchSide;";
        };
        class BtnSwitchOpforKit: SBX_RscButton {
            idc = 99704;
            x = 0.505;
            y = 0.154;
            w = 0.215;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.64, 0.16, 0.14, 1};
            text = "OPFOR (SOF/DIRENIS) OL + TECHIZAT";
            action = "['EAST', true] call fnc_specSwitchSide;";
        };
        class BtnSwitchOpforKeep: SBX_RscButton {
            idc = 99705;
            x = 0.725;
            y = 0.154;
            w = 0.215;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.48, 0.18, 0.14, 1};
            text = "OPFOR TARAFINA GEC (ESYA KORU)";
            action = "['EAST', false] call fnc_specSwitchSide;";
        };

        // SOL SUTUN: OZEL KUVVETLER GOREV KATALOGU
        class BtnTabBluforMissions: SBX_RscButton {
            idc = 99706;
            x = 0.06;
            y = 0.208;
            w = 0.245;
            h = 0.036;
            sizeEx = 0.021;
            colorBackground[] = {0.14, 0.42, 0.68, 1};
            text = "BLUFOR (ABD SOF) GOREVLERI";
            action = "SPEC_SelectedSideTab = 'BLUFOR'; [] call fnc_specRefreshDialog;";
        };
        class BtnTabOpforMissions: SBX_RscButton {
            idc = 99707;
            x = 0.315;
            y = 0.208;
            w = 0.245;
            h = 0.036;
            sizeEx = 0.021;
            colorBackground[] = {0.62, 0.18, 0.14, 1};
            text = "OPFOR OZEL KUVVET GOREVLERI";
            action = "SPEC_SelectedSideTab = 'OPFOR'; [] call fnc_specRefreshDialog;";
        };
        class ListSpecMissions: SBX_RscListBox {
            idc = 99710;
            x = 0.06;
            y = 0.252;
            w = 0.50;
            h = 0.47;
            sizeEx = 0.022;
        };

        class BtnLaunchSpecAuto: SBX_RscButton {
            idc = 99711;
            x = 0.06;
            y = 0.732;
            w = 0.245;
            h = 0.044;
            sizeEx = 0.021;
            colorBackground[] = {0.16, 0.52, 0.28, 1};
            text = "SECILI OZEL GOREVI BASLAT (MESKUN MAHAL)";
            action = "[false] call fnc_specStartSelected;";
        };
        class BtnLaunchSpecMap: SBX_RscButton {
            idc = 99712;
            x = 0.315;
            y = 0.732;
            w = 0.245;
            h = 0.044;
            sizeEx = 0.021;
            colorBackground[] = {0.55, 0.30, 0.10, 1};
            text = "HARITADAN BOLGE SEC & GOREV BASLAT";
            action = "[true] call fnc_specStartSelected;";
        };

        // SAG SUTUN: AKTIF GOREVLER & HIZLI TAKIM DESTEGI
        class LblActiveSpec: SBX_RscText {
            idc = -1;
            x = 0.58;
            y = 0.208;
            w = 0.36;
            h = 0.036;
            sizeEx = 0.022;
            colorBackground[] = {0.22, 0.26, 0.34, 0.95};
            text = "  AKTIF OZEL KUVVETLER & VIP OPERASYONLARI";
        };
        class ListActiveSpec: SBX_RscListBox {
            idc = 99720;
            x = 0.58;
            y = 0.252;
            w = 0.36;
            h = 0.32;
            sizeEx = 0.022;
        };
        class LblSpecTip: SBX_RscText {
            idc = -1;
            x = 0.58;
            y = 0.582;
            w = 0.36;
            h = 0.19;
            style = 16;
            sizeEx = 0.020;
            colorBackground[] = {0.10, 0.12, 0.16, 0.92};
            text = "BILGI: Ustteki butonlarla tek tikla BLUFOR (ABD Ozel Kuvvetleri) veya OPFOR tarafina gecebilirsiniz. Meskun mahal catisma bolgesi ele gecirme, ileri karakol baskini, konvoy pususu ve sabotaj operasyonlari secilen tarafa gore baslatilir.";
        };

        class BtnCloseSpec: SBX_RscButton {
            idc = 99799;
            x = 0.58;
            y = 0.85;
            w = 0.36;
            h = 0.046;
            sizeEx = 0.023;
            colorBackground[] = {0.60, 0.15, 0.15, 1};
            text = "OZEL KUVVETLER PANELINI KAPAT [ESC]";
            action = "closeDialog 0;";
        };
    };
};
