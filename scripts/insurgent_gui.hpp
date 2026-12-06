// ============================================================================
// GELISMIS GERILLA / ORGUT KOMUTA & SIVIL YAPTIRIM / ASAYIS MENUSU ([Num 4])
// IDD: 98900
// ============================================================================
class INS_CommandDialog {
    idd = 98900;
    movingEnable = 1;
    enableSimulation = 1;

    class ControlsBackground {
        class MainBG: SBX_RscText {
            idc = -1;
            x = 0.05;
            y = 0.06;
            w = 0.90;
            h = 0.88;
            colorBackground[] = {0.07, 0.05, 0.04, 0.96};
        };
        class TopHeader: SBX_RscText {
            idc = -1;
            x = 0.05;
            y = 0.06;
            w = 0.90;
            h = 0.048;
            sizeEx = 0.026;
            colorBackground[] = {0.48, 0.24, 0.08, 1};
            text = "  SEFROU-RAMAL GERILLA / ORGUT KOMUTA [Num 4]  |  BOLGE KONTROLU - YAPTIRIM - PUSU";
        };
    };

    class Controls {
        class LblInsStatus: SBX_RscText {
            idc = 98901;
            x = 0.07;
            y = 0.118;
            w = 0.86;
            h = 0.038;
            sizeEx = 0.024;
            colorBackground[] = {0.14, 0.10, 0.08, 0.95};
            text = "  Bolge Kontrolu & Orgut Kasasi: $2500  |  Yakin Sivil Durumu: Hazir";
        };

        class LblCivSanctions: SBX_RscText {
            idc = -1;
            x = 0.07;
            y = 0.168;
            w = 0.42;
            h = 0.034;
            sizeEx = 0.024;
            colorBackground[] = {0.55, 0.22, 0.08, 0.95};
            text = "  1. SIVIL ASAYIS & YAPTIRIM UYGULAMALARI";
        };
        class ListNearbyCivs: SBX_RscListBox {
            idc = 98910;
            x = 0.07;
            y = 0.210;
            w = 0.42;
            h = 0.22;
            sizeEx = 0.024;
        };
        class BtnRefreshCivs: SBX_RscButton {
            idc = 98911;
            x = 0.07;
            y = 0.438;
            w = 0.42;
            h = 0.034;
            sizeEx = 0.022;
            colorBackground[] = {0.22, 0.28, 0.35, 1};
            text = "YAKINDAKI SIVILLERI TARA / LISTEYI YENILE (50m)";
            action = "[] call fnc_insRefreshCivList;";
        };

        class BtnSanctionTax: SBX_RscButton {
            idc = 98912;
            x = 0.07;
            y = 0.480;
            w = 0.42;
            h = 0.038;
            sizeEx = 0.021;
            colorBackground[] = {0.18, 0.45, 0.22, 1};
            text = "1) HARAC / VERGI (ZEKAT-USUR) TAHSIL ET (+$350)";
            action = "['TAX'] call fnc_insApplyCivilianSanction;";
        };
        class BtnSanctionKneel: SBX_RscButton {
            idc = 98913;
            x = 0.07;
            y = 0.524;
            w = 0.42;
            h = 0.038;
            sizeEx = 0.021;
            colorBackground[] = {0.48, 0.36, 0.10, 1};
            text = "2) MEYDANDA DIZ COKTUR & GOZALTINA AL (KELEPCE)";
            action = "['DETAIN'] call fnc_insApplyCivilianSanction;";
        };
        class BtnSanctionStockade: SBX_RscButton {
            idc = 98914;
            x = 0.07;
            y = 0.568;
            w = 0.42;
            h = 0.038;
            sizeEx = 0.021;
            colorBackground[] = {0.52, 0.28, 0.10, 1};
            text = "3) SOKAK ORTASINDA TESHIR ET & UYARI VER (IBRET)";
            action = "['SHAME'] call fnc_insApplyCivilianSanction;";
        };
        class BtnSanctionExile: SBX_RscButton {
            idc = 98915;
            x = 0.07;
            y = 0.612;
            w = 0.42;
            h = 0.038;
            sizeEx = 0.021;
            colorBackground[] = {0.38, 0.22, 0.42, 1};
            text = "4) KOYDEN / BOLGEDEN SURGUN ET (SINIR DISI)";
            action = "['EXILE'] call fnc_insApplyCivilianSanction;";
        };
        class BtnSanctionLash: SBX_RscButton {
            idc = 98916;
            x = 0.07;
            y = 0.656;
            w = 0.42;
            h = 0.038;
            sizeEx = 0.021;
            colorBackground[] = {0.60, 0.18, 0.12, 1};
            text = "5) MEYDAN CEZASI / KIRBAC & DAYAK UYGULA (RP)";
            action = "['PUNISH_BEAT'] call fnc_insApplyCivilianSanction;";
        };
        class BtnSanctionExecute: SBX_RscButton {
            idc = 98917;
            x = 0.07;
            y = 0.700;
            w = 0.42;
            h = 0.040;
            sizeEx = 0.021;
            colorBackground[] = {0.72, 0.10, 0.10, 1};
            text = "6) AJANLIK / IHANET INFAZI (MEYDANDA KURSUNA DIZ)";
            action = "['EXECUTE'] call fnc_insApplyCivilianSanction;";
        };

