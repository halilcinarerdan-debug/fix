// ============================================================================
// ZEUS KOMUTA & TANRI MODU KONTROL PANELI ([Num 0])
// IDD: 99800
// ============================================================================
class ZEUS_ControlDialog {
    idd = 99800;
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
            sizeEx = 0.026;
            colorBackground[] = {0.55, 0.40, 0.06, 1};
            text = "  SEFROU-RAMAL ZEUS KOMUTA & CANLI HARITA KONTROL MENUSU ([Num 0])";
        };
    };

    class Controls {
        class LblZeusInfo: SBX_RscText {
            idc = 99802;
            x = 0.06;
            y = 0.108;
            w = 0.88;
            h = 0.036;
            sizeEx = 0.023;
            colorBackground[] = {0.12, 0.14, 0.18, 0.95};
            text = "  Haritadan bir nokta secin veya dogrudan Tam Ekran 3D Zeus Arayuzunu (Curator) acin!";
        };

        // SOL PANEL: CANLI ZEUS HARITASI
        class ZeusMap: SBX_RscMapControl {
            idc = 99810;
            x = 0.06;
            y = 0.154;
            w = 0.52;
            h = 0.68;
            onMouseButtonClick = "_this call fnc_zeusMapClick;";
        };

        // SAG PANEL: ZEUS ARAYUZU & HIZLI SPAWN / KONTROL ARACLARI
        class BtnOpenFullZeus: SBX_RscButton {
            idc = 99820;
            x = 0.60;
            y = 0.154;
            w = 0.34;
            h = 0.052;
            sizeEx = 0.024;
            colorBackground[] = {0.72, 0.50, 0.06, 1};
            text = "3D ZEUS ARAYUZUNU AC (CURATOR)";
            action = "[player, true] remoteExec ['fnc_srvAssignZeusToPlayer', 2];";
        };

        class BtnZeusSpawnOpfor: SBX_RscButton {
            idc = 99821;
            x = 0.60;
            y = 0.218;
            w = 0.34;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.62, 0.16, 0.14, 1};
            text = "+ SECILI NOKTAYA OPFOR MANGASI INDIR (6 ASKER)";
            action = "['SPAWN_OPFOR_SQUAD'] call fnc_zeusRunQuickAction;";
        };

        class BtnZeusSpawnBlufor: SBX_RscButton {
            idc = 99822;
            x = 0.60;
            y = 0.268;
            w = 0.34;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.14, 0.38, 0.68, 1};
            text = "+ SECILI NOKTAYA ABD (BLUFOR) MANGASI INDIR";
            action = "['SPAWN_BLUFOR_SQUAD'] call fnc_zeusRunQuickAction;";
        };

        class BtnZeusOpforVeh: SBX_RscButton {
            idc = 99823;
            x = 0.60;
            y = 0.318;
            w = 0.34;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.52, 0.22, 0.12, 1};
            text = "+ SECILI NOKTAYA SILAHLI OPFOR ARACI INDIR";
            action = "['SPAWN_OPFOR_ARMOR'] call fnc_zeusRunQuickAction;";
        };

        class BtnZeusBluforVeh: SBX_RscButton {
            idc = 99824;
            x = 0.60;
            y = 0.368;
            w = 0.34;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.18, 0.32, 0.54, 1};
            text = "+ SECILI NOKTAYA ZIRHLI ABD MRAP INDIR";
            action = "['SPAWN_BLUFOR_ARMOR'] call fnc_zeusRunQuickAction;";
        };

        class BtnZeusGodMode: SBX_RscButton {
            idc = 99825;
            x = 0.60;
            y = 0.428;
            w = 0.34;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.16, 0.48, 0.26, 1};
            text = "OLUMSUZLUK (GOD MODE): KAPALI";
            action = "[] call fnc_zeusToggleGodMode;";
        };

        class BtnZeusTeleport: SBX_RscButton {
            idc = 99826;
            x = 0.60;
            y = 0.478;
            w = 0.34;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.20, 0.44, 0.58, 1};
            text = "SECILI HARITA NOKTASINA ISINLAN";
            action = "[] call fnc_zeusTeleportToMap;";
        };

        class BtnZeusAirStrike: SBX_RscButton {
            idc = 99827;
            x = 0.60;
            y = 0.528;
            w = 0.34;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.72, 0.14, 0.10, 1};
            text = "SECILI NOKTAYA HAVA BOMBASI AT (4x GBU)";
            action = "['ZEUS_AIRSTRIKE'] call fnc_zeusRunQuickAction;";
        };

        class BtnZeusClearArea: SBX_RscButton {
            idc = 99828;
            x = 0.60;
            y = 0.578;
            w = 0.34;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.42, 0.16, 0.22, 1};
            text = "SECILI BOLGEDEKI (250M) AI BIRIMLERI SIL";
            action = "['CLEAR_AREA_ENEMIES'] call fnc_zeusRunQuickAction;";
        };

        class BtnZeusTimeDay: SBX_RscButton {
            idc = 99829;
            x = 0.60;
            y = 0.638;
            w = 0.165;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.24, 0.42, 0.52, 1};
            text = "SAAT: GUNDUZ";
            action = "['SET_TIME_DAY'] call fnc_zeusRunQuickAction;";
        };

        class BtnZeusTimeNight: SBX_RscButton {
            idc = 99830;
            x = 0.775;
            y = 0.638;
            w = 0.165;
            h = 0.042;
            sizeEx = 0.021;
            colorBackground[] = {0.12, 0.18, 0.30, 1};
            text = "SAAT: GECE";
            action = "['SET_TIME_NIGHT'] call fnc_zeusRunQuickAction;";
        };

        class BtnZeusNewSector: SBX_RscButton {
            idc = 99831;
            x = 0.60;
            y = 0.690;
            w = 0.34;
            h = 0.044;
            sizeEx = 0.021;
            colorBackground[] = {0.58, 0.24, 0.10, 1};
            text = "+ SECILI NOKTADA BOLGE ELE GECIRME BASLAT";
            action = "private _p = if (count ZEUS_MapSelectedPos >= 2) then { ZEUS_MapSelectedPos } else { [] }; closeDialog 0; ['SEC_01', player, _p] remoteExec ['fnc_srvStartSectorCaptureMission', 2];";
        };

        class BtnCloseZeus: SBX_RscButton {
            idc = 99899;
            x = 0.60;
            y = 0.84;
            w = 0.34;
            h = 0.048;
            sizeEx = 0.023;
            colorBackground[] = {0.60, 0.15, 0.15, 1};
            text = "ZEUS MENUSUNU KAPAT [ESC]";
            action = "closeDialog 0;";
        };
    };
};
