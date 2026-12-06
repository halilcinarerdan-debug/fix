// ============================================================================
// DETAYLI TAKIM & GRUP KOMUTA MENUSU ([Num 7]) - IDD: 99710 (v53)
// ============================================================================
class SQCMD_CommandDialog {
    idd = 99710;
    movingEnable = 1;
    enableSimulation = 1;

    class ControlsBackground {
        class MainBG: SBX_RscText {
            idc = -1;
            x = 0.04;
            y = 0.05;
            w = 0.92;
            h = 0.90;
            colorBackground[] = {0.05, 0.07, 0.09, 0.97};
        };
        class TopHeader: SBX_RscText {
            idc = -1;
            x = 0.04;
            y = 0.05;
            w = 0.92;
            h = 0.048;
            sizeEx = 0.025;
            colorBackground[] = {0.12, 0.36, 0.56, 1};
            text = "  SEFROU-RAMAL GELISMIS TAKIM & MANGA KOMUTA MERKEZI ([Num 7])";
        };
    };

    class Controls {
        class LblStatus: SBX_RscText {
            idc = 99701;
            x = 0.06;
            y = 0.108;
            w = 0.88;
            h = 0.036;
            sizeEx = 0.022;
            colorBackground[] = {0.11, 0.15, 0.20, 0.95};
            text = "  Manga Durumu: Yukleniyor...";
        };

        // SOL SUTUN: TAKIM UYELERI LISTESI
        class LblMembersTitle: SBX_RscText {
            idc = -1;
            x = 0.06;
            y = 0.154;
            w = 0.38;
            h = 0.034;
            sizeEx = 0.021;
            colorBackground[] = {0.22, 0.30, 0.38, 0.95};
            text = "  1. TAKIM UYELERI (TEKIL / TUM EKIP)";
        };
        class ListMembers: SBX_RscListBox {
            idc = 99710;
            x = 0.06;
            y = 0.194;
            w = 0.38;
            h = 0.54;
            sizeEx = 0.021;
        };
        class BtnSelectAll: SBX_RscButton {
            idc = 99711;
            x = 0.06;
            y = 0.744;
            w = 0.185;
            h = 0.042;
            sizeEx = 0.020;
            colorBackground[] = {0.16, 0.44, 0.62, 1};
            text = "TUM EKIBI SEC";
            action = "[] call fnc_sqcmdSelectAll;";
        };
        class BtnDismissUnit: SBX_RscButton {
            idc = 99712;
            x = 0.255;
            y = 0.744;
            w = 0.185;
            h = 0.042;
            sizeEx = 0.020;
            colorBackground[] = {0.58, 0.16, 0.16, 1};
            text = "SECILI BOTU SIL";
            action = "[] call fnc_sqcmdDismissSelected;";
        };