        class LblOps: SBX_RscText {
            idc = -1;
            x = 0.51;
            y = 0.168;
            w = 0.42;
            h = 0.034;
            sizeEx = 0.024;
            colorBackground[] = {0.35, 0.18, 0.12, 0.95};
            text = "  2. GERILLA PUSU, YOL KONTROLU & TAKTIKLER";
        };
        class BtnCheckpoint: SBX_RscButton {
            idc = 98920;
            x = 0.51;
            y = 0.212;
            w = 0.42;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.42, 0.28, 0.12, 1};
            text = "YOL KONTROL NOKTASI KUR (BARIKAT + 4 TURA MILIS)";
            action = "['CHECKPOINT'] call fnc_insTriggerTacticalOp;";
        };
        class BtnPlantIed: SBX_RscButton {
            idc = 98921;
            x = 0.51;
            y = 0.262;
            w = 0.42;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.62, 0.22, 0.10, 1};
            text = "YOLA UZAKTAN KUMANDALI EYP (IED) DOSE + PATLAT";
            action = "['IED_PLANT'] call fnc_insTriggerTacticalOp;";
        };
        class BtnDetonateIed: SBX_RscButton {
            idc = 98922;
            x = 0.51;
            y = 0.312;
            w = 0.42;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.75, 0.12, 0.12, 1};
            text = "DOSELI TUM EYP'LERI ANINDA PATLAT! [DETONATE]";
            action = "['IED_DETONATE'] call fnc_insTriggerTacticalOp;";
        };
        class BtnMortarHarass: SBX_RscButton {
            idc = 98923;
            x = 0.51;
            y = 0.362;
            w = 0.42;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.50, 0.25, 0.10, 1};
            text = "HARITADAN SECILEN HEDEFE GERILLA HAVAN TACIZI";
            action = "closeDialog 0; ['MORTAR'] call fnc_cltSelectMapTarget;";
        };
        class BtnSuicideVBIED: SBX_RscButton {
            idc = 98924;
            x = 0.51;
            y = 0.412;
            w = 0.42;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.55, 0.15, 0.18, 1};
            text = "BOMBA YUKLU PIKAP (VBIED) HAZIRLA (BULUNDUGUN YER)";
            action = "['VBIED_SPAWN'] call fnc_insTriggerTacticalOp;";
        };
        class BtnRallyCivs: SBX_RscButton {
            idc = 98925;
            x = 0.51;
            y = 0.462;
            w = 0.42;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.18, 0.38, 0.28, 1};
            text = "MEYDANA SIVIL KALABALIK TOPLA (YARGILAMA / TOPLANTI)";
            action = "['GATHER_CROWD'] call fnc_insTriggerTacticalOp;";
        };
        class BtnBroadcastFatwa: SBX_RscButton {
            idc = 98926;
            x = 0.51;
            y = 0.512;
            w = 0.42;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.22, 0.32, 0.48, 1};
            text = "HOPARLOR / TELSIZDEN SOKAGA CIKMA YASAGI ILAN ET";
            action = "['CURFEW_ANNOUNCE'] call fnc_insTriggerTacticalOp;";
        };
        class BtnSaveIns: SBX_RscButton {
            idc = 98927;
            x = 0.51;
            y = 0.568;
            w = 0.42;
            h = 0.042;
            sizeEx = 0.022;
            colorBackground[] = {0.14, 0.42, 0.58, 1};
            text = "TUM ILERLEMEYI SIMDI KAYDET (KALICI SAVE)";
            action = "[false] call fnc_saveAllProgress;";
        };

        class BtnCloseIns: SBX_RscButton {
            idc = 98999;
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
