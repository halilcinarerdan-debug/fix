// ============================================================================
// MORAL SISTEMI, SIVIL EV BOMBALAMA, CANLI BOMBA, CIA SILAH TICARETI & BLUFOR US ELE GECIRME ([Num 5])
// IDD: 99100
// ============================================================================
class OPS_MainDialog {
    idd = 99100;
    movingEnable = 1;
    enableSimulation = 1;

    class ControlsBackground {
        class MainBG: SBX_RscText {
            idc = -1;
            x = 0.03;
            y = 0.04;
            w = 0.94;
            h = 0.92;
            colorBackground[] = {0.05, 0.05, 0.07, 0.97};
        };
        class TopHeader: SBX_RscText {
            idc = -1;
            x = 0.03;
            y = 0.04;
            w = 0.94;
            h = 0.046;
            sizeEx = 0.026;
            colorBackground[] = {0.48, 0.14, 0.14, 1};
            text = "  SEFROU-RAMAL STRATEJIK OPERASYON PANELI ([Num 5])  |  MORAL - EV BOMBALAMA - CANLI BOMBA - CIA - BLUFOR US";
        };
    };

    class Controls {
        class LblGlobalStatus: SBX_RscText {
            idc = 99101;
            x = 0.05;
            y = 0.096;
            w = 0.90;
            h = 0.036;
            sizeEx = 0.024;
            colorBackground[] = {0.12, 0.14, 0.18, 0.95};
            text = "  Kasa: $2500  |  Sivil Morali: %50 (Dengeli)  |  Sivillere uyusturucu satmak morali yukseltir, ev bombalamak dusurur!";
        };

        // SUTUN 1 (SOL)
        class LblCol1: SBX_RscText {
            idc = -1;
            x = 0.05;
            y = 0.144;
            w = 0.29;
            h = 0.034;
            sizeEx = 0.023;
            colorBackground[] = {0.52, 0.22, 0.08, 0.95};
            text = "  1. SIVIL EV BOMBALAMA & MORAL";
        };
        class LblMoraleBar: SBX_RscText {
            idc = 99110;
            x = 0.05;
            y = 0.184;
            w = 0.29;
            h = 0.036;
            sizeEx = 0.022;
            colorBackground[] = {0.16, 0.26, 0.16, 0.95};
            text = "  SIVIL MORALI: %50  [NOTR]";
        };
        class ListCivHouses: SBX_RscListBox {
            idc = 99111;
            x = 0.05;
            y = 0.226;
            w = 0.29;
            h = 0.25;
            sizeEx = 0.023;
        };
        class BtnScanHouses: SBX_RscButton {
            idc = 99112;
            x = 0.05;
            y = 0.484;
            w = 0.29;
            h = 0.036;
            sizeEx = 0.021;
            colorBackground[] = {0.20, 0.30, 0.45, 1};
            text = "SIVIL EVLERINI TARA / HARITADA ISARETLE";
            action = "[] call fnc_opsScanCivilianHouses;";
        };
        class BtnBombSelectedHouse: SBX_RscButton {
            idc = 99113;
            x = 0.05;
            y = 0.526;
            w = 0.29;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.72, 0.14, 0.10, 1};
            text = "SECILI SIVIL EVINI BOMBALA (-%15 MORAL)";
            action = "[] call fnc_opsBombSelectedHouse;";
        };
        class BtnBombMapHouse: SBX_RscButton {
            idc = 99114;
            x = 0.05;
            y = 0.574;
            w = 0.29;
            h = 0.040;
            sizeEx = 0.021;
            colorBackground[] = {0.58, 0.18, 0.12, 1};
            text = "HARITADAN SIVIL EVI SEC & BOMBALA";
            action = "closeDialog 0; ['BOMB_HOUSE'] call fnc_opsSelectMapTarget;";
        };

        class LblSuicideTitle: SBX_RscText {
            idc = -1;
            x = 0.05;
            y = 0.626;
            w = 0.29;
            h = 0.034;
            sizeEx = 0.023;
            colorBackground[] = {0.48, 0.10, 0.18, 0.95};
            text = "  2. CANLI BOMBA (PBIED) YETISTIRME";
        };
        class ListBomberTypes: SBX_RscListBox {
            idc = 99120;
            x = 0.05;
            y = 0.666;
            w = 0.29;
            h = 0.13;
            sizeEx = 0.023;
        };
        class BtnTrainBomber: SBX_RscButton {
            idc = 99121;
            x = 0.05;
            y = 0.804;
            w = 0.29;
            h = 0.040;
            sizeEx = 0.021;
            colorBackground[] = {0.68, 0.12, 0.16, 1};
            text = "CANLI BOMBA YETISTIR & EKIBE KAT";
            action = "[] call fnc_opsTrainSuicideBomber;";
        };
        class BtnSendBomberMap: SBX_RscButton {
            idc = 99122;
            x = 0.05;
            y = 0.850;
            w = 0.29;
            h = 0.040;
            sizeEx = 0.021;
            colorBackground[] = {0.82, 0.10, 0.10, 1};
            text = "CANLI BOMBAYI HARITA HEDEFINE YOLLA!";
            action = "closeDialog 0; ['SEND_BOMBER'] call fnc_opsSelectMapTarget;";
        };

