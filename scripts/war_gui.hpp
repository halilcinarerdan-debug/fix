// ============================================================================
// CEPHE HATTI & OPFOR YARDIM KUVVETI / TAKVIYE DESTEK PANELI ([Num 6])
// IDD: 99400
// ============================================================================
class WAR_SupportDialog {
    idd = 99400;
    movingEnable = 1;
    enableSimulation = 1;

    class ControlsBackground {
        class MainBG: SBX_RscText {
            idc = -1;
            x = 0.04;
            y = 0.05;
            w = 0.92;
            h = 0.90;
            colorBackground[] = {0.05, 0.05, 0.07, 0.97};
        };
        class TopHeader: SBX_RscText {
            idc = -1;
            x = 0.04;
            y = 0.05;
            w = 0.92;
            h = 0.046;
            sizeEx = 0.026;
            colorBackground[] = {0.55, 0.16, 0.12, 1};
            text = "  SEFROU-RAMAL CEPHE HATTI & OPFOR YARDIM KUVVETI PANELI ([Num 6])  |  DESTEGE GIT & TAKVIYE";
        };
    };

    class Controls {
        class LblWarInfo: SBX_RscText {
            idc = 99401;
            x = 0.06;
            y = 0.106;
            w = 0.88;
            h = 0.036;
            sizeEx = 0.023;
            colorBackground[] = {0.12, 0.14, 0.18, 0.95};
            text = "  Haritada ABD ve OPFOR birlikleri meskun mahallerde catisiyor. Secip yardima gidin veya takviye gonderin!";
        };

        class LblSkirmishList: SBX_RscText {
            idc = -1;
            x = 0.06;
            y = 0.152;
            w = 0.43;
            h = 0.034;
            sizeEx = 0.023;
            colorBackground[] = {0.42, 0.16, 0.12, 0.95};
            text = "  AKTIF ABD - OPFOR CATISMA CEPHELERI & TAKIMLAR";
        };
        class ListSkirmishes: SBX_RscListBox {
            idc = 99410;
            x = 0.06;
            y = 0.192;
            w = 0.43;
            h = 0.37;
            sizeEx = 0.023;
            onLBSelChanged = "_this call fnc_warOnSelectClash;";
        };

        class BtnSetNavWaypoint: SBX_RscButton {
            idc = 99420;
            x = 0.06;
            y = 0.572;
            w = 0.43;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.14, 0.44, 0.62, 1};
            text = "1) SECILI CEPHEYE DESTEK ROTASI CIZ (GPS / PUSULA)";
            action = "[] call fnc_warSetSupportWaypoint;";
        };
        class BtnJoinSquadSupport: SBX_RscButton {
            idc = 99421;
            x = 0.06;
            y = 0.622;
            w = 0.43;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.16, 0.50, 0.26, 1};
            text = "2) YANINA 4 KISILIK OPFOR YARDIM MANGASI AL";
            action = "['PLAYER_SQUAD', []] remoteExec ['fnc_srvSendOpforReinforcements', 2];";
        };
        class BtnSendReinforceToClash: SBX_RscButton {
            idc = 99422;
            x = 0.06;
            y = 0.672;
            w = 0.43;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.58, 0.28, 0.10, 1};
            text = "3) SECILI CEPHEYE 5 KISILIK OPFOR TAKVIYE YOLLA";
            action = "[] call fnc_warDispatchReinforcementsToClash;";
        };
        class BtnTriggerNewClash: SBX_RscButton {
            idc = 99423;
            x = 0.06;
            y = 0.722;
            w = 0.43;
            h = 0.040;
            sizeEx = 0.021;
            colorBackground[] = {0.48, 0.14, 0.18, 1};
            text = "+ YENI MESKUN MAHAL ABD-OPFOR CATISMASI BASLAT";
            action = "[player] remoteExec ['fnc_warStartRandomSkirmish', 2]; [] spawn { sleep 0.6; [] call fnc_warRefreshDialog; };";
        };
        class BtnBombClashAir: SBX_RscButton {
            idc = 99424;
            x = 0.06;
            y = 0.770;
            w = 0.43;
            h = 0.040;
            sizeEx = 0.021;
            colorBackground[] = {0.68, 0.16, 0.10, 1};
            text = "SECILI CEPHEYE HAVA BOMBASI DESTEGI AT (4x GBU)";
            action = "[] call fnc_warAirStrikeSelectedClash;";
        };

        class LblMapTitle: SBX_RscText {
            idc = -1;
            x = 0.51;
            y = 0.152;
            w = 0.43;
            h = 0.034;
            sizeEx = 0.023;
            colorBackground[] = {0.16, 0.28, 0.42, 0.95};
            text = "  CANLI CEPHE HARITASI (OPFOR & ABD BIRLIKLERI)";
        };
        class WarLiveMap: RscMapControl {
            idc = 99430;
            x = 0.51;
            y = 0.192;
            w = 0.43;
            h = 0.618;
        };

        class BtnRefreshWar: SBX_RscButton {
            idc = 99498;
            x = 0.06;
            y = 0.855;
            w = 0.43;
            h = 0.046;
            sizeEx = 0.023;
            colorBackground[] = {0.20, 0.30, 0.42, 1};
            text = "CEPHE DURUMUNU YENILE";
            action = "[] call fnc_warRefreshDialog;";
        };
        class BtnCloseWar: SBX_RscButton {
            idc = 99499;
            x = 0.51;
            y = 0.855;
            w = 0.43;
            h = 0.046;
            sizeEx = 0.023;
            colorBackground[] = {0.60, 0.15, 0.15, 1};
            text = "PANELI KAPAT [ESC]";
            action = "closeDialog 0;";
        };
    };
};
