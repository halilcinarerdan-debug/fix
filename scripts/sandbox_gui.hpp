class SBX_RscText {
    type = 0;
    idc = -1;
    style = 0;
    colorBackground[] = {0, 0, 0, 0};
    colorText[] = {1, 1, 1, 1};
    font = "RobotoCondensed";
    sizeEx = 0.028;
    text = "";
};

class SBX_RscEdit {
    type = 2;
    idc = -1;
    style = 0;
    font = "RobotoCondensed";
    sizeEx = 0.028;
    colorBackground[] = {0.1, 0.12, 0.15, 0.95};
    colorText[] = {1, 1, 1, 1};
    colorSelection[] = {0.2, 0.6, 0.8, 0.8};
    colorDisabled[] = {0.5, 0.5, 0.5, 1};
    autocomplete = "";
    text = "";
};

class SBX_RscListBox {
    type = 5;
    idc = -1;
    style = 16;
    font = "RobotoCondensed";
    sizeEx = 0.026;
    rowHeight = 0.032;
    colorText[] = {0.95, 0.95, 0.95, 1};
    colorDisabled[] = {0.5, 0.5, 0.5, 0.5};
    colorScrollbar[] = {0.8, 0.8, 0.8, 1};
    colorSelect[] = {1, 1, 1, 1};
    colorSelect2[] = {1, 1, 1, 1};
    colorSelectBackground[] = {0.15, 0.55, 0.75, 0.9};
    colorSelectBackground2[] = {0.15, 0.55, 0.75, 0.9};
    colorBackground[] = {0.06, 0.08, 0.1, 0.95};
    maxHistoryDelay = 1.0;
    soundSelect[] = {"\A3\ui_f\data\sound\RscListbox\soundSelect", 0.09, 1};
    autoScrollSpeed = -1;
    autoScrollDelay = 5;
    autoScrollRewind = 0;
    class ListScrollBar {
        color[] = {1, 1, 1, 0.6};
        colorActive[] = {1, 1, 1, 1};
        colorDisabled[] = {1, 1, 1, 0.3};
        thumb = "\A3\ui_f\data\gui\cfg\scrollbar\thumb_ca.paa";
        arrowEmpty = "\A3\ui_f\data\gui\cfg\scrollbar\arrowEmpty_ca.paa";
        arrowFull = "\A3\ui_f\data\gui\cfg\scrollbar\arrowFull_ca.paa";
        border = "\A3\ui_f\data\gui\cfg\scrollbar\border_ca.paa";
    };
};

class SBX_RscButton {
    type = 1;
    idc = -1;
    style = 2;
    font = "RobotoCondensedBold";
    sizeEx = 0.024;
    colorText[] = {1, 1, 1, 1};
    colorDisabled[] = {0.4, 0.4, 0.4, 1};
    colorBackground[] = {0.14, 0.20, 0.26, 0.95};
    colorBackgroundDisabled[] = {0.1, 0.1, 0.1, 0.5};
    colorBackgroundActive[] = {0.20, 0.45, 0.65, 1};
    colorFocused[] = {0.18, 0.35, 0.50, 1};
    colorShadow[] = {0, 0, 0, 0.5};
    colorBorder[] = {0.3, 0.5, 0.7, 0.8};
    soundEnter[] = {"\A3\ui_f\data\sound\RscButton\soundEnter", 0.09, 1};
    soundPush[] = {"\A3\ui_f\data\sound\RscButton\soundPush", 0.09, 1};
    soundClick[] = {"\A3\ui_f\data\sound\RscButton\soundClick", 0.09, 1};
    soundEscape[] = {"\A3\ui_f\data\sound\RscButton\soundEscape", 0.09, 1};
    offsetX = 0;
    offsetY = 0;
    offsetPressedX = 0.002;
    offsetPressedY = 0.002;
    borderSize = 0;
};

class SBX_SandboxDialog {
    idd = 98500;
    movingEnable = 1;
    enableSimulation = 1;