        // ORTA SUTUN: TAKTIK HAREKET, YOGUN BASKI ATISI & LOJISTIK EMIRLERI
        class LblOrdersTitle: SBX_RscText {
            idc = -1;
            x = 0.46;
            y = 0.154;
            w = 0.24;
            h = 0.034;
            sizeEx = 0.021;
            colorBackground[] = {0.22, 0.30, 0.38, 0.95};
            text = "  2. HAREKET & BASKI ATISI";
        };
        class BtnOrderRegroup: SBX_RscButton {
            idc = -1;
            x = 0.46;
            y = 0.196;
            w = 0.117;
            h = 0.042;
            sizeEx = 0.019;
            colorBackground[] = {0.16, 0.48, 0.26, 1};
            text = "YANIMA TOPLAN";
            action = "['REGROUP'] call fnc_sqcmdIssueOrder;";
        };
        class BtnOrderTeleportNow: SBX_RscButton {
            idc = -1;
            x = 0.583;
            y = 0.196;
            w = 0.117;
            h = 0.042;
            sizeEx = 0.019;
            colorBackground[] = {0.12, 0.56, 0.42, 1};
            text = "ANINDA YANIMA TP";
            action = "['TELEPORT_NOW'] call fnc_sqcmdIssueOrder;";
        };
        class BtnOrderHold: SBX_RscButton {
            idc = -1;
            x = 0.46;
            y = 0.244;
            w = 0.24;
            h = 0.042;
            sizeEx = 0.020;
            colorBackground[] = {0.50, 0.36, 0.12, 1};
            text = "MEVZIDE BEKLE (HOLD)";
            action = "['HOLD'] call fnc_sqcmdIssueOrder;";
        };
        class BtnOrderMapMove: SBX_RscButton {
            idc = -1;
            x = 0.46;
            y = 0.292;
            w = 0.24;
            h = 0.042;
            sizeEx = 0.020;
            colorBackground[] = {0.14, 0.42, 0.64, 1};
            text = "HARITADAN NOKTAYA GONDER";
            action = "['MAP_MOVE'] call fnc_sqcmdOpenMapOrder;";
        };
        class BtnOrderMapSuppress: SBX_RscButton {
            idc = -1;
            x = 0.46;
            y = 0.342;
            w = 0.24;
            h = 0.048;
            sizeEx = 0.020;
            colorBackground[] = {0.72, 0.18, 0.10, 1};
            text = "HARITADAN YOGUN BASKI ATISI";
            action = "['MAP_SUPPRESS'] call fnc_sqcmdOpenMapOrder;";
        };
        class BtnOrderCursorSuppress: SBX_RscButton {
            idc = -1;
            x = 0.46;
            y = 0.396;
            w = 0.24;
            h = 0.044;
            sizeEx = 0.019;
            colorBackground[] = {0.58, 0.22, 0.12, 1};
            text = "BAKTIGIM YERE YOGUN ATES AC";
            action = "closeDialog 0; [] call fnc_sqcmdSuppressCursorTarget;";
        };
        class BtnSuppressDuration: SBX_RscButton {
            idc = 99725;
            x = 0.46;
            y = 0.446;
            w = 0.145;
            h = 0.038;
            sizeEx = 0.018;
            colorBackground[] = {0.32, 0.24, 0.16, 1};
            text = "BASKI SURESI: 25 SN";
            action = "[] call fnc_sqcmdCycleSuppressDuration;";
        };
        class BtnSuppressStop: SBX_RscButton {
            idc = -1;
            x = 0.610;
            y = 0.446;
            w = 0.090;
            h = 0.038;
            sizeEx = 0.018;
            colorBackground[] = {0.42, 0.16, 0.16, 1};
            text = "ATES KES";
            action = "[] call fnc_sqcmdStopSuppressiveFire;";
        };
        class BtnOrderMount: SBX_RscButton {
            idc = -1;
            x = 0.46;
            y = 0.494;
            w = 0.24;
            h = 0.040;
            sizeEx = 0.020;
            colorBackground[] = {0.24, 0.32, 0.42, 1};
            text = "EKIBI ARACA ISINLA (BIN)";
            action = "['MOUNT'] call fnc_sqcmdIssueOrder;";
        };
        class BtnOrderDismount: SBX_RscButton {
            idc = -1;
            x = 0.46;
            y = 0.540;
            w = 0.24;
            h = 0.040;
            sizeEx = 0.020;
            colorBackground[] = {0.24, 0.32, 0.42, 1};
            text = "TUM EKIP ARACTAN IN";
            action = "['DISMOUNT'] call fnc_sqcmdIssueOrder;";
        };
        class BtnOrderHeal: SBX_RscButton {
            idc = -1;
            x = 0.46;
            y = 0.592;
            w = 0.24;
            h = 0.042;
            sizeEx = 0.020;
            colorBackground[] = {0.16, 0.52, 0.36, 1};
            text = "EKIBI TEDAVI ET (ILK YARDIM)";
            action = "['HEAL'] call fnc_sqcmdIssueOrder;";
        };
        class BtnOrderRearm: SBX_RscButton {
            idc = -1;
            x = 0.46;
            y = 0.640;
            w = 0.24;
            h = 0.042;
            sizeEx = 0.020;
            colorBackground[] = {0.32, 0.38, 0.18, 1};
            text = "EKIBE CEPHANE IKMALI VER";
            action = "['REARM'] call fnc_sqcmdIssueOrder;";
        };

        // SAG SUTUN: FORMASYON, DURUS & OTOMATIK ISINLANMA AYARLARI
        class LblFormTitle: SBX_RscText {
            idc = -1;
            x = 0.72;
            y = 0.154;
            w = 0.22;
            h = 0.034;
            sizeEx = 0.021;
            colorBackground[] = {0.22, 0.30, 0.38, 0.95};
            text = "  3. FORMASYON & DURUS";
        };
        class BtnFormWedge: SBX_RscButton {
            idc = -1;
            x = 0.72;
            y = 0.196;
            w = 0.107;
            h = 0.040;
            sizeEx = 0.019;
            colorBackground[] = {0.20, 0.28, 0.36, 1};
            text = "KAMA (WEDGE)";
            action = "['WEDGE'] call fnc_sqcmdSetFormation;";
        };
        class BtnFormLine: SBX_RscButton {
            idc = -1;
            x = 0.833;
            y = 0.196;
            w = 0.107;
            h = 0.040;
            sizeEx = 0.019;
            colorBackground[] = {0.20, 0.28, 0.36, 1};
            text = "HAT (LINE)";
            action = "['LINE'] call fnc_sqcmdSetFormation;";
        };
        class BtnFormCol: SBX_RscButton {
            idc = -1;
            x = 0.72;
            y = 0.242;
            w = 0.107;
            h = 0.040;
            sizeEx = 0.019;
            colorBackground[] = {0.20, 0.28, 0.36, 1};
            text = "KOL (COLUMN)";
            action = "['COLUMN'] call fnc_sqcmdSetFormation;";
        };
        class BtnFormDiamond: SBX_RscButton {
            idc = -1;
            x = 0.833;
            y = 0.242;
            w = 0.107;
            h = 0.040;
            sizeEx = 0.019;
            colorBackground[] = {0.20, 0.28, 0.36, 1};
            text = "ELMAS (DIAMOND)";
            action = "['DIAMOND'] call fnc_sqcmdSetFormation;";
        };

