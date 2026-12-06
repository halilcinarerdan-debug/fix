// ============================================================================
// KENEVIR / UYUSTURUCU YETISTIRME, SIVILLERE SATIS & SAHARA MILIS MENUSU ([Num 3])
// IDD: 98800
// ============================================================================
class CRT_CartelDialog {
    idd = 98800;
    movingEnable = 1;
    enableSimulation = 1;

    class ControlsBackground {
        class MainBG: SBX_RscText {
            idc = -1;
            x = 0.05;
            y = 0.06;
            w = 0.90;
            h = 0.88;
            colorBackground[] = {0.04, 0.07, 0.05, 0.96};
        };
        class TopHeader: SBX_RscText {
            idc = -1;
            x = 0.05;
            y = 0.06;
            w = 0.90;
            h = 0.048;
            sizeEx = 0.026;
            colorBackground[] = {0.12, 0.42, 0.18, 1};
            text = "  SEFROU-RAMAL YERALTI EKONOMISI [Num 3]  |  KENEVIR - SIVILE SATIS - SAHARA MILIS";
        };
    };

    class Controls {
        class LblWalletStatus: SBX_RscText {
            idc = 98801;
            x = 0.07;
            y = 0.118;
            w = 0.86;
            h = 0.038;
            sizeEx = 0.024;
            colorBackground[] = {0.08, 0.14, 0.10, 0.95};
            text = "  Bakiye: $2500 | Ham: 0 Kenevir, 0 Afyon, 0 Koka | Islenmis: 0 Esrar, 0 Eroin, 0 Kokain";
        };

        class LblFarming: SBX_RscText {
            idc = -1;
            x = 0.07;
            y = 0.168;
            w = 0.42;
            h = 0.034;
            sizeEx = 0.024;
            colorBackground[] = {0.14, 0.36, 0.18, 0.95};
            text = "  1. KENEVIR & UYUSTURUCU YETISTIRME (EKIM)";
        };
        class BtnPlantCanna: SBX_RscButton {
            idc = 98810;
            x = 0.07;
            y = 0.210;
            w = 0.42;
            h = 0.040;
            sizeEx = 0.022;
            colorBackground[] = {0.16, 0.48, 0.22, 1};
            text = "KENEVIR TOHUMU EK ($200) - [Bulundugun Yere]";
            action = "['CANNA', 200] call fnc_crtBuyAndPlant;";
        };
        class BtnPlantOpium: SBX_RscButton {
            idc = 98811;
            x = 0.07;
            y = 0.258;
            w = 0.42;
            h = 0.040;
            sizeEx = 0.022;
            colorBackground[] = {0.22, 0.42, 0.18, 1};
            text = "AFYON / HASHAS EK ($400) - [Yuksek Kazanc]";
            action = "['OPIUM', 400] call fnc_crtBuyAndPlant;";
        };
        class BtnPlantCoca: SBX_RscButton {
            idc = 98812;
            x = 0.07;
            y = 0.306;
            w = 0.42;
            h = 0.040;
            sizeEx = 0.022;
            colorBackground[] = {0.18, 0.38, 0.28, 1};
            text = "KOKA YAPRAGI EK ($600) - [En Yuksek Kazanc]";
            action = "['COCA', 600] call fnc_crtBuyAndPlant;";
        };
        class BtnBuyFertilizer: SBX_RscButton {
            idc = 98813;
            x = 0.07;
            y = 0.354;
            w = 0.42;
            h = 0.038;
            sizeEx = 0.022;
            colorBackground[] = {0.35, 0.30, 0.10, 1};
            text = "GUBRE & SU SATIN AL ($150) - [Tarlayi Hizlandir]";
            action = "[] call fnc_crtUseFertilizer;";
        };