    class ControlsBackground {
        class MainBG: SBX_RscText {
            idc = -1;
            x = 0.03;
            y = 0.04;
            w = 0.94;
            h = 0.92;
            colorBackground[] = {0.04, 0.05, 0.07, 0.96};
        };
        class TopHeader: SBX_RscText {
            idc = -1;
            x = 0.03;
            y = 0.04;
            w = 0.94;
            h = 0.046;
            sizeEx = 0.028;
            colorBackground[] = {0.10, 0.32, 0.46, 1};
            text = "  SEFROU-RAMAL KOMUTA MERKEZI (CATISMA BOLGE ELE GECIRME / SANDBOX)";
        };
    };

    class Controls {
        class LblSearch: SBX_RscText {
            idc = -1;
            x = 0.05;
            y = 0.10;
            w = 0.10;
            h = 0.036;
            sizeEx = 0.026;
            text = "Ara/Filtre:";
        };
        class EditSearch: SBX_RscEdit {
            idc = 98501;
            x = 0.15;
            y = 0.10;
            w = 0.38;
            h = 0.036;
            sizeEx = 0.026;
            text = "";
        };
        class BtnSearch: SBX_RscButton {
            idc = 98502;
            x = 0.54;
            y = 0.10;
            w = 0.11;
            h = 0.036;
            sizeEx = 0.024;
            text = "FILTRELE";
            action = "[] call fnc_sbxRefreshList;";
        };

        class BtnCatHvt: SBX_RscButton {
            idc = 98516;
            x = 0.05;
            y = 0.146;
            w = 0.115;
            h = 0.038;
            sizeEx = 0.022;
            colorBackground[] = {0.65, 0.14, 0.14, 1};
            text = "BOLGE ELE GECIR";
            action = "SBX_CurrentCat = 'SECTORS'; [] call fnc_sbxRefreshList;";
        };
        class BtnCatMissions: SBX_RscButton {
            idc = 98517;
            x = 0.17;
            y = 0.146;
            w = 0.135;
            h = 0.038;
            sizeEx = 0.022;
            colorBackground[] = {0.60, 0.32, 0.08, 1};
            text = "GOREV YONETIMI";
            action = "SBX_CurrentCat = 'MISSIONS'; [] call fnc_sbxRefreshList;";
        };
        class BtnCatCars: SBX_RscButton {
            idc = 98510;
            x = 0.31;
            y = 0.146;
            w = 0.075;
            h = 0.038;
            sizeEx = 0.022;
            text = "ARAC";
            action = "SBX_CurrentCat = 'CARS'; [] call fnc_sbxRefreshList;";
        };
        class BtnCatArmor: SBX_RscButton {
            idc = 98511;
            x = 0.39;
            y = 0.146;
            w = 0.08;
            h = 0.038;
            sizeEx = 0.022;
            text = "ZIRHLI";
            action = "SBX_CurrentCat = 'ARMOR'; [] call fnc_sbxRefreshList;";
        };
        class BtnCatAir: SBX_RscButton {
            idc = 98512;
            x = 0.475;
            y = 0.146;
            w = 0.075;
            h = 0.038;
            sizeEx = 0.022;
            text = "HAVA";
            action = "SBX_CurrentCat = 'AIR'; [] call fnc_sbxRefreshList;";
        };
        class BtnCatUnits: SBX_RscButton {
            idc = 98514;
            x = 0.555;
            y = 0.146;
            w = 0.095;
            h = 0.038;
            sizeEx = 0.022;
            colorBackground[] = {0.15, 0.45, 0.25, 0.95};
            text = "ASKER";
            action = "SBX_CurrentCat = 'UNITS'; [] call fnc_sbxRefreshList;";
        };

        class MainList: SBX_RscListBox {
            idc = 98520;
            x = 0.05;
            y = 0.194;
            w = 0.60;
            h = 0.69;
            sizeEx = 0.025;
            rowHeight = 0.031;
        };