        // SUTUN 2 (ORTA)
        class LblCol2: SBX_RscText {
            idc = -1;
            x = 0.355;
            y = 0.144;
            w = 0.29;
            h = 0.034;
            sizeEx = 0.023;
            colorBackground[] = {0.16, 0.34, 0.48, 0.95};
            text = "  3. CIA GIZLI SILAH TICARETI GOREVI";
        };
        class LblCiaMissionInfo: SBX_RscText {
            idc = 99130;
            x = 0.355;
            y = 0.184;
            w = 0.29;
            h = 0.040;
            sizeEx = 0.022;
            colorBackground[] = {0.10, 0.16, 0.24, 0.95};
            text = "  CIA Durumu: Bulusma Noktasi Hazir";
        };
        class BtnStartCiaMission: SBX_RscButton {
            idc = 99131;
            x = 0.355;
            y = 0.232;
            w = 0.29;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.14, 0.45, 0.62, 1};
            text = "CIA SILAH TICARETI GOREVINI BASLAT";
            action = "[] call fnc_opsStartCiaTradeMission;";
        };
        class ListCiaCatalog: SBX_RscListBox {
            idc = 99132;
            x = 0.355;
            y = 0.282;
            w = 0.29;
            h = 0.33;
            sizeEx = 0.023;
        };
        class BtnBuyCiaPack: SBX_RscButton {
            idc = 99133;
            x = 0.355;
            y = 0.622;
            w = 0.29;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.18, 0.50, 0.32, 1};
            text = "CIA'DAN SECILI SILAH KASASINI SATIN AL";
            action = "[] call fnc_opsBuyCiaPackage;";
        };
        class BtnSellDrugsToCia: SBX_RscButton {
            idc = 99134;
            x = 0.355;
            y = 0.672;
            w = 0.29;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.42, 0.34, 0.12, 1};
            text = "CIA AJANINA TOPLU UYUSTURUCU SAT (2x)";
            action = "[] call fnc_opsSellDrugsToCia;";
        };

        // SUTUN 3 (SAG)
        class LblCol3: SBX_RscText {
            idc = -1;
            x = 0.66;
            y = 0.144;
            w = 0.29;
            h = 0.034;
            sizeEx = 0.023;
            colorBackground[] = {0.14, 0.28, 0.58, 0.95};
            text = "  4. BLUFOR ABD MESKUN MAHAL ELE GECIR";
        };
        class LblBluforStatus: SBX_RscText {
            idc = 99140;
            x = 0.66;
            y = 0.184;
            w = 0.29;
            h = 0.040;
            sizeEx = 0.022;
            colorBackground[] = {0.10, 0.14, 0.24, 0.95};
            text = "  Hedef Us: Secim Bekleniyor";
        };
        class ListBluforZones: SBX_RscListBox {
            idc = 99141;
            x = 0.66;
            y = 0.232;
            w = 0.29;
            h = 0.38;
            sizeEx = 0.023;
        };
        class BtnLaunchBluforCapture: SBX_RscButton {
            idc = 99142;
            x = 0.66;
            y = 0.622;
            w = 0.29;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.16, 0.36, 0.72, 1};
            text = "MESKUN MAHAL ABD BOLGESINI BASLAT";
            action = "[] call fnc_opsStartBluforCapture;";
        };
        class BtnLaunchBluforCustomMap: SBX_RscButton {
            idc = 99143;
            x = 0.66;
            y = 0.672;
            w = 0.29;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.22, 0.32, 0.52, 1};
            text = "HARITADAN KASABA/KOY SEC & ELE GECIR";
            action = "closeDialog 0; ['BLUFOR_BASE'] call fnc_opsSelectMapTarget;";
        };
        class BtnCallReinforceToZone: SBX_RscButton {
            idc = 99144;
            x = 0.66;
            y = 0.722;
            w = 0.29;
            h = 0.040;
            sizeEx = 0.021;
            colorBackground[] = {0.42, 0.22, 0.14, 1};
            text = "BOLGEYE 6 SAHARA MILIS DESTEGI CAGIR";
            action = "[] call fnc_opsCallMilitiaAssault;";
        };

        class BtnSaveOps: SBX_RscButton {
            idc = 99190;
            x = 0.355;
            y = 0.850;
            w = 0.29;
            h = 0.044;
            sizeEx = 0.023;
            colorBackground[] = {0.14, 0.42, 0.58, 1};
            text = "TUM ILERLEMEYI SIMDI KAYDET (SAVE)";
            action = "[false] call fnc_saveAllProgress;";
        };
        class BtnCloseOps: SBX_RscButton {
            idc = 99199;
            x = 0.66;
            y = 0.850;
            w = 0.29;
            h = 0.044;
            sizeEx = 0.023;
            colorBackground[] = {0.60, 0.15, 0.15, 1};
            text = "MENUYU KAPAT [ESC]";
            action = "closeDialog 0;";
        };
    };
};