        class LblProcessing: SBX_RscText {
            idc = -1;
            x = 0.07;
            y = 0.406;
            w = 0.42;
            h = 0.034;
            sizeEx = 0.024;
            colorBackground[] = {0.25, 0.28, 0.12, 0.95};
            text = "  2. HAM MAHSULU ISLE & PAKETLE (2.5x DEGER)";
        };
        class BtnProcWeed: SBX_RscButton {
            idc = 98820;
            x = 0.07;
            y = 0.448;
            w = 0.42;
            h = 0.038;
            sizeEx = 0.022;
            colorBackground[] = {0.20, 0.45, 0.25, 1};
            text = "HAM KENEVIR ISLE -> PAKET ESRAR YAP";
            action = "['WEED'] call fnc_crtProcessDrug;";
        };
        class BtnProcHeroin: SBX_RscButton {
            idc = 98821;
            x = 0.07;
            y = 0.494;
            w = 0.42;
            h = 0.038;
            sizeEx = 0.022;
            colorBackground[] = {0.35, 0.35, 0.15, 1};
            text = "HAM AFYON ISLE -> SAF EROIN PAKETI YAP";
            action = "['HEROIN'] call fnc_crtProcessDrug;";
        };
        class BtnProcCoke: SBX_RscButton {
            idc = 98822;
            x = 0.07;
            y = 0.540;
            w = 0.42;
            h = 0.038;
            sizeEx = 0.022;
            colorBackground[] = {0.20, 0.38, 0.45, 1};
            text = "KOKA YAPRAGI ISLE -> KOKAIN PAKETI YAP";
            action = "['COKE'] call fnc_crtProcessDrug;";
        };

        class LblSelling: SBX_RscText {
            idc = -1;
            x = 0.07;
            y = 0.592;
            w = 0.42;
            h = 0.034;
            sizeEx = 0.024;
            colorBackground[] = {0.52, 0.28, 0.08, 0.95};
            text = "  3. SIVILLERE UYUSTURUCU SAT";
        };
        class BtnSellNearestCiv: SBX_RscButton {
            idc = 98825;
            x = 0.07;
            y = 0.634;
            w = 0.42;
            h = 0.042;
            sizeEx = 0.022;
            colorBackground[] = {0.65, 0.35, 0.08, 1};
            text = "YAKINDAKI SIVILE TUM URUNLERI SAT (NAKIT AL)";
            action = "[] call fnc_crtSellToNearbyCivilian;";
        };
        class BtnSpawnCivBuyers: SBX_RscButton {
            idc = 98826;
            x = 0.07;
            y = 0.684;
            w = 0.42;
            h = 0.038;
            sizeEx = 0.022;
            colorBackground[] = {0.25, 0.32, 0.45, 1};
            text = "+ BOLGEYE SIVIL MUSTERI CAGIR (KASABA/SOKAK)";
            action = "[] call fnc_crtSpawnCivilianClients;";
        };

        class LblMercStore: SBX_RscText {
            idc = -1;
            x = 0.51;
            y = 0.168;
            w = 0.42;
            h = 0.034;
            sizeEx = 0.024;
            colorBackground[] = {0.55, 0.14, 0.14, 0.95};
            text = "  4. SAHARA MILIS & GERILLA BIRLIKLERI SATIN AL";
        };
        class ListMercPackages: SBX_RscListBox {
            idc = 98830;
            x = 0.51;
            y = 0.210;
            w = 0.42;
            h = 0.41;
            sizeEx = 0.024;
        };
        class BtnBuyMerc: SBX_RscButton {
            idc = 98831;
            x = 0.51;
            y = 0.630;
            w = 0.42;
            h = 0.044;
            sizeEx = 0.022;
            colorBackground[] = {0.68, 0.15, 0.15, 1};
            text = "SECILI SAHARA MILIS / ARAC PAKETINI SATIN AL";
            action = "[] call fnc_crtPurchaseSelectedMerc;";
        };
        class BtnSaveNow: SBX_RscButton {
            idc = 98832;
            x = 0.51;
            y = 0.682;
            w = 0.42;
            h = 0.040;
            sizeEx = 0.022;
            colorBackground[] = {0.14, 0.42, 0.58, 1};
            text = "TUM ILERLEMEYI SIMDI KAYDET (KALICI SAVE)";
            action = "[false] call fnc_saveAllProgress;";
        };

        class BtnCloseCartel: SBX_RscButton {
            idc = 98899;
            x = 0.51;
            y = 0.85;
            w = 0.42;
            h = 0.046;
            sizeEx = 0.024;
            colorBackground[] = {0.60, 0.15, 0.15, 1};
            text = "MENUYU KAPAT [ESC]";
            action = "closeDialog 0;";
        };
    };
};