        // SAG PANEL - BOLUM 1: MESKUN MAHAL VIP AVLAMA & REHINE KURTARMA
        class LblMissionCtrl: SBX_RscText {
            idc = -1;
            x = 0.665;
            y = 0.10;
            w = 0.285;
            h = 0.032;
            sizeEx = 0.024;
            colorBackground[] = {0.45, 0.12, 0.12, 0.95};
            text = "  CATISMA BOLGE ELE GECIRME";
        };
        class BtnStartHvtRandom: SBX_RscButton {
            idc = 98550;
            x = 0.665;
            y = 0.138;
            w = 0.285;
            h = 0.036;
            sizeEx = 0.022;
            colorBackground[] = {0.68, 0.15, 0.15, 1};
            text = "BOLGE ELE GECIRME BASLAT";
            action = "[false] call fnc_sbxLaunchSelectedHvt;";
        };
        class BtnStartHvtMap: SBX_RscButton {
            idc = 98551;
            x = 0.665;
            y = 0.180;
            w = 0.285;
            h = 0.036;
            sizeEx = 0.022;
            colorBackground[] = {0.52, 0.12, 0.18, 1};
            text = "HARITADAN CATISMA BOLGESI SEC";
            action = "[true] call fnc_sbxLaunchSelectedHvt;";
        };
        class BtnGenHostage: SBX_RscButton {
            idc = 98554;
            x = 0.665;
            y = 0.222;
            w = 0.285;
            h = 0.036;
            sizeEx = 0.022;
            colorBackground[] = {0.15, 0.45, 0.30, 1};
            text = "+ RASTGELE BOLGE ELE GECIRME";
            action = "['SECTOR_CAPTURE', player] remoteExec ['fnc_srvGenerateDynamicMission', 2]; [] spawn { sleep 0.4; SBX_CurrentCat = 'MISSIONS'; [] call fnc_sbxRefreshList; };";
        };
        class BtnGenCamp: SBX_RscButton {
            idc = 98552;
            x = 0.665;
            y = 0.264;
            w = 0.285;
            h = 0.036;
            sizeEx = 0.022;
            colorBackground[] = {0.55, 0.30, 0.08, 1};
            text = "+ MESKUN MAHAL TEMIZLIGI";
            action = "['CAMP_CLEAR', player] remoteExec ['fnc_srvGenerateDynamicMission', 2]; [] spawn { sleep 0.4; SBX_CurrentCat = 'MISSIONS'; [] call fnc_sbxRefreshList; };";
        };
        class BtnMissionCancel: SBX_RscButton {
            idc = 98555;
            x = 0.665;
            y = 0.306;
            w = 0.285;
            h = 0.036;
            sizeEx = 0.022;
            colorBackground[] = {0.40, 0.15, 0.15, 1};
            text = "SECILI GOREVI IPTAL ET";
            action = "[] call fnc_sbxCancelSelectedMission;";
        };

        // SAG PANEL - BOLUM 2: SANDBOX, ARSENAL & RP
        class LblSandboxCtrl: SBX_RscText {
            idc = -1;
            x = 0.665;
            y = 0.354;
            w = 0.285;
            h = 0.030;
            sizeEx = 0.024;
            colorBackground[] = {0.12, 0.25, 0.38, 0.95};
            text = "  SANDBOX, ARSENAL & PANELLER";
        };
        class BtnSpawnItem: SBX_RscButton {
            idc = 98530;
            x = 0.665;
            y = 0.390;
            w = 0.138;
            h = 0.036;
            sizeEx = 0.022;
            colorBackground[] = {0.12, 0.50, 0.28, 1};
            text = "BOS SPAWN";
            action = "[false] call fnc_sbxSpawnSelected;";
        };
        class BtnSpawnWithCrew: SBX_RscButton {
            idc = 98531;
            x = 0.812;
            y = 0.390;
            w = 0.138;
            h = 0.036;
            sizeEx = 0.022;
            colorBackground[] = {0.15, 0.38, 0.58, 1};
            text = "GRUBA KAT";
            action = "[true] call fnc_sbxSpawnSelected;";
        };
        class BtnAceArsenal: SBX_RscButton {
            idc = 98532;
            x = 0.665;
            y = 0.432;
            w = 0.138;
            h = 0.036;
            sizeEx = 0.022;
            colorBackground[] = {0.55, 0.35, 0.10, 1};
            text = "ACE ARSENAL";
            action = "closeDialog 0; [] call fnc_sbxOpenAceArsenal;";
        };
        class BtnOpenRpMenu: SBX_RscButton {
            idc = 98558;
            x = 0.812;
            y = 0.432;
            w = 0.138;
            h = 0.036;
            sizeEx = 0.022;
            colorBackground[] = {0.12, 0.45, 0.32, 1};
            text = "ROLEPLAY PANELI [F2]";
            action = "closeDialog 0; [] call fnc_rpOpenDialog;";
        };
        class BtnOpenWarPanel: SBX_RscButton {
            idc = 98559;
            x = 0.665;
            y = 0.474;
            w = 0.285;
            h = 0.036;
            sizeEx = 0.022;
            colorBackground[] = {0.58, 0.18, 0.12, 1};
            text = "CEPHE & OPFOR TAKVIYE [F6]";
            action = "closeDialog 0; [] call fnc_warOpenDialog;";
        };
        class BtnOpenMusicPanel: SBX_RscButton {
            idc = 98560;
            x = 0.665;
            y = 0.516;
            w = 0.285;
            h = 0.036;
            sizeEx = 0.022;
            colorBackground[] = {0.18, 0.42, 0.22, 1};
            text = "ZEUS MENUSU [Num 0]";
            action = "closeDialog 0; [] call fnc_zeusOpenDialog;";
        };

