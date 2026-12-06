// ============================================================================
// 1. OYUN ICI ROLEPLAY MENUSU ([Num 2] TUSU) - IDD 98600
// ============================================================================
class RP_Dialog {
    idd = 98600;
    movingEnable = 1;
    enableSimulation = 1;

    class ControlsBackground {
        class MainBG: SBX_RscText {
            idc = -1;
            x = 0.08;
            y = 0.08;
            w = 0.84;
            h = 0.84;
            colorBackground[] = {0.04, 0.06, 0.09, 0.96};
        };
        class TopHeader: SBX_RscText {
            idc = -1;
            x = 0.08;
            y = 0.08;
            w = 0.84;
            h = 0.048;
            sizeEx = 0.028;
            colorBackground[] = {0.12, 0.38, 0.28, 1};
            text = "  SEFROU-RAMAL ROLEPLAY (RP) MERKEZI  |  KIMLIK - MESLEK - EKONOMI - ETKILESIM";
        };
    };

    class Controls {
        class LblIdentity: SBX_RscText {
            idc = 98601;
            x = 0.10;
            y = 0.14;
            w = 0.80;
            h = 0.038;
            sizeEx = 0.025;
            colorBackground[] = {0.08, 0.12, 0.16, 0.95};
            text = "  Karakter: Yukleniyor... | Rol: Ozel Harekat | Bakiye: $2500";
        };

        class LblRoles: SBX_RscText {
            idc = -1;
            x = 0.10;
            y = 0.19;
            w = 0.38;
            h = 0.034;
            sizeEx = 0.024;
            colorBackground[] = {0.15, 0.28, 0.42, 0.95};
            text = "  1. ROLEPLAY MESLEK / KIMLIK SEC";
        };
        class ListRoles: SBX_RscListBox {
            idc = 98610;
            x = 0.10;
            y = 0.23;
            w = 0.38;
            h = 0.26;
            sizeEx = 0.024;
        };
        class BtnSelectRole: SBX_RscButton {
            idc = 98611;
            x = 0.10;
            y = 0.50;
            w = 0.38;
            h = 0.040;
            sizeEx = 0.023;
            colorBackground[] = {0.15, 0.50, 0.30, 1};
            text = "SECILI ROLU & KIYAFETI UYGULA";
            action = "[] call fnc_rpApplySelectedRole;";
        };

        class LblActionText: SBX_RscText {
            idc = -1;
            x = 0.10;
            y = 0.555;
            w = 0.38;
            h = 0.030;
            sizeEx = 0.024;
            text = "RP Eylem / Telsiz Anonsu Yaz:";
        };
        class EditRpMsg: SBX_RscEdit {
            idc = 98612;
            x = 0.10;
            y = 0.590;
            w = 0.38;
            h = 0.038;
            sizeEx = 0.025;
            text = "";
        };
        class BtnSendRpMsg: SBX_RscButton {
            idc = 98613;
            x = 0.10;
            y = 0.636;
            w = 0.38;
            h = 0.038;
            sizeEx = 0.023;
            colorBackground[] = {0.20, 0.40, 0.60, 1};
            text = "TELSIZ / RP ANONSU GONDER";
            action = "[] call fnc_rpSendBroadcast;";
        };

        class BtnShowId: SBX_RscButton {
            idc = 98614;
            x = 0.10;
            y = 0.690;
            w = 0.185;
            h = 0.038;
            sizeEx = 0.022;
            text = "KIMLIK GOSTER";
            action = "[] call fnc_rpShowIdToTarget;";
        };
        class BtnSurrender: SBX_RscButton {
            idc = 98615;
            x = 0.295;
            y = 0.690;
            w = 0.185;
            h = 0.038;
            sizeEx = 0.022;
            colorBackground[] = {0.55, 0.35, 0.10, 1};
            text = "ELLERI KALDIR";
            action = "[] call fnc_rpToggleSurrender;";
        };
        class BtnSit: SBX_RscButton {
            idc = 98616;
            x = 0.10;
            y = 0.736;
            w = 0.185;
            h = 0.038;
            sizeEx = 0.022;
            text = "OTUR / DINLEN";
            action = "player switchMove 'AmovPsitMstpSnonWnonDnon_ground'; closeDialog 0;";
        };
        class BtnSalute: SBX_RscButton {
            idc = 98617;
            x = 0.295;
            y = 0.736;
            w = 0.185;
            h = 0.038;
            sizeEx = 0.022;
            text = "ASKERI SELAM VER";
            action = "player playAction 'Salute'; closeDialog 0;";
        };

