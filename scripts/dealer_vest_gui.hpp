// ============================================================================
// CANLI BOMBA YELEGI & SIVIL BULUSMALI UYUSTURUCU TICARETI PANELI ([Num 7])
// IDD: 99500
// ============================================================================
class DLV_TradeAndVestDialog {
    idd = 99500;
    movingEnable = 1;
    enableSimulation = 1;

    class ControlsBackground {
        class MainBG: SBX_RscText {
            idc = -1;
            x = 0.05;
            y = 0.06;
            w = 0.90;
            h = 0.88;
            colorBackground[] = {0.06, 0.05, 0.06, 0.96};
        };
        class TopHeader: SBX_RscText {
            idc = -1;
            x = 0.05;
            y = 0.06;
            w = 0.90;
            h = 0.048;
            sizeEx = 0.026;
            colorBackground[] = {0.58, 0.14, 0.16, 1};
            text = "  SEFROU-RAMAL [Num 7]  |  CANLI BOMBA YELEGI (PBIED) & SIVIL BULUSMALI TICARET";
        };
    };

    class Controls {
        class LblTopStatus: SBX_RscText {
            idc = 99501;
            x = 0.07;
            y = 0.118;
            w = 0.86;
            h = 0.038;
            sizeEx = 0.024;
            colorBackground[] = {0.13, 0.10, 0.12, 0.95};
            text = "  Nakit: $2500 | Yelek Durumu: PASIF | Stok: 0 Esrar, 0 Eroin, 0 Kokain";
        };

        class LblVestHeader: SBX_RscText {
            idc = -1;
            x = 0.07;
            y = 0.168;
            w = 0.42;
            h = 0.034;
            sizeEx = 0.023;
            colorBackground[] = {0.65, 0.12, 0.12, 0.95};
            text = "  1. CANLI BOMBA YELEGI (PBIED) HAZIRLIK & PATLATMA";
        };
        class LblVestInfo: SBX_RscText {
            idc = 99510;
            x = 0.07;
            y = 0.208;
            w = 0.42;
            h = 0.11;
            style = 16;
            sizeEx = 0.023;
            colorBackground[] = {0.12, 0.08, 0.08, 0.92};
            text = "Uzerinize patlayici yelek kusanin, pimini cekin (geri sayim veya aninda tetik) ve belirlenen noktada patlatin. Patlama sonrasi ussunuzde yeniden dogarsiniz.";
        };
        class BtnEquipSmallVest: SBX_RscButton {
            idc = 99511;
            x = 0.07;
            y = 0.328;
            w = 0.42;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.50, 0.25, 0.08, 1};
            text = "STANDART BOMBA YELEGI KUSAN ($300 - 15m Etki)";
            action = "['LIGHT', 300] call fnc_dlvEquipSuicideVest;";
        };
        class BtnEquipHeavyVest: SBX_RscButton {
            idc = 99512;
            x = 0.07;
            y = 0.378;
            w = 0.42;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.62, 0.16, 0.10, 1};
            text = "AGIR C4 / HAVA BOMBA YELEGI KUSAN ($750 - 35m)";
            action = "['HEAVY', 750] call fnc_dlvEquipSuicideVest;";
        };
        class BtnArmTimer5s: SBX_RscButton {
            idc = 99513;
            x = 0.07;
            y = 0.432;
            w = 0.42;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.72, 0.35, 0.05, 1};
            text = "PIMI CEK: 5 SANIYE GERI SAYIMLI PATLAT";
            action = "[5] call fnc_dlvTriggerCountdown;";
        };
        class BtnDetonateNow: SBX_RscButton {
            idc = 99514;
            x = 0.07;
            y = 0.484;
            w = 0.42;
            h = 0.054;
            sizeEx = 0.022;
            colorBackground[] = {0.85, 0.08, 0.08, 1};
            text = ">>> KENDINI SIMDI PATLAT (ANINDA DETONASYON) <<<";
            action = "[] call fnc_dlvDetonateNow;";
        };
        class BtnDisarmVest: SBX_RscButton {
            idc = 99515;
            x = 0.07;
            y = 0.548;
            w = 0.42;
            h = 0.038;
            sizeEx = 0.021;
            colorBackground[] = {0.22, 0.32, 0.26, 1};
            text = "YELEGI CIKAR / DEVRE DISI BIRAK";
            action = "[] call fnc_dlvRemoveVest;";
        };

        class LblQuickStash: SBX_RscText {
            idc = -1;
            x = 0.07;
            y = 0.600;
            w = 0.42;
            h = 0.034;
            sizeEx = 0.023;
            colorBackground[] = {0.18, 0.38, 0.22, 0.95};
            text = "  2. HIZLI MAL TEDARIGI (BULUSMA ONCESI STOK)";
        };
        class BtnBuyStashPack: SBX_RscButton {
            idc = 99516;
            x = 0.07;
            y = 0.642;
            w = 0.42;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.16, 0.46, 0.24, 1};
            text = "Toptancidan Karisik Mal Al ($600 -> +3 Esrar, +2 Eroin, +1 Kokain)";
            action = "[] call fnc_dlvBuyWholesalePack;";
        };
        class BtnOpenCartelF3: SBX_RscButton {
            idc = 99517;
            x = 0.07;
            y = 0.692;
            w = 0.42;
            h = 0.038;
            sizeEx = 0.021;
            colorBackground[] = {0.20, 0.30, 0.42, 1};
            text = "Tarla Ekim & Hasat Paneline Gec ([Num 3])";
            action = "closeDialog 0; [] call fnc_crtOpenDialog;";
        };

        class LblMeetupHeader: SBX_RscText {
            idc = -1;
            x = 0.51;
            y = 0.168;
            w = 0.42;
            h = 0.034;
            sizeEx = 0.023;
            colorBackground[] = {0.14, 0.44, 0.26, 0.95};
            text = "  3. SIVIL MUSTERILERLE BULUSMA & TICARET";
        };
        class ListMeetups: SBX_RscListBox {
            idc = 99530;
            x = 0.51;
            y = 0.208;
            w = 0.42;
            h = 0.31;
            sizeEx = 0.023;
        };
        class BtnCreateMeetup: SBX_RscButton {
            idc = 99531;
            x = 0.51;
            y = 0.528;
            w = 0.42;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.16, 0.52, 0.28, 1};
            text = "+ YENI SIVIL BULUSMA NOKTASI OLUSTUR (HARITA & GPS)";
            action = "[] call fnc_dlvRequestCivilianMeetup;";
        };
        class BtnCancelMeetup: SBX_RscButton {
            idc = 99532;
            x = 0.51;
            y = 0.578;
            w = 0.42;
            h = 0.038;
            sizeEx = 0.021;
            colorBackground[] = {0.32, 0.28, 0.22, 1};
            text = "Secili Bulusmayi Iptal Et / Listeyi Yenile";
            action = "[] call fnc_dlvCancelSelectedMeetup;";
        };
        class LblTradeTip: SBX_RscText {
            idc = 99533;
            x = 0.51;
            y = 0.626;
            w = 0.42;
            h = 0.14;
            style = 16;
            sizeEx = 0.022;
            colorBackground[] = {0.10, 0.16, 0.12, 0.92};
            text = "NASIL CALISIR? Bulusma olusturdugunuzda kasabada bir sivil alici belirir ve pusulanizda GPS rotasi cizilir. Alicinin yanina gidip tekerlek menusunden [Siville Bulus & Uyusturucu Ticareti Yap] secin (1.6x yuksek fiyat + Sivil Morali kazandirir).";
        };

        class BtnCloseDlv: SBX_RscButton {
            idc = 99599;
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