        // SAG PANEL - BOLUM 3: DESTEK, TAHLIYE & ISTIHBARAT
        class LblSupport: SBX_RscText {
            idc = -1;
            x = 0.665;
            y = 0.564;
            w = 0.285;
            h = 0.030;
            sizeEx = 0.024;
            colorBackground[] = {0.25, 0.12, 0.12, 0.9};
            text = "  DESTEK, TAHLIYE & ISTIHBARAT";
        };
        class BtnAirStrike: SBX_RscButton {
            idc = 98540;
            x = 0.665;
            y = 0.600;
            w = 0.138;
            h = 0.036;
            sizeEx = 0.022;
            colorBackground[] = {0.68, 0.18, 0.12, 1};
            text = "AIR STRIKE";
            action = "closeDialog 0; ['AIRSTRIKE'] call fnc_openBombMapDialog;";
        };
        class BtnMortarStrike: SBX_RscButton {
            idc = 98541;
            x = 0.812;
            y = 0.600;
            w = 0.138;
            h = 0.036;
            sizeEx = 0.022;
            colorBackground[] = {0.62, 0.30, 0.10, 1};
            text = "HAVAN TOPU";
            action = "closeDialog 0; ['MORTAR'] call fnc_openBombMapDialog;";
        };
        class BtnHeliEvac: SBX_RscButton {
            idc = 98542;
            x = 0.665;
            y = 0.642;
            w = 0.138;
            h = 0.036;
            sizeEx = 0.022;
            colorBackground[] = {0.12, 0.44, 0.62, 1};
            text = "HELI TAHLIYE";
            action = "closeDialog 0; ['EVAC_LZ'] call fnc_openBombMapDialog;";
        };
        class BtnSlingDrop: SBX_RscButton {
            idc = 98535;
            x = 0.812;
            y = 0.642;
            w = 0.138;
            h = 0.036;
            sizeEx = 0.022;
            text = "SLING IKMAL";
            action = "[getPosATL player] remoteExec ['fnc_spawnSlingSupply', 2]; hint 'Sling-Load ikmal helikopteri cagrildi!';";
        };
        class BtnPatrol: SBX_RscButton {
            idc = 98534;
            x = 0.665;
            y = 0.684;
            w = 0.138;
            h = 0.036;
            sizeEx = 0.022;
            text = "+ BOLGE ELE GECIR";
            action = "['SEC_01', player] remoteExec ['fnc_srvStartSectorMission', 2]; hint 'Yeni Bolge Ele Gecirme gorevi baslatildi!';";
        };
        class BtnToggleIntel: SBX_RscButton {
            idc = 98543;
            x = 0.812;
            y = 0.684;
            w = 0.138;
            h = 0.036;
            sizeEx = 0.022;
            colorBackground[] = {0.45, 0.12, 0.18, 1};
            text = "HARITA TAKIP";
            action = "[player] remoteExec ['fnc_srvToggleEnemyMapMarkers', 2];";
        };
        class BtnHeal: SBX_RscButton {
            idc = 98533;
            x = 0.665;
            y = 0.726;
            w = 0.138;
            h = 0.036;
            sizeEx = 0.022;
            text = "TAM IYILESTIR";
            action = "[] call fnc_sbxFullHeal;";
        };
        class BtnClearDead: SBX_RscButton {
            idc = 98536;
            x = 0.812;
            y = 0.726;
            w = 0.138;
            h = 0.036;
            sizeEx = 0.022;
            text = "ENKAZ TEMIZLE";
            action = "{deleteVehicle _x;} forEach allDead; hint 'Enkazlar temizlendi.';";
        };

