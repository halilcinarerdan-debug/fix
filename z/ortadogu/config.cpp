// ============================================================================
// z_ortadogu_gear - standardized classnames / paths
// Naming : uniform_N, uniform_N_carrier, vest_N, headgear_N, gloves_N, nvg_N
// Paths  : \z\ortadogu\Data\{Uniforms|Vests|Headgear|Gloves|NVG}\<classname>[_co|_ca].paa/.p3d
// ============================================================================

class CfgPatches
{
    class z_ortadogu_gear
    {
        units[] = {
            "gloves_1", "gloves_2", "gloves_3", "gloves_4", "gloves_5", "gloves_6",
            "gloves_7", "gloves_8", "gloves_9", "gloves_10", "gloves_11", "gloves_12",
            "gloves_13", "gloves_14", "gloves_15", "gloves_16", "gloves_17", "gloves_18",
            "nvg_14", "nvg_15", "nvg_16"
        };
        weapons[] = {
            "uniform_1", "uniform_2", "uniform_3", "uniform_4", "uniform_5", "uniform_6",
            "uniform_7", "uniform_11", "uniform_12",
            "uniform_13", "uniform_14", "uniform_21", "vest_1", "headgear_1", "headgear_2", "headgear_3", "headgear_4",
            "headgear_5", "headgear_6", "headgear_7", "headgear_8", "headgear_9", "headgear_10",
            "headgear_11", "headgear_12", "headgear_13", "headgear_14", "headgear_15", "headgear_16",
            "headgear_17", "headgear_18", "headgear_19",
            "headgear_26", "headgear_27", "headgear_28", "headgear_29", "headgear_30", "headgear_31",
            "headgear_32", "headgear_33", "headgear_34", "nvg_1", "nvg_2", "nvg_3",
            "nvg_4", "nvg_5", "nvg_6", "nvg_7", "nvg_8", "nvg_9",
            "nvg_10", "nvg_11", "nvg_12", "nvg_13", "nvg_17", "nvg_18",
            "vest_2", "vest_3", "vest_6", "vest_7", "vest_9", "vest_10"
        };
        requiredVersion = 0.1;
        requiredAddons[] = {
            "A3_Characters_F",
            "A3_Characters_F_Beta",
            "A3_Characters_F_EPA",
            "A3_Characters_F_Gamma",
            "A3_Weapons_F",
            "A3_Weapons_F_Ammoboxes"
        };
    };
};

class CfgVehicles
{
    class O_Soldier_base_F;
    class Bag_Base;
    class I_soldier_F;
    class I_officer_F;
    class B_G_Soldier_F;
    class I_Soldier_base_F;
    class B_Soldier_survival_F;