        // DURUS (STANCE)
        class BtnStanceAuto: SBX_RscButton {
            idc = -1;
            x = 0.72;
            y = 0.298;
            w = 0.107;
            h = 0.040;
            sizeEx = 0.019;
            colorBackground[] = {0.26, 0.34, 0.26, 1};
            text = "OTOMATIK DURUS";
            action = "['AUTO'] call fnc_sqcmdSetStance;";
        };
        class BtnStanceUp: SBX_RscButton {
            idc = -1;
            x = 0.833;
            y = 0.298;
            w = 0.107;
            h = 0.040;
            sizeEx = 0.019;
            colorBackground[] = {0.26, 0.34, 0.26, 1};
            text = "AYAKTA (UP)";
            action = "['UP'] call fnc_sqcmdSetStance;";
        };
        class BtnStanceCrouch: SBX_RscButton {
            idc = -1;
            x = 0.72;
            y = 0.344;
            w = 0.107;
            h = 0.040;
            sizeEx = 0.019;
            colorBackground[] = {0.26, 0.34, 0.26, 1};
            text = "COMEL (CROUCH)";
            action = "['MIDDLE'] call fnc_sqcmdSetStance;";
        };
        class BtnStanceProne: SBX_RscButton {
            idc = -1;
            x = 0.833;
            y = 0.344;
            w = 0.107;
            h = 0.040;
            sizeEx = 0.019;
            colorBackground[] = {0.26, 0.34, 0.26, 1};
            text = "YERE YAT (PRONE)";
            action = "['DOWN'] call fnc_sqcmdSetStance;";
        };

        // ANGAJMAN & DAVRANIS KURALLARI (ROE)
        class LblRoeTitle: SBX_RscText {
            idc = -1;
            x = 0.72;
            y = 0.400;
            w = 0.22;
            h = 0.034;
            sizeEx = 0.021;
            colorBackground[] = {0.22, 0.30, 0.38, 0.95};
            text = "  4. ATES & OTOMATIK TP";
        };
        class BtnRoeOpen: SBX_RscButton {
            idc = -1;
            x = 0.72;
            y = 0.442;
            w = 0.22;
            h = 0.040;
            sizeEx = 0.019;
            colorBackground[] = {0.60, 0.20, 0.16, 1};
            text = "SERBEST ATIS (OPEN FIRE)";
            action = "['RED', 'COMBAT'] call fnc_sqcmdSetROE;";
        };
        class BtnRoeHold: SBX_RscButton {
            idc = -1;
            x = 0.72;
            y = 0.488;
            w = 0.22;
            h = 0.040;
            sizeEx = 0.019;
            colorBackground[] = {0.16, 0.46, 0.36, 1};
            text = "ATES KES / GIZLI SIZMA";
            action = "['GREEN', 'STEALTH'] call fnc_sqcmdSetROE;";
        };
        class BtnAutoVehTP: SBX_RscButton {
            idc = 99726;
            x = 0.72;
            y = 0.540;
            w = 0.22;
            h = 0.042;
            sizeEx = 0.019;
            colorBackground[] = {0.14, 0.44, 0.58, 1};
            text = "OTO ARAC TP: ACIK";
            action = "[] call fnc_sqcmdToggleAutoVehicleTP;";
        };
        class BtnAutoFollowTP: SBX_RscButton {
            idc = 99727;
            x = 0.72;
            y = 0.588;
            w = 0.165;
            h = 0.042;
            sizeEx = 0.018;
            colorBackground[] = {0.14, 0.44, 0.58, 1};
            text = "OTO TAKIP TP (75m): ACIK";
            action = "[] call fnc_sqcmdToggleAutoFollowTP;";
        };
        class BtnAutoFollowDist: SBX_RscButton {
            idc = -1;
            x = 0.890;
            y = 0.588;
            w = 0.050;
            h = 0.042;
            sizeEx = 0.018;
            colorBackground[] = {0.24, 0.34, 0.46, 1};
            text = "MESAFE";
            action = "[] call fnc_sqcmdCycleFollowDist;";
        };

        class BtnClose: SBX_RscButton {
            idc = -1;
            x = 0.72;
            y = 0.875;
            w = 0.22;
            h = 0.050;
            sizeEx = 0.022;
            colorBackground[] = {0.42, 0.15, 0.15, 1};
            text = "MENUYU KAPAT";
            action = "closeDialog 0;";
        };
    };
};