        class BtnClose: SBX_RscButton {
            idc = 98599;
            x = 0.665;
            y = 0.84;
            w = 0.285;
            h = 0.044;
            sizeEx = 0.024;
            colorBackground[] = {0.60, 0.15, 0.15, 1};
            text = "MENUYU KAPAT [ESC]";
            action = "closeDialog 0;";
        };
    };
};

// ============================================================================
// SADE PANEL HARITA SECIMLI HAVA BOMBA & ATES DESTEGI DIALOGU (IDD 99300)
// ============================================================================
class SBX_RscMapControl {
    type = 101;
    idc = -1;
    style = 48;
    font = "RobotoCondensed";
    sizeEx = 0.026;
    colorBackground[] = {0.969, 0.957, 0.949, 1};
    colorOutside[] = {0, 0, 0, 1};
    colorText[] = {0, 0, 0, 1};
    colorSea[] = {0.467, 0.631, 0.851, 0.5};
    colorForest[] = {0.624, 0.78, 0.388, 0.5};
    colorRocks[] = {0, 0, 0, 0.3};
    colorCountlines[] = {0.572, 0.354, 0.188, 0.25};
    colorMainCountlines[] = {0.572, 0.354, 0.188, 0.5};
    colorCountlinesWater[] = {0.491, 0.577, 0.702, 0.3};
    colorMainCountlinesWater[] = {0.491, 0.577, 0.702, 0.6};
    colorForestBorder[] = {0, 0, 0, 0};
    colorRocksBorder[] = {0, 0, 0, 0};
    colorPowerLines[] = {0.1, 0.1, 0.1, 1};
    colorRailWay[] = {0.8, 0.2, 0, 1};
    colorNames[] = {0.1, 0.1, 0.1, 0.9};
    colorInactive[] = {1, 1, 1, 0.5};
    colorLevels[] = {0.286, 0.177, 0.094, 0.5};
    colorTracks[] = {0.84, 0.76, 0.65, 0.15};
    colorRoads[] = {0.7, 0.7, 0.7, 1};
    colorMainRoads[] = {0.9, 0.5, 0.3, 1};
    colorTracksFill[] = {0.84, 0.76, 0.65, 1};
    colorRoadsFill[] = {1, 1, 1, 1};
    colorMainRoadsFill[] = {1, 0.6, 0.4, 1};
    colorGrid[] = {0.1, 0.1, 0.1, 0.6};
    colorGridMap[] = {0.1, 0.1, 0.1, 0.6};
    stickX[] = {0.2, {"Gamma", 1, 1.5}};
    stickY[] = {0.2, {"Gamma", 1, 1.5}};
    ptsPerSquareSea = 5;
    ptsPerSquareTxt = 20;
    ptsPerSquareCLn = 10;
    ptsPerSquareExp = 10;
    ptsPerSquareCost = 10;
    ptsPerSquareFor = 9;
    ptsPerSquareForEdge = 9;
    ptsPerSquareRoad = 6;
    ptsPerSquareObj = 9;
    showCountourInterval = 0;
    scaleMin = 0.001;
    scaleMax = 1.0;
    scaleDefault = 0.16;
    maxSatelliteAlpha = 0.85;
    alphaFadeStartScale = 2;
    alphaFadeEndScale = 2;
    fontLabel = "RobotoCondensed";
    sizeExLabel = 0.026;
    fontGrid = "TahomaB";
    sizeExGrid = 0.02;
    fontUnits = "TahomaB";
    sizeExUnits = 0.026;
    fontNames = "EtelkaNarrowMediumPro";
    sizeExNames = 0.032;
    fontInfo = "RobotoCondensed";
    sizeExInfo = 0.026;
    fontLevel = "TahomaB";
    sizeExLevel = 0.02;
    text = "#(argb,8,8,3)color(1,1,1,1)";
    idcMarkerColor = -1;
    idcMarkerIcon = -1;
    textureComboBoxColor = "#(argb,8,8,3)color(1,1,1,1)";
    showMarkers = 1;
    class LineMarker {
        lineWidthThin = 0.008;
        lineWidthThick = 0.014;
        lineDistanceMin = 3e-005;
        lineLengthMin = 5;
    };
    class Legend {
        colorBackground[] = {1, 1, 1, 0.5};
        color[] = {0, 0, 0, 1};
        x = 0.5;
        y = 0.5;
        w = 0.4;
        h = 0.1;
        font = "RobotoCondensed";
        sizeEx = 0.026;
    };
    class ActiveMarker {
        color[] = {0.3, 0.1, 0.9, 1};
        size = 50;
    };
    class Command {
        color[] = {1, 1, 1, 1};
        icon = "\a3\ui_f\data\map\mapcontrol\waypoint_ca.paa";
        size = 18;
        importance = 1;
        coefMin = 1;
        coefMax = 1;
    };
    class Task {
        taskNone = "#(argb,8,8,3)color(0,0,0,0)";
        taskCreated = "#(argb,8,8,3)color(0,0,0,1)";
        taskAssigned = "#(argb,8,8,3)color(1,1,1,1)";
        taskSucceeded = "#(argb,8,8,3)color(0,1,0,1)";
        taskFailed = "#(argb,8,8,3)color(1,0,0,1)";
        taskCanceled = "#(argb,8,8,3)color(1,0.5,0,1)";
        colorCreated[] = {1, 1, 1, 1};
        colorCanceled[] = {0.7, 0.7, 0.7, 1};
        colorDone[] = {0.7, 1, 0.3, 1};
        colorFailed[] = {1, 0.3, 0.2, 1};
        color[] = {1, 0.8, 0.2, 1};
        icon = "\A3\ui_f\data\map\mapcontrol\taskIcon_CA.paa";
        iconCreated = "\A3\ui_f\data\map\mapcontrol\taskIconCreated_CA.paa";
        iconCanceled = "\A3\ui_f\data\map\mapcontrol\taskIconCanceled_CA.paa";
        iconDone = "\A3\ui_f\data\map\mapcontrol\taskIconDone_CA.paa";
        iconFailed = "\A3\ui_f\data\map\mapcontrol\taskIconFailed_CA.paa";
        size = 27;
        importance = 1;
        coefMin = 1;
        coefMax = 1;
    };
    class CustomMark {
        color[] = {1, 1, 1, 1};
        icon = "\a3\ui_f\data\map\mapcontrol\custommark_ca.paa";
        size = 18;
        importance = 1;
        coefMin = 1;
        coefMax = 1;
    };
    class Tree {
        color[] = {0.45, 0.64, 0.33, 0.4};
        icon = "\A3\ui_f\data\map\mapcontrol\bush_ca.paa";
        size = 12;
        importance = "0.9 * 16 * 0.05";
        coefMin = 0.25;
        coefMax = 4;
    };
    class SmallTree {
        color[] = {0.45, 0.64, 0.33, 0.4};
        icon = "\A3\ui_f\data\map\mapcontrol\bush_ca.paa";
        size = 12;
        importance = "0.6 * 12 * 0.05";
        coefMin = 0.25;
        coefMax = 4;
    };
    class Bush {
        color[] = {0.45, 0.64, 0.33, 0.4};
        icon = "\A3\ui_f\data\map\mapcontrol\bush_ca.paa";
        size = "14/2";
        importance = "0.2 * 14 * 0.05 * 0.05";
        coefMin = 0.25;
        coefMax = 4;
    };
    class Church {
        color[] = {1, 1, 1, 1};
        icon = "\A3\ui_f\data\map\mapcontrol\church_CA.paa";
        size = 24;
        importance = 1;
        coefMin = 0.85;
        coefMax = 1;
    };
    class Chapel {
        color[] = {0, 0, 0, 1};
        icon = "\A3\ui_f\data\map\mapcontrol\Chapel_CA.paa";
        size = 24;
        importance = 1;
        coefMin = 0.85;
        coefMax = 1;
    };
    class Cross {
        color[] = {0, 0, 0, 1};
        icon = "\A3\ui_f\data\map\mapcontrol\Cross_CA.paa";
        size = 24;
        importance = 1;
        coefMin = 0.85;
        coefMax = 1;
    };
    class Rock {
        color[] = {0.1, 0.1, 0.1, 0.8};
        icon = "\A3\ui_f\data\map\mapcontrol\rock_ca.paa";
        size = 12;
        importance = "0.5 * 12 * 0.05";
        coefMin = 0.25;
        coefMax = 4;
    };
    class Bunker {
        color[] = {0, 0, 0, 1};
        icon = "\A3\ui_f\data\map\mapcontrol\bunker_ca.paa";
        size = 14;
        importance = "1.5 * 14 * 0.05";
        coefMin = 0.25;
        coefMax = 4;
    };
    class Fortress {
        color[] = {0, 0, 0, 1};
        icon = "\A3\ui_f\data\map\mapcontrol\bunker_ca.paa";
        size = 16;
        importance = "2 * 16 * 0.05";
        coefMin = 0.25;
        coefMax = 4;
    };
    class Fountain {
        color[] = {0, 0, 0, 1};
        icon = "\A3\ui_f\data\map\mapcontrol\fountain_ca.paa";
        size = 11;
        importance = "1 * 12 * 0.05";
        coefMin = 0.25;
        coefMax = 4;
    };
    class ViewTower {
        color[] = {0, 0, 0, 1};
        icon = "\A3\ui_f\data\map\mapcontrol\viewtower_ca.paa";
        size = 16;
        importance = "2.5 * 16 * 0.05";
        coefMin = 0.5;
        coefMax = 4;
    };
    class Lighthouse {
        color[] = {1, 1, 1, 1};
        icon = "\A3\ui_f\data\map\mapcontrol\lighthouse_CA.paa";
        size = 24;
        importance = 1;
        coefMin = 0.85;
        coefMax = 1;
    };
    class Quay {
        color[] = {1, 1, 1, 1};
        icon = "\A3\ui_f\data\map\mapcontrol\quay_CA.paa";
        size = 24;
        importance = 1;
        coefMin = 0.85;
        coefMax = 1;
    };
    class Fuelstation {
        color[] = {1, 1, 1, 1};
        icon = "\A3\ui_f\data\map\mapcontrol\fuelstation_CA.paa";
        size = 24;
        importance = 1;
        coefMin = 0.85;
        coefMax = 1;
    };
    class Hospital {
        color[] = {1, 1, 1, 1};
        icon = "\A3\ui_f\data\map\mapcontrol\hospital_CA.paa";
        size = 24;
        importance = 1;
        coefMin = 0.85;
        coefMax = 1;
    };
    class BusStop {
        color[] = {1, 1, 1, 1};
        icon = "\A3\ui_f\data\map\mapcontrol\busstop_CA.paa";
        size = 24;
        importance = 1;
        coefMin = 0.85;
        coefMax = 1;
    };
    class Transmitter {
        color[] = {1, 1, 1, 1};
        icon = "\A3\ui_f\data\map\mapcontrol\transmitter_CA.paa";
        size = 24;
        importance = 1;
        coefMin = 0.85;
        coefMax = 1;
    };
    class Stack {
        color[] = {0, 0, 0, 1};
        icon = "\A3\ui_f\data\map\mapcontrol\stack_ca.paa";
        size = 16;
        importance = "2 * 16 * 0.05";
        coefMin = 0.4;
        coefMax = 2;
    };
    class Ruin {
        color[] = {0, 0, 0, 1};
        icon = "\A3\ui_f\data\map\mapcontrol\ruin_ca.paa";
        size = 16;
        importance = "1.2 * 16 * 0.05";
        coefMin = 1;
        coefMax = 4;
    };
    class Tourism {
        color[] = {0, 0, 0, 1};
        icon = "\A3\ui_f\data\map\mapcontrol\tourism_ca.paa";
        size = 16;
        importance = "1 * 16 * 0.05";
        coefMin = 0.7;
        coefMax = 4;
    };
    class Watertower {
        color[] = {1, 1, 1, 1};
        icon = "\A3\ui_f\data\map\mapcontrol\watertower_CA.paa";
        size = 24;
        importance = 1;
        coefMin = 0.85;
        coefMax = 1;
    };
    class Waypoint {
        color[] = {1, 1, 1, 1};
        size = 18;
        importance = 1;
        coefMin = 1;
        coefMax = 1;
        icon = "\a3\ui_f\data\map\mapcontrol\waypoint_ca.paa";
    };
    class WaypointCompleted {
        color[] = {1, 1, 1, 1};
        size = 18;
        importance = 1;
        coefMin = 1;
        coefMax = 1;
        icon = "\a3\ui_f\data\map\mapcontrol\waypointcompleted_ca.paa";
    };
};