    // ---- GLOVES (bag based) ----
    class gloves_1 : Bag_Base {
        author = "Funny2333";
        displayName = "Mechanix Original (Siyah)";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_1_co.paa"};
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        scope = 2;
        scopeCurator = 2;
        maximumLoad = 320;
        mass = 10;
    };
    class gloves_2 : gloves_1 {
        displayName = "Mechanix Original (Tan)";
        hiddenSelections[] = {"camo1"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_2_co.paa"};
    };
    class gloves_3 : gloves_1 {
        displayName = "Mechanix Original (Yesil)";
        hiddenSelections[] = {"camo2"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_3_co.paa"};
    };
    class gloves_4 : gloves_1 {
        displayName = "Mechanix Original (Multicam)";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_4_co.paa"};
    };
    class gloves_5 : gloves_1 {
        displayName = "Mechanix Original V2 (Siyah)";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_5_co.paa"};
    };
    class gloves_6 : gloves_1 {
        displayName = "Pig Alpha (Tan)";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_6_co.paa"};
    };
    class gloves_7 : gloves_1 {
        displayName = "Gun Glove (Gri)";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_7_co.paa"};
    };
    class gloves_8 : gloves_1 {
        displayName = "Gun Glove (Siyah)";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_8_co.paa"};
    };
    class gloves_9 : gloves_1 {
        displayName = "Gun Glove (Bej)";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_9_co.paa"};
    };
    class gloves_10 : gloves_1 {
        displayName = "Gun Glove (Tan)";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_10_co.paa"};
    };
    class gloves_11 : gloves_1 {
        displayName = "Pig Alpha (Gri)";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_11_co.paa"};
    };
    class gloves_12 : gloves_1 {
        displayName = "Mechanix Original (Milis)";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_12_co.paa"};
    };
    class gloves_13 : Bag_Base {
        author = "Funny2333";
        displayName = "Mechanix M-Pact (Siyah)";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_13_co.paa"};
        model = "\z\ortadogu\Data\Gloves\gloves_13.p3d";
        scope = 2;
        scopeCurator = 2;
        maximumLoad = 320;
        mass = 10;
    };
    class gloves_14 : gloves_13 {
        displayName = "Mechanix M-Pact (Tan)";
        hiddenSelections[] = {"camo1"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_14_co.paa"};
    };
    class gloves_15 : gloves_13 {
        displayName = "Mechanix M-Pact (Gri)";
        hiddenSelections[] = {"camo2"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_15_co.paa"};
    };
    class gloves_16 : gloves_13 {
        displayName = "Mechanix M-Pact (Multicam)";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_16_co.paa"};
    };
    class gloves_17 : Bag_Base {
        author = "Funny2333";
        displayName = "Mechanix M-Pact (Standart)";
        model = "\z\ortadogu\Data\Gloves\gloves_17.p3d";
        scope = 2;
        scopeCurator = 2;
        maximumLoad = 320;
        mass = 10;
    };
    class gloves_18 : gloves_17 {
        displayName = "Mechanix M-Pact V2 (Siyah)";
        hiddenSelections[] = {"Camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_18_co.paa"};
    };

    // ---- NVG / GLASSES ----
    class nvg_14 : Bag_Base {
        author = "Funny2333";
        displayName = "Oakley Pilots (Tan)";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\NVG\nvg_14_co.paa"};
        model = "\z\ortadogu\Data\NVG\nvg_14.p3d";
        scope = 2;
        scopeCurator = 2;
        maximumLoad = 320;
        mass = 10;
    };
    class nvg_15 : nvg_14 {
        displayName = "Oakley Pilots (Siyah)";
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\NVG\nvg_15_co.paa"};
    };
    class nvg_16 : nvg_14 {
        displayName = "Oakley Pilots (Beyaz)";
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\NVG\nvg_16_co.paa"};
    };

