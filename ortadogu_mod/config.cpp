// ============================================================================
// z_ortadogu_gear - standardized classnames / paths
// Naming : uniform_N, uniform_N_carrier, vest_N, headgear_N, gloves_N, backpack_N, nvg_N
// Paths  : \z\ortadogu\Data\{Uniforms|Vests|Headgear|Gloves|Backpacks|NVG}\<classname>[_co|_ca].paa/.p3d
// ============================================================================

class CfgPatches
{
    class z_ortadogu_gear
    {
        units[] = {
            "backpack_1", "backpack_2", "backpack_3", "gloves_1", "gloves_2", "gloves_3",
            "gloves_4", "gloves_5", "gloves_6", "gloves_7", "gloves_8", "gloves_9",
            "gloves_10", "gloves_11", "gloves_12", "gloves_13", "gloves_14", "gloves_15",
            "gloves_16", "gloves_17", "gloves_18", "nvg_14", "nvg_15", "nvg_16"
        };
        weapons[] = {
            "uniform_1", "uniform_2", "uniform_3", "uniform_4", "uniform_5", "uniform_6",
            "uniform_7", "uniform_8", "uniform_9", "uniform_10", "uniform_11", "uniform_12",
            "uniform_13", "uniform_14", "uniform_15", "uniform_16", "uniform_17", "uniform_18",
            "uniform_19", "uniform_20", "vest_1", "vest_2", "vest_3", "vest_4",
            "headgear_1", "headgear_2", "headgear_3", "headgear_4", "headgear_5", "headgear_6",
            "headgear_7", "headgear_8", "headgear_9", "headgear_10", "headgear_11", "headgear_12",
            "headgear_13", "headgear_14", "headgear_15", "headgear_16", "headgear_17", "headgear_18",
            "headgear_19", "headgear_20", "headgear_21", "headgear_22", "headgear_23", "headgear_24",
            "headgear_25", "nvg_1", "nvg_2", "nvg_3", "nvg_4", "nvg_5",
            "nvg_6", "nvg_7", "nvg_8", "nvg_9", "nvg_10", "nvg_11",
            "nvg_12", "nvg_13"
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
    class B_Bergen_sgg;
    class B_AssaultPack_Base;
    class B_AssaultPack_rgr_Medic;
    class Bag_Base;
    class I_soldier_F;
    class I_officer_F;
    class I_helipilot_F;
    class B_helicrew_F;
    class B_G_Soldier_F;
    class I_Soldier_base_F;

    // ---- BACKPACKS ----
    class backpack_1 : B_AssaultPack_Base {
        scope = 2;
        displayName = "Ortadogu Saldiri Cantasi (Siyah)";
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Backpacks\backpack_1_co.paa"};
        class TransportMagazines {};
        class TransportItems {};
    };
    class backpack_2 : B_AssaultPack_rgr_Medic {
        scope = 2;
        displayName = "Ortadogu Saglik Cantasi (Siyah)";
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Backpacks\backpack_2_co.paa"};
        class TransportMagazines {};
        class TransportItems {};
    };
    class backpack_3 : B_Bergen_sgg {
        scope = 2;
        displayName = "Ortadogu Buyuk Canta (Siyah)";
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Backpacks\backpack_1_co.paa"};
        class TransportMagazines {};
        class TransportItems {};
        class TransportWeapons {};
    };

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
    class uniform_2_carrier : I_soldier_F {
        scope = 1;
        model = "\A3\characters_F\OPFOR\o_officer.p3d";
        uniformClass = "uniform_2";
        hiddenSelections[] = {"Camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_2_co.paa"};
    };
    class uniform_3_carrier : I_soldier_F {
        scope = 1;
        model = "\A3\characters_F\OPFOR\o_officer.p3d";
        uniformClass = "uniform_3";
        hiddenSelections[] = {"Camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_3_co.paa"};
    };
    class uniform_4_carrier : I_soldier_F {
        scope = 1;
        model = "\A3\characters_F\OPFOR\o_officer.p3d";
        uniformClass = "uniform_4";
        hiddenSelections[] = {"Camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_4_co.paa"};
    };
    class uniform_5_carrier : I_helipilot_F {
        scope = 1;
        model = "\A3\characters_F\OPFOR\o_officer.p3d";
        uniformClass = "uniform_5";
        hiddenSelections[] = {"Camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_5_co.paa"};
    };
    class uniform_6_carrier : I_officer_F {
        scope = 1;
        model = "\A3\characters_F_Beta\INDEP\ia_officer.p3d";
        uniformClass = "uniform_6";
        hiddenSelections[] = {"Camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_6_co.paa"};
    };
    class uniform_7_carrier : B_helicrew_F {
        scope = 1;
        model = "\A3\characters_F\OPFOR\o_officer.p3d";
        uniformClass = "uniform_7";
        hiddenSelections[] = {"Camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_2_co.paa"};
    };
    class uniform_8_carrier : B_G_Soldier_F {
        scope = 1;
        model = "\A3\characters_F\civil\c_poor.p3d";
        uniformClass = "uniform_8";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_8_co.paa"};
    };
    class uniform_9_carrier : B_G_Soldier_F {
        scope = 1;
        model = "\A3\characters_F\civil\c_poor.p3d";
        uniformClass = "uniform_9";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_9_co.paa"};
    };
    class uniform_10_carrier : B_G_Soldier_F {
        scope = 1;
        model = "\A3\characters_F\civil\c_poor.p3d";
        uniformClass = "uniform_10";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_10_co.paa"};
    };
    class uniform_11_carrier : I_soldier_F {
        scope = 1;
        model = "\A3\characters_F_Beta\INDEP\ia_soldier_02.p3d";
        uniformClass = "uniform_11";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_11_co.paa"};
    };
    class uniform_12_carrier : B_G_Soldier_F {
        scope = 1;
        model = "\A3\characters_F\civil\c_poor.p3d";
        uniformClass = "uniform_12";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_12_co.paa"};
    };
    class uniform_13_carrier : I_officer_F {
        scope = 1;
        model = "\A3\characters_F\civil\c_poor.p3d";
        uniformClass = "uniform_13";
        hiddenSelections[] = {"camo1", "camo2"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_13_co.paa", "\z\ortadogu\Data\Uniforms\uniform_13_2_co.paa"};
    };
    class uniform_14_carrier : I_officer_F {
        scope = 1;
        model = "\A3\characters_F\civil\c_poor.p3d";
        uniformClass = "uniform_14";
        hiddenSelections[] = {"camo1", "camo2"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_14_co.paa", "\z\ortadogu\Data\Uniforms\uniform_14_2_co.paa"};
    };
    class uniform_15_carrier : B_G_Soldier_F {
        scope = 1;
        model = "\A3\characters_F\civil\c_poor.p3d";
        uniformClass = "uniform_15";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_15_co.paa"};
    };
    class uniform_16_carrier : uniform_15_carrier {
        uniformClass = "uniform_16";
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_16_co.paa"};
    };
    class uniform_17_carrier : uniform_15_carrier {
        uniformClass = "uniform_17";
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_17_co.paa"};
    };
    class uniform_18_carrier : I_Soldier_base_F {
        scope = 1;
        model = "\z\ortadogu\Data\Uniforms\uniform_18.p3d";
        uniformClass = "uniform_18";
        hiddenSelections[] = {"Camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_18_co.paa"};
    };
    class uniform_19_carrier : I_Soldier_base_F {
        scope = 1;
        model = "\z\ortadogu\Data\Uniforms\uniform_19.p3d";
        uniformClass = "uniform_19";
        hiddenSelections[] = {"Camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_19_co.paa"};
    };
    class uniform_20_carrier : I_Soldier_base_F {
        scope = 1;
        model = "\z\ortadogu\Data\Uniforms\uniform_20.p3d";
        uniformClass = "uniform_20";
        hiddenSelections[] = {"Camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_20_co.paa"};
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
        displayName = "Irak Üniforması";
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
        displayName = "Irak SWAT Üniforması";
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
        displayName = "Irak ISOF Üniforması";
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
        displayName = "Irak Pilot Üniforması";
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
        displayName = "Irak Polis Üniforması";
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
        displayName = "Irak Mürettebat Üniforması";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_universal_F.p3d";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_7_carrier";
            containerClass = "Supply40";
            mass = 40;
        };
    };
    class uniform_8 : Uniform_Base {
        scope = 2;
        displayName = "IŞİD Çöl Üniforması";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_universal_F.p3d";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_8_carrier";
            containerClass = "Supply40";
            mass = 40;
        };
    };
    class uniform_9 : Uniform_Base {
        scope = 2;
        displayName = "IŞİD Şehir Üniforması";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_universal_F.p3d";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_9_carrier";
            containerClass = "Supply40";
            mass = 40;
        };
    };
    class uniform_10 : Uniform_Base {
        scope = 2;
        displayName = "IŞİD Orman Üniforması";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_universal_F.p3d";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_10_carrier";
            containerClass = "Supply40";
            mass = 40;
        };
    };
    class uniform_11 : Uniform_Base {
        scope = 2;
        displayName = "IŞİD Günlük Kıyafet";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_universal_F.p3d";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_11_carrier";
            containerClass = "Supply40";
            mass = 40;
        };
    };
    class uniform_12 : Uniform_Base {
        scope = 2;
        displayName = "IŞİD Günlük Kıyafet 2";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_universal_F.p3d";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_12_carrier";
            containerClass = "Supply40";
            mass = 40;
        };
    };
    class uniform_13 : Uniform_Base {
        scope = 2;
        displayName = "IŞİD Ceket (AT)";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_universal_F.p3d";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_13_carrier";
            containerClass = "Supply40";
            mass = 40;
        };
    };
    class uniform_14 : Uniform_Base {
        scope = 2;
        displayName = "IŞİD Ceket 2 (UAV)";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_universal_F.p3d";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_14_carrier";
            containerClass = "Supply40";
            mass = 40;
        };
    };
    class uniform_15 : Uniform_Base {
        scope = 2;
        displayName = "PKK Üniforması (A)";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_universal_F.p3d";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_15_carrier";
            containerClass = "Supply40";
            mass = 40;
        };
    };
    class uniform_16 : uniform_15 {
        displayName = "PKK Üniforması (Z)";
        class ItemInfo : ItemInfo {
            uniformClass = "uniform_16_carrier";
        };
    };
    class uniform_17 : uniform_15 {
        displayName = "PKK Üniforması (ZZ)";
        class ItemInfo : ItemInfo {
            uniformClass = "uniform_17_carrier";
        };
    };
    class uniform_18 : Uniform_Base {
        scope = 2;
        displayName = "Disdasha (Siyah)";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_universal_F.p3d";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_18_carrier";
            containerClass = "Supply40";
            mass = 40;
        };
    };
    class uniform_19 : uniform_18 {
        displayName = "Disdasha (Ceketli)";
        class ItemInfo : ItemInfo {
            uniformClass = "uniform_19_carrier";
        };
    };
    class uniform_20 : uniform_18 {
        displayName = "Disdasha (Yelekli)";
        class ItemInfo : ItemInfo {
            uniformClass = "uniform_20_carrier";
        };
    };

    // ---- VESTS ----
    class vest_1 : Vest_Camo_Base {
        scope = 2;
        displayName = "Irak Yeleği";
        model = "\A3\Characters_F_EPA\BLUFOR\equip_b_vest_kerry";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Vests\vest_1_co.paa"};
        class ItemInfo : VestItem {
            uniformModel = "\A3\Characters_F_EPA\BLUFOR\equip_b_vest_kerry";
            containerClass = "Supply100";
            hiddenSelections[] = {"camo"};
        };
    };
    class vest_2 : Vest_Camo_Base {
        scope = 2;
        displayName = "IŞİD Yeleği";
        model = "\A3\Characters_F_EPA\BLUFOR\equip_b_vest_kerry";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Vests\vest_2_co.paa"};
        class ItemInfo : VestItem {
            uniformModel = "\A3\Characters_F_EPA\BLUFOR\equip_b_vest_kerry";
            containerClass = "Supply100";
            hiddenSelections[] = {"camo"};
        };
    };
    class vest_3 : Vest_Camo_Base {
        scope = 2;
        displayName = "IŞİD Yeleği 2";
        model = "\A3\Characters_F_EPA\BLUFOR\equip_b_vest_kerry";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Vests\vest_3_co.paa"};
        class ItemInfo : VestItem {
            uniformModel = "\A3\Characters_F_EPA\BLUFOR\equip_b_vest_kerry";
            containerClass = "Supply100";
            hiddenSelections[] = {"camo"};
        };
    };
    class vest_4 : Vest_Camo_Base {
        scope = 2;
        displayName = "PKK Yeleği";
        model = "\A3\Characters_F_Beta\INDEP\equip_ia_vest01";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Vests\vest_4_co.paa"};
        class ItemInfo : VestItem {
            uniformModel = "\A3\Characters_F_Beta\INDEP\equip_ia_vest01";
            containerClass = "Supply100";
            hiddenSelections[] = {"camo"};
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
        displayName = "Irak Kaskı";
        model = "\A3\characters_f_Beta\INDEP\headgear_helmet_canvas";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_15_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 20;
            uniformModel = "\A3\characters_f_Beta\INDEP\headgear_helmet_canvas";
            modelSides[] = {3, 1};
            hiddenSelections[] = {"camo"};
        };
    };
    class headgear_16 : ItemCore {
        scope = 2;
        displayName = "Irak SWAT Kaskı";
        model = "\A3\characters_f_Beta\INDEP\headgear_helmet_canvas";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_16_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 20;
            uniformModel = "\A3\characters_f_Beta\INDEP\headgear_helmet_canvas";
            modelSides[] = {3, 1};
            hiddenSelections[] = {"camo"};
        };
    };
    class headgear_17 : ItemCore {
        scope = 2;
        displayName = "Irak ISOF Kaskı";
        model = "\A3\characters_f\BLUFOR\headgear_b_helmet_light";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_17_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 30;
            uniformModel = "\A3\characters_f\BLUFOR\headgear_b_helmet_light";
            modelSides[] = {3, 1};
            hiddenSelections[] = {"camo"};
        };
    };
    class headgear_18 : ItemCore {
        scope = 2;
        displayName = "Irak Pilot Kaskı";
        model = "\A3\characters_f\Common\headgear_helmet_heli";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_18_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 20;
            uniformModel = "\A3\characters_f\Common\headgear_helmet_heli";
            modelSides[] = {3, 1};
            hiddenSelections[] = {"camo"};
        };
    };
    class headgear_19 : ItemCore {
        scope = 2;
        displayName = "PKK Kaskı (A)";
        model = "\A3\characters_f_Beta\INDEP\headgear_helmet_canvas";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_19_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 20;
            uniformModel = "\A3\characters_f_Beta\INDEP\headgear_helmet_canvas";
            modelSides[] = {3, 1};
            hiddenSelections[] = {"camo"};
        };
    };
    class headgear_20 : headgear_19 {
        displayName = "PKK Kaskı (Z)";
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_20_co.paa"};
    };
    class headgear_21 : ItemCore {
        scope = 2;
        displayName = "Kafa Bandı (Hamas)";
        model = "\z\ortadogu\Data\Headgear\headgear_21.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_21_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 2;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_21.p3d";
            modelSides[] = {6};
            hiddenSelections[] = {"camo"};
        };
    };
    class headgear_22 : headgear_21 {
        displayName = "Kafa Bandı (ISIS)";
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_22_co.paa"};
    };
    class headgear_23 : H_Shemag_olive {
        scope = 2;
        displayName = "Shemag (Kırmızı)";
        model = "\A3\Characters_F_Gamma\Guerrilla\headgear_shemagmask";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_23_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 6;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\A3\Characters_F_Gamma\Guerrilla\headgear_shemagmask";
            modelSides[] = {6};
            hiddenSelections[] = {"camo"};
        };
    };
    class headgear_24 : headgear_23 {
        displayName = "Shemag (Siyah)";
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_24_co.paa"};
    };
    class headgear_25 : ItemCore {
        scope = 2;
        displayName = "Pakol Şapkası";
        model = "\z\ortadogu\Data\Headgear\headgear_25.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_19_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 2;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_25.p3d";
            modelSides[] = {6};
            hiddenSelections[] = {"camo"};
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
};