        class LblPlayers: SBX_RscText {
            idc = -1;
            x = 0.51;
            y = 0.19;
            w = 0.39;
            h = 0.034;
            sizeEx = 0.024;
            colorBackground[] = {0.35, 0.20, 0.45, 0.95};
            text = "  2. OYUNCU ETKILESIMI & PARA TRANSFERI";
        };
        class ListPlayers: SBX_RscListBox {
            idc = 98620;
            x = 0.51;
            y = 0.23;
            w = 0.39;
            h = 0.22;
            sizeEx = 0.024;
        };
        class EditMoney: SBX_RscEdit {
            idc = 98621;
            x = 0.51;
            y = 0.46;
            w = 0.18;
            h = 0.038;
            sizeEx = 0.025;
            text = "500";
        };
        class BtnSendMoney: SBX_RscButton {
            idc = 98622;
            x = 0.70;
            y = 0.46;
            w = 0.20;
            h = 0.038;
            sizeEx = 0.022;
            colorBackground[] = {0.15, 0.48, 0.25, 1};
            text = "PARA GONDER ($)";
            action = "[] call fnc_rpSendMoney;";
        };

        class BtnCuff: SBX_RscButton {
            idc = 98623;
            x = 0.51;
            y = 0.51;
            w = 0.19;
            h = 0.038;
            sizeEx = 0.022;
            colorBackground[] = {0.55, 0.18, 0.18, 1};
            text = "KELEPCELE / COZ";
            action = "[] call fnc_rpCuffSelected;";
        };
        class BtnSearchBag: SBX_RscButton {
            idc = 98624;
            x = 0.71;
            y = 0.51;
            w = 0.19;
            h = 0.038;
            sizeEx = 0.022;
            text = "UST / CANTA ARA";
            action = "[] call fnc_rpSearchSelected;";
        };
        class BtnHealRp: SBX_RscButton {
            idc = 98625;
            x = 0.51;
            y = 0.556;
            w = 0.19;
            h = 0.038;
            sizeEx = 0.022;
            colorBackground[] = {0.12, 0.45, 0.55, 1};
            text = "DOKTOR TEDAVISI";
            action = "[] call fnc_rpHealTarget;";
        };
        class BtnVehLock: SBX_RscButton {
            idc = 98626;
            x = 0.71;
            y = 0.556;
            w = 0.19;
            h = 0.038;
            sizeEx = 0.022;
            colorBackground[] = {0.45, 0.35, 0.12, 1};
            text = "ARAC KILITLE / AC";
            action = "[] call fnc_rpToggleVehicleLock;";
        };

        class LblRpScenarios: SBX_RscText {
            idc = -1;
            x = 0.51;
            y = 0.61;
            w = 0.39;
            h = 0.034;
            sizeEx = 0.024;
            colorBackground[] = {0.42, 0.18, 0.12, 0.95};
            text = "  3. MESKUN MAHAL RP GOREV BASLAT";
        };
        class BtnRpHostage: SBX_RscButton {
            idc = 98627;
            x = 0.51;
            y = 0.652;
            w = 0.39;
            h = 0.038;
            sizeEx = 0.022;
            colorBackground[] = {0.58, 0.28, 0.08, 1};
            text = "MESKUN MAHAL REHINE KURTARMA BASLAT";
            action = "closeDialog 0; ['HOSTAGE_RESCUE', player, []] remoteExec ['fnc_srvStartUrbanRescueMission', 2];";
        };
        class BtnRpVipRescue: SBX_RscButton {
            idc = 98628;
            x = 0.51;
            y = 0.698;
            w = 0.39;
            h = 0.038;
            sizeEx = 0.022;
            colorBackground[] = {0.12, 0.38, 0.62, 1};
            text = "MESKUN MAHAL VIP KURTARMA BASLAT";
            action = "closeDialog 0; ['VIP_RESCUE', player, [], 'Buyukelci / VIP Yetkili', 10] remoteExec ['fnc_srvStartUrbanRescueMission', 2];";
        };

        class BtnCloseRp: SBX_RscButton {
            idc = 98699;
            x = 0.51;
            y = 0.84;
            w = 0.39;
            h = 0.044;
            sizeEx = 0.024;
            colorBackground[] = {0.60, 0.15, 0.15, 1};
            text = "ROLEPLAY MENUSUNU KAPAT [ESC]";
            action = "closeDialog 0;";
        };
    };
};