    // ---- UNIFORM CARRIERS (soldier classes) ----
    class uniform_1_carrier : O_Soldier_base_F {
        scope = 1;
        model = "\A3\characters_F\OPFOR\o_officer.p3d";
        uniformClass = "uniform_1";
        hiddenSelections[] = {"Camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_1_co.paa"};
    };
    class uniform_2_carrier : B_G_Soldier_F {
        scope = 1;
        model = "\A3\characters_F\civil\c_poor.p3d";
        uniformClass = "uniform_2";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_2_co.paa"};
    };
    class uniform_3_carrier : B_G_Soldier_F {
        scope = 1;
        model = "\A3\characters_F\civil\c_poor.p3d";
        uniformClass = "uniform_3";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_3_co.paa"};
    };
    class uniform_4_carrier : B_G_Soldier_F {
        scope = 1;
        model = "\A3\characters_F\civil\c_poor.p3d";
        uniformClass = "uniform_4";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_4_co.paa"};
    };
    class uniform_5_carrier : I_soldier_F {
        scope = 1;
        model = "\A3\characters_F_Beta\INDEP\ia_soldier_02.p3d";
        uniformClass = "uniform_5";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_5_co.paa"};
    };
    class uniform_6_carrier : B_G_Soldier_F {
        scope = 1;
        model = "\A3\characters_F\civil\c_poor.p3d";
        uniformClass = "uniform_6";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_6_co.paa"};
    };
    class uniform_7_carrier : I_officer_F {
        scope = 1;
        model = "\A3\characters_F\civil\c_poor.p3d";
        uniformClass = "uniform_7";
        hiddenSelections[] = {"camo1", "camo2"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_7_co.paa", "\z\ortadogu\Data\Uniforms\uniform_7_2_co.paa"};
    };
    class uniform_11_carrier : I_Soldier_base_F {
        scope = 1;
        model = "\z\ortadogu\Data\Uniforms\uniform_11.p3d";
        uniformClass = "uniform_11";
        hiddenSelections[] = {"Camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_11_co.paa"};
    };
    class uniform_12_carrier : I_Soldier_base_F {
        scope = 1;
        model = "\z\ortadogu\Data\Uniforms\uniform_12.p3d";
        uniformClass = "uniform_12";
        hiddenSelections[] = {"Camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_12_co.paa"};
    };
    class uniform_13_carrier : I_Soldier_base_F {
        scope = 1;
        model = "\z\ortadogu\Data\Uniforms\uniform_13.p3d";
        uniformClass = "uniform_13";
        hiddenSelections[] = {"Camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_13_co.paa"};
    };
    class uniform_14_carrier : B_Soldier_survival_F {
        scope = 1;
        camouflage = 0.40000001;
        model = "\z\ortadogu\Data\Uniforms\uniform_14.p3d";
        hiddenSelections[] = {"camo2"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_14_co.paa"};
    };
    class uniform_21_carrier : I_Soldier_base_F {
        scope = 1;
        model = "\z\ortadogu\Data\Uniforms\uniform_21.p3d";
        uniformClass = "uniform_21";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_21_co.paa"};
    };
};

class CfgWeapons
{
    class Uniform_Base;
    class UniformItem;
    class H_Shemag_olive;
    class H_HelmetB;
    class HeadgearItem;
    class NVGoggles {
        class ItemInfo;
    };
    class Vest_Camo_Base;
    class VestItem;
    class ItemCore;