class SBX_BombMapDialog {
    idd = 99300;
    movingEnable = 1;
    enableSimulation = 1;

    class ControlsBackground {
        class MainBG: SBX_RscText {
            idc = -1;
            x = 0.12;
            y = 0.09;
            w = 0.76;
            h = 0.82;
            colorBackground[] = {0.05, 0.06, 0.08, 0.97};
        };
        class TopHeader: SBX_RscText {
            idc = 99301;
            x = 0.12;
            y = 0.09;
            w = 0.76;
            h = 0.046;
            sizeEx = 0.028;
            colorBackground[] = {0.65, 0.16, 0.10, 1};
            text = "  PANEL HARITA SECIMLI HAVA BOMBA & ATES DESTEGI";
        };
    };

    class Controls {
        class PanelMap: SBX_RscMapControl {
            idc = 99310;
            x = 0.14;
            y = 0.15;
            w = 0.72;
            h = 0.57;
            onMouseButtonClick = "_this call fnc_bombMapPanelClick;";
        };
        class LblTargetInfo: SBX_RscText {
            idc = 99302;
            x = 0.14;
            y = 0.732;
            w = 0.72;
            h = 0.036;
            sizeEx = 0.025;
            colorBackground[] = {0.12, 0.14, 0.18, 0.95};
            text = "  Secili Hedef Koordinati: Panel haritasindan bir bolgeye tiklayin...";
        };
        class BtnConfirmAirBomb: SBX_RscButton {
            idc = 99320;
            x = 0.14;
            y = 0.782;
            w = 0.23;
            h = 0.046;
            sizeEx = 0.023;
            colorBackground[] = {0.72, 0.14, 0.10, 1};
            text = "HAVA BOMBASI AT (4x GBU)";
            action = "['AIRSTRIKE'] call fnc_bombMapConfirmLaunch;";
        };
        class BtnConfirmMortar: SBX_RscButton {
            idc = 99321;
            x = 0.385;
            y = 0.782;
            w = 0.23;
            h = 0.046;
            sizeEx = 0.023;
            colorBackground[] = {0.60, 0.30, 0.10, 1};
            text = "HAVAN ATISI YAP (82MM)";
            action = "['MORTAR'] call fnc_bombMapConfirmLaunch;";
        };
        class BtnCloseBombMap: SBX_RscButton {
            idc = 99399;
            x = 0.63;
            y = 0.782;
            w = 0.23;
            h = 0.046;
            sizeEx = 0.023;
            colorBackground[] = {0.28, 0.28, 0.32, 1};
            text = "KAPAT [ESC]";
            action = "closeDialog 0;";
        };
    };
};