    // ---- UNIFORMS ----
    class uniform_1 : Uniform_Base {
        scope = 2;
        displayName = "Ortadogu Milis Uniformasi (Siyah)";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_universal_F.p3d";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_1_carrier";
            containerClass = "Supply40";
            mass = 40;
        };
    };
    class uniform_2 : Uniform_Base {
        scope = 2;
        displayName = "IŞİD Çöl Üniforması";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_universal_F.p3d";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_2_carrier";
            containerClass = "Supply40";
            mass = 40;
        };
    };
    class uniform_3 : Uniform_Base {
        scope = 2;
        displayName = "IŞİD Şehir Üniforması";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_universal_F.p3d";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_3_carrier";
            containerClass = "Supply40";
            mass = 40;
        };
    };
    class uniform_4 : Uniform_Base {
        scope = 2;
        displayName = "IŞİD Orman Üniforması";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_universal_F.p3d";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_4_carrier";
            containerClass = "Supply40";
            mass = 40;
        };
    };
    class uniform_5 : Uniform_Base {
        scope = 2;
        displayName = "IŞİD Günlük Kıyafet";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_universal_F.p3d";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_5_carrier";
            containerClass = "Supply40";
            mass = 40;
        };
    };
    class uniform_6 : Uniform_Base {
        scope = 2;
        displayName = "IŞİD Günlük Kıyafet 2";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_universal_F.p3d";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_6_carrier";
            containerClass = "Supply40";
            mass = 40;
        };
    };
    class uniform_7 : Uniform_Base {
        scope = 2;
        displayName = "IŞİD Ceket 2 (UAV)";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_universal_F.p3d";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_7_carrier";
            containerClass = "Supply40";
            mass = 40;
        };
    };
    class uniform_11 : Uniform_Base {
        scope = 2;
        displayName = "Disdasha (Siyah)";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_universal_F.p3d";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_11_carrier";
            containerClass = "Supply40";
            mass = 40;
        };
    };
    class uniform_12 : uniform_11 {
        displayName = "Disdasha (Ceketli)";
        class ItemInfo : ItemInfo {
            uniformClass = "uniform_12_carrier";
        };
    };
    class uniform_13 : uniform_11 {
        displayName = "Disdasha (Yelekli)";
        class ItemInfo : ItemInfo {
            uniformClass = "uniform_13_carrier";
        };
    };
    class uniform_14 : Uniform_Base {
        scope = 2;
        scopeArsenal = 2;
        author = "Naanman";
        displayName = "[TFGWOT-ISIL] Puffer + BDU Pants + Oakley Gloves + Merell [Black + AOR1]";
        picture = "\z\ortadogu\Data\Uniforms\uniform_14_ca.paa";
        logo = "\z\ortadogu\Data\Uniforms\uniform_14_ca.paa";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_blufor_diver";
        class ItemInfo : UniformItem {
            uniformClass = "uniform_14_carrier";
            containerClass = "Supply50";
            logo = "\z\ortadogu\Data\Uniforms\uniform_14_ca.paa";
            picture = "\z\ortadogu\Data\Uniforms\uniform_14_ca.paa";
            mass = 50;
        };
    };
    class uniform_21 : Uniform_Base {
        scope = 2;
        displayName = "MGSR Robe";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_universal_F.p3d";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_21_carrier";
            containerClass = "Supply40";
            mass = 40;
        };
    };

    // ---- VESTS ----
    class vest_1 : Vest_Camo_Base {
        scope = 2;
        displayName = "PKK Yeleği";
        model = "\A3\Characters_F_Beta\INDEP\equip_ia_vest01";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Vests\vest_1_co.paa"};
        class ItemInfo : VestItem {
            uniformModel = "\A3\Characters_F_Beta\INDEP\equip_ia_vest01";
            containerClass = "Supply100";
            hiddenSelections[] = {"camo"};
        };
    };

    class vest_2 : Vest_Camo_Base {
        author = "Giggs";
        scope = 2;
        weaponPoolAvailable = 1;
        displayName = "[MSW] CTPT Ground Branch RAV Green [1]";
        model = "\z\ortadogu\Data\Vests\vest_2.p3d";
        hiddenSelections[] = {""};
        hiddenSelectionsTextures[] = {""};
        class ItemInfo : VestItem {
            uniformModel = "\z\ortadogu\Data\Vests\vest_2.p3d";
            containerClass = "Supply500";
            mass = 40;
            hiddenSelections[] = {""};
            class HitpointsProtectionInfo {
                class Chest { hitpointName = "HitChest"; armor = 12; passThrough = 0.1; };
                class Diaphragm { hitpointName = "HitDiaphragm"; armor = 12; passThrough = 0.1; };
                class Abdomen { hitpointName = "HitAbdomen"; armor = 12; passThrough = 0.1; };
                class Body { hitpointName = "HitBody"; passThrough = 0.1; };
            };
        };
    };

    class vest_3 : Vest_Camo_Base {
        author = "Giggs";
        scope = 2;
        weaponPoolAvailable = 1;
        displayName = "[MSW] CTPT Ground Branch RAV Green [2]";
        model = "\z\ortadogu\Data\Vests\vest_3.p3d";
        hiddenSelections[] = {""};
        hiddenSelectionsTextures[] = {""};
        class ItemInfo : VestItem {
            uniformModel = "\z\ortadogu\Data\Vests\vest_3.p3d";
            containerClass = "Supply500";
            mass = 40;
            hiddenSelections[] = {""};
            class HitpointsProtectionInfo {
                class Chest { hitpointName = "HitChest"; armor = 12; passThrough = 0.1; };
                class Diaphragm { hitpointName = "HitDiaphragm"; armor = 12; passThrough = 0.1; };
                class Abdomen { hitpointName = "HitAbdomen"; armor = 12; passThrough = 0.1; };
                class Body { hitpointName = "HitBody"; passThrough = 0.1; };
            };
        };
    };

    class vest_6 : Vest_Camo_Base {
        author = "Giggs";
        scope = 2;
        weaponPoolAvailable = 1;
        displayName = "[MSW] AFG Commando AVS Green [1]";
        model = "\z\ortadogu\Data\Vests\vest_6.p3d";
        hiddenSelections[] = {""};
        hiddenSelectionsTextures[] = {""};
        class ItemInfo : VestItem {
            uniformModel = "\z\ortadogu\Data\Vests\vest_6.p3d";
            containerClass = "Supply500";
            mass = 40;
            hiddenSelections[] = {""};
            class HitpointsProtectionInfo {
                class Chest { hitpointName = "HitChest"; armor = 12; passThrough = 0.1; };
                class Diaphragm { hitpointName = "HitDiaphragm"; armor = 12; passThrough = 0.1; };
                class Abdomen { hitpointName = "HitAbdomen"; armor = 12; passThrough = 0.1; };
                class Body { hitpointName = "HitBody"; passThrough = 0.1; };
            };
        };
    };

    class vest_7 : Vest_Camo_Base {
        author = "Giggs";
        scope = 2;
        weaponPoolAvailable = 1;
        displayName = "[MSW] LBT 6094C Multicam [2]";
        model = "\z\ortadogu\Data\Vests\vest_7.p3d";
        hiddenSelections[] = {""};
        hiddenSelectionsTextures[] = {""};
        class ItemInfo : VestItem {
            uniformModel = "\z\ortadogu\Data\Vests\vest_7.p3d";
            containerClass = "Supply500";
            mass = 40;
            hiddenSelections[] = {""};
            class HitpointsProtectionInfo {
                class Chest { hitpointName = "HitChest"; armor = 12; passThrough = 0.1; };
                class Diaphragm { hitpointName = "HitDiaphragm"; armor = 12; passThrough = 0.1; };
                class Abdomen { hitpointName = "HitAbdomen"; armor = 12; passThrough = 0.1; };
                class Body { hitpointName = "HitBody"; passThrough = 0.1; };
            };
        };
    };

    class vest_9 : Vest_Camo_Base {
        author = "Giggs";
        scope = 2;
        weaponPoolAvailable = 1;
        displayName = "[MSW] Condor Vest M81";
        model = "\z\ortadogu\Data\Vests\vest_9.p3d";
        hiddenSelections[] = {""};
        hiddenSelectionsTextures[] = {""};
        class ItemInfo : VestItem {
            uniformModel = "\z\ortadogu\Data\Vests\vest_9.p3d";
            containerClass = "Supply500";
            mass = 40;
            hiddenSelections[] = {""};
            class HitpointsProtectionInfo {
                class Chest { hitpointName = "HitChest"; armor = 12; passThrough = 0.1; };
                class Diaphragm { hitpointName = "HitDiaphragm"; armor = 12; passThrough = 0.1; };
                class Abdomen { hitpointName = "HitAbdomen"; armor = 12; passThrough = 0.1; };
                class Body { hitpointName = "HitBody"; passThrough = 0.1; };
            };
        };
    };

    class vest_10 : Vest_Camo_Base {
        author = "Giggs";
        scope = 2;
        weaponPoolAvailable = 1;
        displayName = "[MSW] AVS Multicam [1]";
        model = "\z\ortadogu\Data\Vests\vest_10.p3d";
        hiddenSelections[] = {""};
        hiddenSelectionsTextures[] = {""};
        class ItemInfo : VestItem {
            uniformModel = "\z\ortadogu\Data\Vests\vest_10.p3d";
            containerClass = "Supply500";
            mass = 40;
            hiddenSelections[] = {""};
            class HitpointsProtectionInfo {
                class Chest { hitpointName = "HitChest"; armor = 12; passThrough = 0.1; };
                class Diaphragm { hitpointName = "HitDiaphragm"; armor = 12; passThrough = 0.1; };
                class Abdomen { hitpointName = "HitAbdomen"; armor = 12; passThrough = 0.1; };
                class Body { hitpointName = "HitBody"; passThrough = 0.1; };
            };
        };
    };

    // ---- HEADGEAR ----
    class headgear_1 : H_Shemag_olive {
        scope = 2;
        displayName = "Ortadogu Milis Pusisi";
        picture = "\A3\characters_f_gamma\Guerrilla\Data\UI\icon_H_Shemag_basic_CA.paa";
        model = "\A3\Characters_F_Gamma\Guerrilla\headgear_shemagmask";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_1_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 6;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\A3\Characters_F_gamma\Guerrilla\headgear_shemagmask";
            modelSides[] = {6};
            hiddenSelections[] = {"camo"};
        };
    };
    class headgear_2 : H_HelmetB {
        scope = 2;
        scopeCurator = 2;
        displayName = "GoPro HERO8 (Başlık)";
        model = "\z\ortadogu\Data\Headgear\headgear_2.p3d";
        class ItemInfo : HeadgearItem {
            mass = 2;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_2.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
        };
    };
    class headgear_3 : H_HelmetB {
        scope = 2;
        scopeCurator = 2;
        displayName = "Ortadogu Kol Bantı (Mavi - Başlık)";
        model = "\z\ortadogu\Data\Headgear\headgear_3.p3d";
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_3.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
        };
    };
    class headgear_4 : headgear_3 {
        displayName = "Ortadogu Kol Bantı (Mavi - L - Başlık)";
        model = "\z\ortadogu\Data\Headgear\headgear_4.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_4.p3d";
        };
    };
    class headgear_5 : headgear_3 {
        displayName = "Ortadogu Kol Bantı (Mavi - M - Başlık)";
        model = "\z\ortadogu\Data\Headgear\headgear_5.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_5.p3d";
        };
    };
    class headgear_6 : headgear_3 {
        displayName = "Ortadogu Kol Bantı (Yeşil - Başlık)";
        model = "\z\ortadogu\Data\Headgear\headgear_6.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_6.p3d";
        };
    };
    class headgear_7 : headgear_6 {
        displayName = "Ortadogu Kol Bantı (Yeşil - L - Başlık)";
        model = "\z\ortadogu\Data\Headgear\headgear_7.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_7.p3d";
        };
    };
    class headgear_8 : headgear_6 {
        displayName = "Ortadogu Kol Bantı (Yeşil - M - Başlık)";
        model = "\z\ortadogu\Data\Headgear\headgear_8.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_8.p3d";
        };
    };
    class headgear_9 : headgear_3 {
        displayName = "Ortadogu Kol Bantı (Turuncu - Başlık)";
        model = "\z\ortadogu\Data\Headgear\headgear_9.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_9.p3d";
        };
    };
    class headgear_10 : headgear_9 {
        displayName = "Ortadogu Kol Bantı (Turuncu - L - Başlık)";
        model = "\z\ortadogu\Data\Headgear\headgear_10.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_10.p3d";
        };
    };
    class headgear_11 : headgear_9 {
        displayName = "Ortadogu Kol Bantı (Turuncu - M - Başlık)";
        model = "\z\ortadogu\Data\Headgear\headgear_11.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_11.p3d";
        };
    };
    class headgear_12 : headgear_3 {
        displayName = "Ortadogu Kol Bantı (Beyaz - Başlık)";
        model = "\z\ortadogu\Data\Headgear\headgear_12.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_12.p3d";
        };
    };
    class headgear_13 : headgear_12 {
        displayName = "Ortadogu Kol Bantı (Beyaz - L - Başlık)";
        model = "\z\ortadogu\Data\Headgear\headgear_13.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_13.p3d";
        };
    };
    class headgear_14 : headgear_12 {
        displayName = "Ortadogu Kol Bantı (Beyaz - M - Başlık)";
        model = "\z\ortadogu\Data\Headgear\headgear_14.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_14.p3d";
        };
    };
    class headgear_15 : ItemCore {
        scope = 2;
        displayName = "Kafa Bandı (Hamas)";
        model = "\z\ortadogu\Data\Headgear\headgear_15.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_15_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 2;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_15.p3d";
            modelSides[] = {6};
            hiddenSelections[] = {"camo"};
        };
    };
    class headgear_16 : headgear_15 {
        displayName = "Kafa Bandı (ISIS)";
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_16_co.paa"};
    };
    class headgear_17 : H_Shemag_olive {
        scope = 2;
        displayName = "Shemag (Kırmızı)";
        model = "\A3\Characters_F_Gamma\Guerrilla\headgear_shemagmask";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_17_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 6;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\A3\Characters_F_Gamma\Guerrilla\headgear_shemagmask";
            modelSides[] = {6};
            hiddenSelections[] = {"camo"};
        };
    };
    class headgear_18 : headgear_17 {
        displayName = "Shemag (Siyah)";
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_18_co.paa"};
    };
    class headgear_19 : ItemCore {
        scope = 2;
        displayName = "Pakol Şapkası";
        model = "\z\ortadogu\Data\Headgear\headgear_19.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_12_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 2;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_19.p3d";
            modelSides[] = {6};
            hiddenSelections[] = {"camo"};
        };
    };

    class headgear_26 : ItemCore {
        scope = 2;
        displayName = "MSW Woodland Band";
        model = "\z\ortadogu\Data\Headgear\headgear_26.p3d";
        hiddenSelections[] = {"Camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_26_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 60; uniformModel = "\z\ortadogu\Data\Headgear\headgear_26.p3d"; modelSides[] = {3,1}; hiddenSelections[] = {"Camo"};
        };
    };
    class headgear_27 : ItemCore {
        scope = 2;
        displayName = "MSW Tan Band";
        model = "\z\ortadogu\Data\Headgear\headgear_27.p3d";
        hiddenSelections[] = {"Camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_27_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 60; uniformModel = "\z\ortadogu\Data\Headgear\headgear_27.p3d"; modelSides[] = {3,1}; hiddenSelections[] = {"Camo"};
        };
    };
    class headgear_28 : ItemCore {
        scope = 2;
        displayName = "MSW FSA Tan Band";
        model = "\z\ortadogu\Data\Headgear\headgear_28.p3d";
        hiddenSelections[] = {"Camo", "camo1"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_28_co.paa", "\z\ortadogu\Data\Headgear\headgear_28_band_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 60; uniformModel = "\z\ortadogu\Data\Headgear\headgear_28.p3d"; modelSides[] = {3,1}; hiddenSelections[] = {"Camo", "camo1"};
        };
    };
    class headgear_29 : ItemCore {
        scope = 2;
        displayName = "MSW FSA Olive Band";
        model = "\z\ortadogu\Data\Headgear\headgear_29.p3d";
        hiddenSelections[] = {"Camo", "camo1"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_29_co.paa", "\z\ortadogu\Data\Headgear\headgear_29_band_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 60; uniformModel = "\z\ortadogu\Data\Headgear\headgear_29.p3d"; modelSides[] = {3,1}; hiddenSelections[] = {"Camo", "camo1"};
        };
    };
    class headgear_30 : ItemCore {
        scope = 2;
        displayName = "MSW ISIS Black Band";
        model = "\z\ortadogu\Data\Headgear\headgear_30.p3d";
        hiddenSelections[] = {"Camo", "camo1"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_30_co.paa", "\z\ortadogu\Data\Headgear\headgear_30_band_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 60; uniformModel = "\z\ortadogu\Data\Headgear\headgear_30.p3d"; modelSides[] = {3,1}; hiddenSelections[] = {"Camo", "camo1"};
        };
    };
    class headgear_31 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "MGSR: Headbag";
        model = "\z\ortadogu\Data\Headgear\headgear_31.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_31_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 5;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_31.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = {"camo"};
        };
    };
    class headgear_32 : headgear_3 {
        displayName = "Ortadogu Kol Bantı (IŞİD - Başlık)";
        model = "\z\ortadogu\Data\armband_isis.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\armband_isis.p3d";
        };
    };
    class headgear_33 : headgear_3 {
        displayName = "Ortadogu Kol Bantı (Suriye - Başlık)";
        model = "\z\ortadogu\Data\armband_syria.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\armband_syria.p3d";
        };
    };
    class headgear_34 : H_HelmetB {
        author = "Giggs";
        scope = 2;
        weaponPoolAvailable = 1;
        displayName = "[MSW] ISIS Balaclava-Headband";
        model = "\z\ortadogu\Data\Headgear\headgear_34.p3d";
        hiddenSelections[] = {""};
        hiddenSelectionsTextures[] = {""};
        class ItemInfo : HeadgearItem {
            mass = 30;
            allowedSlots[] = {901, 605};
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_34.p3d";
            modelSides[] = {3, 1};
            hiddenSelections[] = {""};
            class HitpointsProtectionInfo {
                class Head { hitPointName = "HitHead"; armor = 0; passThrough = 0.5; };
            };
        };
    };

    // ---- NVG / GLASSES ----
    class nvg_1 : NVGoggles {
        author = "simpel";
        picture = "\z\ortadogu\Data\NVG\nvg_1_ca.paa";
        scope = 2;
        scopeCurator = 2;
        displayName = "GoPro HERO8 (NVG)";
        model = "\z\ortadogu\Data\Headgear\headgear_2.p3d";
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_2.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_2.p3d";
            mass = 1.1;
        };
    };
    class nvg_2 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "Ortadogu Kol Bantı (Mavi - NVG)";
        model = "\z\ortadogu\Data\Headgear\headgear_3.p3d";
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_3.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_3.p3d";
        };
    };
    class nvg_3 : nvg_2 {
        displayName = "Ortadogu Kol Bantı (Mavi - L - NVG)";
        model = "\z\ortadogu\Data\Headgear\headgear_4.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_4.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_4.p3d";
        };
    };
    class nvg_4 : nvg_2 {
        displayName = "Ortadogu Kol Bantı (Mavi - M - NVG)";
        model = "\z\ortadogu\Data\Headgear\headgear_5.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_5.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_5.p3d";
        };
    };
    class nvg_5 : nvg_2 {
        displayName = "Ortadogu Kol Bantı (Yeşil - NVG)";
        model = "\z\ortadogu\Data\Headgear\headgear_6.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_6.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_6.p3d";
        };
    };
    class nvg_6 : nvg_5 {
        displayName = "Ortadogu Kol Bantı (Yeşil - L - NVG)";
        model = "\z\ortadogu\Data\Headgear\headgear_7.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_7.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_7.p3d";
        };
    };
    class nvg_7 : nvg_5 {
        displayName = "Ortadogu Kol Bantı (Yeşil - M - NVG)";
        model = "\z\ortadogu\Data\Headgear\headgear_8.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_8.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_8.p3d";
        };
    };
    class nvg_8 : nvg_2 {
        displayName = "Ortadogu Kol Bantı (Turuncu - NVG)";
        model = "\z\ortadogu\Data\Headgear\headgear_9.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_9.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_9.p3d";
        };
    };
    class nvg_9 : nvg_8 {
        displayName = "Ortadogu Kol Bantı (Turuncu - L - NVG)";
        model = "\z\ortadogu\Data\Headgear\headgear_10.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_10.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_10.p3d";
        };
    };
    class nvg_10 : nvg_8 {
        displayName = "Ortadogu Kol Bantı (Turuncu - M - NVG)";
        model = "\z\ortadogu\Data\Headgear\headgear_11.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_11.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_11.p3d";
        };
    };
    class nvg_11 : nvg_2 {
        displayName = "Ortadogu Kol Bantı (Beyaz - NVG)";
        model = "\z\ortadogu\Data\Headgear\headgear_12.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_12.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_12.p3d";
        };
    };
    class nvg_12 : nvg_11 {
        displayName = "Ortadogu Kol Bantı (Beyaz - L - NVG)";
        model = "\z\ortadogu\Data\Headgear\headgear_13.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_13.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_13.p3d";
        };
    };
    class nvg_13 : nvg_11 {
        displayName = "Ortadogu Kol Bantı (Beyaz - M - NVG)";
        model = "\z\ortadogu\Data\Headgear\headgear_14.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_14.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_14.p3d";
        };
    };
    class nvg_17 : nvg_2 {
        displayName = "Ortadogu Kol Bantı (IŞİD - NVG)";
        model = "\z\ortadogu\Data\armband_isis.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\armband_isis.p3d";
            modelOff = "\z\ortadogu\Data\armband_isis.p3d";
        };
    };
    class nvg_18 : nvg_2 {
        displayName = "Ortadogu Kol Bantı (Suriye - NVG)";
        model = "\z\ortadogu\Data\armband_syria.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\armband_syria.p3d";
            modelOff = "\z\ortadogu\Data\armband_syria.p3d";
        };
    };
};
