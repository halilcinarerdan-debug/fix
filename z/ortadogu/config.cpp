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
            "nvg_14", "nvg_15", "nvg_16",
            "backpack_1"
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
            "vest_2", "vest_3", "vest_6", "vest_7", "vest_9", "vest_10",
            "uniform_22", "uniform_23", "uniform_24", "uniform_25", "uniform_26", "uniform_27",
            "uniform_28", "uniform_29", "uniform_30", "uniform_31", "headgear_35", "headgear_36",
            "headgear_37", "headgear_38", "headgear_39", "headgear_40", "nvg_19", "nvg_20",
            "nvg_21", "glasses_1", "glasses_2", "glasses_3",
            "glasses_4", "nvg_22", "glasses_5", "glasses_6", "glasses_7", "glasses_8",
            "glasses_9", "glasses_10", "glasses_11", "glasses_12", "glasses_13", "glasses_14",
            "glasses_15", "glasses_16", "glasses_17", "glasses_18", "nvg_23", "glasses_19",
            "nvg_24", "glasses_20", "nvg_25", "glasses_21", "nvg_26", "glasses_22",
            "nvg_27", "glasses_23", "nvg_28", "glasses_24", "nvg_29", "glasses_25",
            "nvg_30", "glasses_26", "nvg_31", "glasses_27", "nvg_32", "glasses_28",
            "nvg_33", "glasses_29", "glasses_30", "glasses_31", "nvg_34", "glasses_32",
            "nvg_35", "glasses_33", "nvg_36", "glasses_34", "nvg_37", "glasses_35",
            "nvg_38", "glasses_36", "nvg_39", "glasses_37", "nvg_40", "headgear_41",
            "glasses_38", "headgear_42", "glasses_39", "headgear_43", "glasses_40", "headgear_44",
            "nvg_41", "headgear_45", "nvg_42", "headgear_46", "nvg_43", "headgear_47",
            "nvg_44", "glasses_41", "headgear_48", "nvg_45", "glasses_42", "headgear_49",
            "nvg_46", "glasses_43", "headgear_50", "nvg_47", "glasses_44", "headgear_51",
            "nvg_48", "glasses_45", "headgear_52", "nvg_49", "glasses_46", "headgear_53",
            "nvg_50", "glasses_47", "headgear_54", "nvg_51", "glasses_48", "headgear_55",
            "nvg_52", "glasses_49", "headgear_56", "nvg_53", "glasses_50", "headgear_57",
            "nvg_54", "glasses_51", "headgear_58", "nvg_55", "glasses_52", "headgear_59",
            "nvg_56", "glasses_53", "headgear_60", "nvg_57", "glasses_54", "headgear_61",
            "nvg_58", "glasses_55", "headgear_62", "nvg_59", "glasses_56", "headgear_63",
            "nvg_60", "glasses_57", "headgear_64", "nvg_61", "glasses_58", "headgear_65",
            "nvg_62", "glasses_59", "headgear_66", "nvg_63", "glasses_60", "headgear_67",
            "nvg_64", "glasses_61",
            "uniform_32", "uniform_33", "headgear_68", "vest_11", "vest_12", "glasses_62", "nvg_65"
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
    class B_Kitbag_rgr;
    class B_Soldier_F;
    class B_Soldier_base_F;

    // ---- GLOVES (bag based) ----
    class gloves_1 : Bag_Base {
        author = "Funny2333";
        displayName = "Eldiven 1";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_1_co.paa"};
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        scope = 2;
        scopeCurator = 2;
        maximumLoad = 320;
        mass = 10;
    };
    class gloves_2 : gloves_1 {
        displayName = "Eldiven 2";
        hiddenSelections[] = {"camo1"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_2_co.paa"};
    };
    class gloves_3 : gloves_1 {
        displayName = "Eldiven 3";
        hiddenSelections[] = {"camo2"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_3_co.paa"};
    };
    class gloves_4 : gloves_1 {
        displayName = "Eldiven 4";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_4_co.paa"};
    };
    class gloves_5 : gloves_1 {
        displayName = "Eldiven 5";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_5_co.paa"};
    };
    class gloves_6 : gloves_1 {
        displayName = "Eldiven 6";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_6_co.paa"};
    };
    class gloves_7 : gloves_1 {
        displayName = "Eldiven 7";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_7_co.paa"};
    };
    class gloves_8 : gloves_1 {
        displayName = "Eldiven 8";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_8_co.paa"};
    };
    class gloves_9 : gloves_1 {
        displayName = "Eldiven 9";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_9_co.paa"};
    };
    class gloves_10 : gloves_1 {
        displayName = "Eldiven 10";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_10_co.paa"};
    };
    class gloves_11 : gloves_1 {
        displayName = "Eldiven 11";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_11_co.paa"};
    };
    class gloves_12 : gloves_1 {
        displayName = "Eldiven 12";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_12_co.paa"};
    };
    class gloves_13 : Bag_Base {
        author = "Funny2333";
        displayName = "Eldiven 13";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_13_co.paa"};
        model = "\z\ortadogu\Data\Gloves\gloves_13.p3d";
        scope = 2;
        scopeCurator = 2;
        maximumLoad = 320;
        mass = 10;
    };
    class gloves_14 : gloves_13 {
        displayName = "Eldiven 14";
        hiddenSelections[] = {"camo1"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_14_co.paa"};
    };
    class gloves_15 : gloves_13 {
        displayName = "Eldiven 15";
        hiddenSelections[] = {"camo2"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_15_co.paa"};
    };
    class gloves_16 : gloves_13 {
        displayName = "Eldiven 16";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_16_co.paa"};
    };
    class gloves_17 : Bag_Base {
        author = "Funny2333";
        displayName = "Eldiven 17";
        model = "\z\ortadogu\Data\Gloves\gloves_17.p3d";
        scope = 2;
        scopeCurator = 2;
        maximumLoad = 320;
        mass = 10;
    };
    class gloves_18 : gloves_17 {
        displayName = "Eldiven 18";
        hiddenSelections[] = {"Camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_18_co.paa"};
    };

    // ---- NVG / GLASSES ----
    class nvg_14 : Bag_Base {
        author = "Funny2333";
        displayName = "NVG 14";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\NVG\nvg_14_co.paa"};
        model = "\z\ortadogu\Data\NVG\nvg_14.p3d";
        scope = 2;
        scopeCurator = 2;
        maximumLoad = 320;
        mass = 10;
    };
    class nvg_15 : nvg_14 {
        displayName = "NVG 15";
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\NVG\nvg_15_co.paa"};
    };
    class nvg_16 : nvg_14 {
        displayName = "NVG 16";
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
    class uniform_22_carrier : B_Soldier_base_F {
        scope = 1;
        model = "\z\ortadogu\Data\Uniforms\uniform_22.p3d";
        uniformClass = "uniform_22";
        hiddenSelections[] = { "camo1", "camo2", "camo3", "camo4", "camob" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Uniforms\tex_1\data\cyreg3\textures\camo1_co.paa", "\z\ortadogu\Data\Uniforms\tex_1\data\shared\camo2_co.paa", "\z\ortadogu\Data\Uniforms\tex_1\data\shared\camo3_co.paa", "\z\ortadogu\Data\Uniforms\tex_1\data\shared\camo4_co.paa", "\z\ortadogu\Data\Uniforms\tex_1\data\shared\patch_co.paa" };
    };
    class uniform_23_carrier : B_Soldier_F {
        scope = 1;
        model = "\z\ortadogu\Data\Uniforms\uniform_23.p3d";
        uniformClass = "uniform_23";
        hiddenSelections[] = {};
        hiddenSelectionsTextures[] = {};
    };
    class uniform_24_carrier : B_Soldier_F {
        scope = 1;
        model = "\z\ortadogu\Data\Uniforms\uniform_24.p3d";
        uniformClass = "uniform_24";
        hiddenSelections[] = { "" };
        hiddenSelectionsTextures[] = { "" };
    };
    class uniform_25_carrier : B_Soldier_F {
        scope = 1;
        model = "\z\ortadogu\Data\Uniforms\uniform_25.p3d";
        uniformClass = "uniform_25";
        hiddenSelections[] = { "" };
        hiddenSelectionsTextures[] = { "" };
    };
    class uniform_26_carrier : I_soldier_F {
        scope = 1;
        uniformClass = "uniform_26";
        hiddenSelections[] = { "Camo", "insignia" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Uniforms\tex_5\Gear\Uniforms\Data\USMilitia_Fall_clothing.paa" };
    };
    class uniform_27_carrier : B_Soldier_base_F {
        scope = 1;
        model = "\z\ortadogu\Data\Uniforms\uniform_27.p3d";
        uniformClass = "uniform_27";
        hiddenSelections[] = { "camo", "camo1", "camo2", "camo3" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Uniforms\tex_7\data\gl\gloves_black_co.paa", "\z\ortadogu\Data\Uniforms\tex_6\LOC\boots_B.paa", "\z\ortadogu\Data\Uniforms\tex_6\loc\zara\clothing_w_co.paa", "\z\ortadogu\Data\Uniforms\tex_6\loc\zara\flecktarn_winter_co.paa" };
        hiddenSelectionsMaterials[] = { "\z\ortadogu\Data\Uniforms\tex_7\data\gl\gloves.rvmat", "\z\ortadogu\Data\Uniforms\tex_6\LOC\boots.rvmat", "\z\ortadogu\Data\Uniforms\tex_6\loc\clothing.rvmat", "\z\ortadogu\Data\Uniforms\tex_6\LOC\flecktarn.rvmat" };
    };
    class uniform_28_carrier : B_Soldier_base_F {
        scope = 1;
        model = "\z\ortadogu\Data\Uniforms\uniform_28.p3d";
        uniformClass = "uniform_28";
        hiddenSelections[] = { "camo1", "camo2", "camo3" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Uniforms\tex_6\LOC\boots.paa", "\z\ortadogu\Data\Uniforms\tex_6\loc\zara\clothing_w_co.paa", "\z\ortadogu\Data\Uniforms\tex_6\loc\zara\flecktarn_winter_co.paa" };
        hiddenSelectionsMaterials[] = { "\z\ortadogu\Data\Uniforms\tex_6\LOC\boots.rvmat", "\z\ortadogu\Data\Uniforms\tex_6\loc\clothing.rvmat", "\z\ortadogu\Data\Uniforms\tex_6\LOC\flecktarn.rvmat" };
    };
    class uniform_29_carrier : B_Soldier_base_F {
        scope = 1;
        model = "\z\ortadogu\Data\Uniforms\uniform_29.p3d";
        uniformClass = "uniform_29";
        hiddenSelections[] = { "camo", "camo1", "camo2", "camo3" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Uniforms\tex_7\data\gl\gloves_black_co.paa", "\z\ortadogu\Data\Uniforms\tex_6\LOC\boots_B.paa", "\z\ortadogu\Data\Uniforms\tex_6\loc\zara\clothing_bu_co.paa", "\z\ortadogu\Data\Uniforms\tex_6\loc\zara\flecktarn_bu_co.paa" };
        hiddenSelectionsMaterials[] = { "\z\ortadogu\Data\Uniforms\tex_7\data\gl\gloves.rvmat", "\z\ortadogu\Data\Uniforms\tex_6\LOC\boots.rvmat", "\z\ortadogu\Data\Uniforms\tex_7\data\clothing.rvmat", "\z\ortadogu\Data\Uniforms\tex_7\data\flecktarn.rvmat" };
    };
    class uniform_30_carrier : B_Soldier_base_F {
        scope = 1;
        model = "\z\ortadogu\Data\Uniforms\uniform_30.p3d";
        uniformClass = "uniform_30";
        hiddenSelections[] = { "camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Uniforms\tex_7\data\tk\tak_soldier_rc_co.paa" };
        hiddenSelectionsMaterials[] = {};
    };
    class uniform_31_carrier : B_Soldier_base_F {
        scope = 1;
        model = "\z\ortadogu\Data\Uniforms\uniform_31.p3d";
        uniformClass = "uniform_31";
        hiddenSelections[] = { "camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Uniforms\tex_7\data\js\ins_lopotev_blk_co.paa" };
        hiddenSelectionsMaterials[] = {};
    };
    class backpack_1 : B_Kitbag_rgr {
        scope = 2;
        scopeCurator = 2;
        author = "Hiro16623";
        displayName = "Çanta 1";
        hiddenSelections[] = { "Camo", "insignia" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Backpack\tex_1\Data\backpack_fast_nanocamo_co.paa" };
    };
    class uniform_32_carrier : B_Soldier_base_F {
        scope = 1;
        model = "\z\ortadogu\Data\Uniforms\uniform_32.p3d";
        uniformClass = "uniform_32";
        hiddenSelections[] = { "yelek", "camo1", "belt", "boots", "pants" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Uniforms\tex_8\tx\pkkvest_tan_co.paa", "\z\ortadogu\Data\Uniforms\tex_8\tx\pkkgomlek_tan_co.paa", "\z\ortadogu\Data\Uniforms\tex_8\tx\belt_co.paa", "\z\ortadogu\Data\Uniforms\tex_8\tx\pkkbots.paa", "\z\ortadogu\Data\Uniforms\tex_8\tx\pkkpant_tan_co.paa" };
    };
    class uniform_33_carrier : B_Soldier_base_F {
        scope = 1;
        model = "\z\ortadogu\Data\Uniforms\uniform_33.p3d";
        uniformClass = "uniform_33";
        hiddenSelections[] = { "camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Uniforms\tex_9\tx\YPG_Uni_MC_co.paa" };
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
        displayName = "Uniforma 1";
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
        displayName = "Uniforma 2";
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
        displayName = "Uniforma 3";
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
        displayName = "Uniforma 4";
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
        displayName = "Uniforma 5";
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
        displayName = "Uniforma 6";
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
        displayName = "Uniforma 7";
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
        displayName = "Uniforma 11";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_universal_F.p3d";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_11_carrier";
            containerClass = "Supply40";
            mass = 40;
        };
    };
    class uniform_12 : uniform_11 {
        displayName = "Uniforma 12";
        class ItemInfo : ItemInfo {
            uniformClass = "uniform_12_carrier";
        };
    };
    class uniform_13 : uniform_11 {
        displayName = "Uniforma 13";
        class ItemInfo : ItemInfo {
            uniformClass = "uniform_13_carrier";
        };
    };
    class uniform_14 : Uniform_Base {
        scope = 2;
        scopeArsenal = 2;
        author = "Naanman";
        displayName = "Uniforma 14";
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
        displayName = "Uniforma 21";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_universal_F.p3d";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_21_carrier";
            containerClass = "Supply40";
            mass = 40;
        };
    };

    class uniform_22 : Uniform_Base {
        scope = 2;
        scopeArsenal = 2;
        author = "3DMA";
        displayName = "Uniforma 22";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_blufor_diver";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_22_carrier";
            containerClass = "Supply100";
            mass = 30;
        };
    };
    class uniform_23 : Uniform_Base {
        scope = 2;
        scopeArsenal = 2;
        author = "Gatekeep";
        displayName = "Uniforma 23";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_blufor_diver";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_23_carrier";
            containerClass = "Supply100";
            mass = 5;
        };
    };
    class uniform_24 : Uniform_Base {
        scope = 2;
        scopeArsenal = 2;
        author = "";
        displayName = "Uniforma 24";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_blufor_diver";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_24_carrier";
            containerClass = "Supply100";
            mass = 5;
        };
    };
    class uniform_25 : Uniform_Base {
        scope = 2;
        scopeArsenal = 2;
        author = "MUSHI";
        displayName = "Uniforma 25";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_blufor_diver";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_25_carrier";
            containerClass = "Supply100";
            mass = 5;
        };
    };
    class uniform_26 : Uniform_Base {
        scope = 2;
        scopeArsenal = 2;
        author = "Unknown";
        displayName = "Uniforma 26";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_blufor_diver";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_26_carrier";
            containerClass = "Supply20";
            mass = 80;
        };
    };
    class uniform_27 : Uniform_Base {
        scope = 2;
        scopeArsenal = 2;
        author = "Unknown";
        displayName = "Uniforma 27";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_blufor_diver";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_27_carrier";
            containerClass = "Supply40";
            mass = 40;
        };
    };
    class uniform_28 : Uniform_Base {
        scope = 2;
        scopeArsenal = 2;
        author = "Unknown";
        displayName = "Uniforma 28";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_blufor_diver";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_28_carrier";
            containerClass = "Supply40";
            mass = 40;
        };
    };
    class uniform_29 : Uniform_Base {
        scope = 2;
        scopeArsenal = 2;
        author = "Unknown";
        displayName = "Uniforma 29";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_blufor_diver";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_29_carrier";
            containerClass = "Supply40";
            mass = 40;
        };
    };
    class uniform_30 : Uniform_Base {
        scope = 2;
        scopeArsenal = 2;
        author = "Unknown";
        displayName = "Uniforma 30";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_blufor_diver";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_30_carrier";
            containerClass = "Supply40";
            mass = 40;
        };
    };
    class uniform_31 : Uniform_Base {
        scope = 2;
        scopeArsenal = 2;
        author = "Unknown";
        displayName = "Uniforma 31";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_blufor_diver";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_31_carrier";
            containerClass = "Supply40";
            mass = 40;
        };
    };

    // ---- VESTS ----
    class vest_1 : Vest_Camo_Base {
        scope = 2;
        displayName = "Yelek 1";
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
        displayName = "Yelek 2";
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
        displayName = "Yelek 3";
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
        displayName = "Yelek 6";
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
        displayName = "Yelek 7";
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
        displayName = "Yelek 9";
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
        displayName = "Yelek 10";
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
        displayName = "Başlık 1";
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
        displayName = "Başlık 2";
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
        displayName = "Başlık 3";
        model = "\z\ortadogu\Data\Headgear\headgear_3.p3d";
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_3.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
        };
    };
    class headgear_4 : headgear_3 {
        displayName = "Başlık 4";
        model = "\z\ortadogu\Data\Headgear\headgear_4.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_4.p3d";
        };
    };
    class headgear_5 : headgear_3 {
        displayName = "Başlık 5";
        model = "\z\ortadogu\Data\Headgear\headgear_5.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_5.p3d";
        };
    };
    class headgear_6 : headgear_3 {
        displayName = "Başlık 6";
        model = "\z\ortadogu\Data\Headgear\headgear_6.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_6.p3d";
        };
    };
    class headgear_7 : headgear_6 {
        displayName = "Başlık 7";
        model = "\z\ortadogu\Data\Headgear\headgear_7.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_7.p3d";
        };
    };
    class headgear_8 : headgear_6 {
        displayName = "Başlık 8";
        model = "\z\ortadogu\Data\Headgear\headgear_8.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_8.p3d";
        };
    };
    class headgear_9 : headgear_3 {
        displayName = "Başlık 9";
        model = "\z\ortadogu\Data\Headgear\headgear_9.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_9.p3d";
        };
    };
    class headgear_10 : headgear_9 {
        displayName = "Başlık 10";
        model = "\z\ortadogu\Data\Headgear\headgear_10.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_10.p3d";
        };
    };
    class headgear_11 : headgear_9 {
        displayName = "Başlık 11";
        model = "\z\ortadogu\Data\Headgear\headgear_11.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_11.p3d";
        };
    };
    class headgear_12 : headgear_3 {
        displayName = "Başlık 12";
        model = "\z\ortadogu\Data\Headgear\headgear_12.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_12.p3d";
        };
    };
    class headgear_13 : headgear_12 {
        displayName = "Başlık 13";
        model = "\z\ortadogu\Data\Headgear\headgear_13.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_13.p3d";
        };
    };
    class headgear_14 : headgear_12 {
        displayName = "Başlık 14";
        model = "\z\ortadogu\Data\Headgear\headgear_14.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_14.p3d";
        };
    };
    class headgear_15 : ItemCore {
        scope = 2;
        displayName = "Başlık 15";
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
        displayName = "Başlık 16";
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_16_co.paa"};
    };
    class headgear_17 : H_Shemag_olive {
        scope = 2;
        displayName = "Başlık 17";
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
        displayName = "Başlık 18";
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_18_co.paa"};
    };
    class headgear_19 : ItemCore {
        scope = 2;
        displayName = "Başlık 19";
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
        displayName = "Başlık 26";
        model = "\z\ortadogu\Data\Headgear\headgear_26.p3d";
        hiddenSelections[] = {"Camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_26_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 60; uniformModel = "\z\ortadogu\Data\Headgear\headgear_26.p3d"; modelSides[] = {3,1}; hiddenSelections[] = {"Camo"};
        };
    };
    class headgear_27 : ItemCore {
        scope = 2;
        displayName = "Başlık 27";
        model = "\z\ortadogu\Data\Headgear\headgear_27.p3d";
        hiddenSelections[] = {"Camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_27_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 60; uniformModel = "\z\ortadogu\Data\Headgear\headgear_27.p3d"; modelSides[] = {3,1}; hiddenSelections[] = {"Camo"};
        };
    };
    class headgear_28 : ItemCore {
        scope = 2;
        displayName = "Başlık 28";
        model = "\z\ortadogu\Data\Headgear\headgear_28.p3d";
        hiddenSelections[] = {"Camo", "camo1"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_28_co.paa", "\z\ortadogu\Data\Headgear\headgear_28_band_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 60; uniformModel = "\z\ortadogu\Data\Headgear\headgear_28.p3d"; modelSides[] = {3,1}; hiddenSelections[] = {"Camo", "camo1"};
        };
    };
    class headgear_29 : ItemCore {
        scope = 2;
        displayName = "Başlık 29";
        model = "\z\ortadogu\Data\Headgear\headgear_29.p3d";
        hiddenSelections[] = {"Camo", "camo1"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_29_co.paa", "\z\ortadogu\Data\Headgear\headgear_29_band_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 60; uniformModel = "\z\ortadogu\Data\Headgear\headgear_29.p3d"; modelSides[] = {3,1}; hiddenSelections[] = {"Camo", "camo1"};
        };
    };
    class headgear_30 : ItemCore {
        scope = 2;
        displayName = "Başlık 30";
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
        displayName = "Başlık 31";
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
        displayName = "Başlık 32";
        model = "\z\ortadogu\Data\armband_isis.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\armband_isis.p3d";
        };
    };
    class headgear_33 : headgear_3 {
        displayName = "Başlık 33";
        model = "\z\ortadogu\Data\armband_syria.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\armband_syria.p3d";
        };
    };
    class headgear_34 : H_HelmetB {
        author = "Giggs";
        scope = 2;
        weaponPoolAvailable = 1;
        displayName = "Başlık 34";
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

    class headgear_35 : ItemCore {
        scope = 2;
        weaponPoolAvailable = 1;
        displayName = "Başlık 35";
        hiddenSelections[] = { "camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Headgear\tex_1\Gear\Shemags\Data\hezbollah_co.paa" };
        model = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
        allowedFacewear[] = { "", 1 };
        class ItemInfo : HeadgearItem {
            mass = 10;
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
            allowedSlots[] = {801,901,701,605};
            modelSides[] = {6};
            armor = 0;
            passThrough = 1;
            hiddenSelections[] = { "camo" };
            hitpointName = "HitHead";
            type = 605;
        };
    };
    class headgear_36 : ItemCore {
        scope = 2;
        weaponPoolAvailable = 1;
        displayName = "Başlık 36";
        hiddenSelections[] = { "camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Headgear\tex_1\Gear\Shemags\Data\islamist_co.paa" };
        model = "\z\ortadogu\Data\Headgear\headgear_36.p3d";
        allowedFacewear[] = { "", 1 };
        class ItemInfo : HeadgearItem {
            mass = 10;
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_36.p3d";
            allowedSlots[] = { "UNIFORM_SLOT", "BACKPACK_SLOT", "VEST_SLOT", "HEADGEAR_SLOT" };
            modelSides[] = {6};
            armor = "0";
            passThrough = 1;
            hiddenSelections[] = { "camo" };
        };
    };
    class headgear_37 : ItemCore {
        scope = 2;
        weaponPoolAvailable = 1;
        displayName = "Başlık 37";
        hiddenSelections[] = { "camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Headgear\tex_1\Gear\Shemags\Data\liwaquds_co.paa" };
        model = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
        allowedFacewear[] = { "", 1 };
        class ItemInfo : HeadgearItem {
            mass = 10;
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
            allowedSlots[] = {801,901,701,605};
            modelSides[] = {6};
            armor = 0;
            passThrough = 1;
            hiddenSelections[] = { "camo" };
            hitpointName = "HitHead";
            type = 605;
        };
    };
    class headgear_38 : ItemCore {
        scope = 2;
        weaponPoolAvailable = 1;
        displayName = "Başlık 38";
        hiddenSelections[] = { "camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Headgear\tex_1\Gear\Shemags\Data\pij_co.paa" };
        model = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
        allowedFacewear[] = { "", 1 };
        class ItemInfo : HeadgearItem {
            mass = 10;
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
            allowedSlots[] = {801,901,701,605};
            modelSides[] = {6};
            armor = 0;
            passThrough = 1;
            hiddenSelections[] = { "camo" };
            hitpointName = "HitHead";
            type = 605;
        };
    };
    class headgear_39 : ItemCore {
        scope = 2;
        weaponPoolAvailable = 1;
        displayName = "Başlık 39";
        hiddenSelections[] = { "camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Headgear\tex_1\Gear\Shemags\Data\tehrik_co.paa" };
        model = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
        allowedFacewear[] = { "", 1 };
        class ItemInfo : HeadgearItem {
            mass = 10;
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
            allowedSlots[] = {801,901,701,605};
            modelSides[] = {6};
            armor = 0;
            passThrough = 1;
            hiddenSelections[] = { "camo" };
            hitpointName = "HitHead";
            type = 605;
        };
    };
    class headgear_40 : ItemCore {
        scope = 2;
        weaponPoolAvailable = 1;
        displayName = "Başlık 40";
        hiddenSelections[] = { "camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Headgear\tex_1\Gear\Shemags\Data\turkipat_co.paa" };
        model = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
        allowedFacewear[] = { "", 1 };
        class ItemInfo : HeadgearItem {
            mass = 10;
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
            allowedSlots[] = {801,901,701,605};
            modelSides[] = {6};
            armor = 0;
            passThrough = 1;
            hiddenSelections[] = { "camo" };
            hitpointName = "HitHead";
            type = 605;
        };
    };

    // ---- NVG / GLASSES ----
    class nvg_1 : NVGoggles {
        author = "simpel";
        picture = "\z\ortadogu\Data\NVG\nvg_1_ca.paa";
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 1";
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
        displayName = "NVG 2";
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
        displayName = "NVG 3";
        model = "\z\ortadogu\Data\Headgear\headgear_4.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_4.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_4.p3d";
        };
    };
    class nvg_4 : nvg_2 {
        displayName = "NVG 4";
        model = "\z\ortadogu\Data\Headgear\headgear_5.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_5.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_5.p3d";
        };
    };
    class nvg_5 : nvg_2 {
        displayName = "NVG 5";
        model = "\z\ortadogu\Data\Headgear\headgear_6.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_6.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_6.p3d";
        };
    };
    class nvg_6 : nvg_5 {
        displayName = "NVG 6";
        model = "\z\ortadogu\Data\Headgear\headgear_7.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_7.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_7.p3d";
        };
    };
    class nvg_7 : nvg_5 {
        displayName = "NVG 7";
        model = "\z\ortadogu\Data\Headgear\headgear_8.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_8.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_8.p3d";
        };
    };
    class nvg_8 : nvg_2 {
        displayName = "NVG 8";
        model = "\z\ortadogu\Data\Headgear\headgear_9.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_9.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_9.p3d";
        };
    };
    class nvg_9 : nvg_8 {
        displayName = "NVG 9";
        model = "\z\ortadogu\Data\Headgear\headgear_10.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_10.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_10.p3d";
        };
    };
    class nvg_10 : nvg_8 {
        displayName = "NVG 10";
        model = "\z\ortadogu\Data\Headgear\headgear_11.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_11.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_11.p3d";
        };
    };
    class nvg_11 : nvg_2 {
        displayName = "NVG 11";
        model = "\z\ortadogu\Data\Headgear\headgear_12.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_12.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_12.p3d";
        };
    };
    class nvg_12 : nvg_11 {
        displayName = "NVG 12";
        model = "\z\ortadogu\Data\Headgear\headgear_13.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_13.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_13.p3d";
        };
    };
    class nvg_13 : nvg_11 {
        displayName = "NVG 13";
        model = "\z\ortadogu\Data\Headgear\headgear_14.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_14.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_14.p3d";
        };
    };
    class nvg_17 : nvg_2 {
        displayName = "NVG 17";
        model = "\z\ortadogu\Data\armband_isis.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\armband_isis.p3d";
            modelOff = "\z\ortadogu\Data\armband_isis.p3d";
        };
    };
    class nvg_18 : nvg_2 {
        displayName = "NVG 18";
        model = "\z\ortadogu\Data\armband_syria.p3d";
        class ItemInfo : ItemInfo {
            uniformModel = "\z\ortadogu\Data\armband_syria.p3d";
            modelOff = "\z\ortadogu\Data\armband_syria.p3d";
        };
    };
    class nvg_19 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 19";
        model = "\z\ortadogu\Data\NVG\nvg_19.p3d";
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            uniformModel = "\z\ortadogu\Data\NVG\nvg_19_u.p3d";
            modelOff = "\z\ortadogu\Data\NVG\nvg_19.p3d";
            mass = 2;
        };
    };
    class nvg_20 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 20";
        model = "\z\ortadogu\Data\NVG\nvg_20.p3d";
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            uniformModel = "\z\ortadogu\Data\NVG\nvg_20_u.p3d";
            modelOff = "\z\ortadogu\Data\NVG\nvg_20.p3d";
            mass = 2;
        };
    };
    class nvg_21 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 21";
        model = "\z\ortadogu\Data\NVG\nvg_21.p3d";
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            uniformModel = "\z\ortadogu\Data\NVG\nvg_21_u.p3d";
            modelOff = "\z\ortadogu\Data\NVG\nvg_21.p3d";
            mass = 2;
        };
    };
    class nvg_22 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 22 (Başlık 1)";
        model = "\A3\Characters_F_Gamma\Guerrilla\headgear_shemagmask";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_1_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\A3\Characters_F_Gamma\Guerrilla\headgear_shemagmask";
            modelOff = "\A3\Characters_F_Gamma\Guerrilla\headgear_shemagmask";
            hiddenSelections[] = {"camo"};
        };
    };
    class nvg_23 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 23 (Başlık 15)";
        model = "\z\ortadogu\Data\Headgear\headgear_15.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_15_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_15.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_15.p3d";
            hiddenSelections[] = {"camo"};
        };
    };
    class nvg_24 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 24 (Başlık 16)";
        model = "\z\ortadogu\Data\Headgear\headgear_15.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_16_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_15.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_15.p3d";
            hiddenSelections[] = {"camo"};
        };
    };
    class nvg_25 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 25 (Başlık 17)";
        model = "\A3\Characters_F_Gamma\Guerrilla\headgear_shemagmask";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_17_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\A3\Characters_F_Gamma\Guerrilla\headgear_shemagmask";
            modelOff = "\A3\Characters_F_Gamma\Guerrilla\headgear_shemagmask";
            hiddenSelections[] = {"camo"};
        };
    };
    class nvg_26 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 26 (Başlık 18)";
        model = "\A3\Characters_F_Gamma\Guerrilla\headgear_shemagmask";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_18_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\A3\Characters_F_Gamma\Guerrilla\headgear_shemagmask";
            modelOff = "\A3\Characters_F_Gamma\Guerrilla\headgear_shemagmask";
            hiddenSelections[] = {"camo"};
        };
    };
    class nvg_27 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 27 (Başlık 19)";
        model = "\z\ortadogu\Data\Headgear\headgear_19.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_12_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_19.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_19.p3d";
            hiddenSelections[] = {"camo"};
        };
    };
    class nvg_28 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 28 (Başlık 26)";
        model = "\z\ortadogu\Data\Headgear\headgear_26.p3d";
        hiddenSelections[] = {"Camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_26_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_26.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_26.p3d";
            hiddenSelections[] = {"Camo"};
        };
    };
    class nvg_29 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 29 (Başlık 27)";
        model = "\z\ortadogu\Data\Headgear\headgear_27.p3d";
        hiddenSelections[] = {"Camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_27_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_27.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_27.p3d";
            hiddenSelections[] = {"Camo"};
        };
    };
    class nvg_30 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 30 (Başlık 28)";
        model = "\z\ortadogu\Data\Headgear\headgear_28.p3d";
        hiddenSelections[] = {"Camo", "camo1"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_28_co.paa", "\z\ortadogu\Data\Headgear\headgear_28_band_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_28.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_28.p3d";
            hiddenSelections[] = {"Camo", "camo1"};
        };
    };
    class nvg_31 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 31 (Başlık 29)";
        model = "\z\ortadogu\Data\Headgear\headgear_29.p3d";
        hiddenSelections[] = {"Camo", "camo1"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_29_co.paa", "\z\ortadogu\Data\Headgear\headgear_29_band_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_29.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_29.p3d";
            hiddenSelections[] = {"Camo", "camo1"};
        };
    };
    class nvg_32 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 32 (Başlık 30)";
        model = "\z\ortadogu\Data\Headgear\headgear_30.p3d";
        hiddenSelections[] = {"Camo", "camo1"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_30_co.paa", "\z\ortadogu\Data\Headgear\headgear_30_band_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_30.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_30.p3d";
            hiddenSelections[] = {"Camo", "camo1"};
        };
    };
    class nvg_33 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 33 (Başlık 31)";
        model = "\z\ortadogu\Data\Headgear\headgear_31.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_31_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_31.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_31.p3d";
            hiddenSelections[] = {"camo"};
        };
    };
    class nvg_34 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 34 (Başlık 34)";
        model = "\z\ortadogu\Data\Headgear\headgear_34.p3d";
        hiddenSelections[] = {""};
        hiddenSelectionsTextures[] = {""};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_34.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_34.p3d";
            hiddenSelections[] = {""};
        };
    };
    class nvg_35 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 35 (Başlık 35)";
        model = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
        hiddenSelections[] = { "camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Headgear\tex_1\Gear\Shemags\Data\hezbollah_co.paa" };
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
            hiddenSelections[] = { "camo" };
        };
    };
    class nvg_36 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 36 (Başlık 36)";
        model = "\z\ortadogu\Data\Headgear\headgear_36.p3d";
        hiddenSelections[] = { "camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Headgear\tex_1\Gear\Shemags\Data\islamist_co.paa" };
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_36.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_36.p3d";
            hiddenSelections[] = { "camo" };
        };
    };
    class nvg_37 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 37 (Başlık 37)";
        model = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
        hiddenSelections[] = { "camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Headgear\tex_1\Gear\Shemags\Data\liwaquds_co.paa" };
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
            hiddenSelections[] = { "camo" };
        };
    };
    class nvg_38 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 38 (Başlık 38)";
        model = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
        hiddenSelections[] = { "camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Headgear\tex_1\Gear\Shemags\Data\pij_co.paa" };
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
            hiddenSelections[] = { "camo" };
        };
    };
    class nvg_39 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 39 (Başlık 39)";
        model = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
        hiddenSelections[] = { "camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Headgear\tex_1\Gear\Shemags\Data\tehrik_co.paa" };
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
            hiddenSelections[] = { "camo" };
        };
    };
    class nvg_40 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 40 (Başlık 40)";
        model = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
        hiddenSelections[] = { "camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Headgear\tex_1\Gear\Shemags\Data\turkipat_co.paa" };
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
            hiddenSelections[] = { "camo" };
        };
    };
    class headgear_41 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 41 (NVG 19)";
        model = "\z\ortadogu\Data\NVG\nvg_19.p3d";
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\NVG\nvg_19.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
        };
    };
    class headgear_42 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 42 (NVG 20)";
        model = "\z\ortadogu\Data\NVG\nvg_20.p3d";
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\NVG\nvg_20.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
        };
    };
    class headgear_43 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 43 (NVG 21)";
        model = "\z\ortadogu\Data\NVG\nvg_21.p3d";
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\NVG\nvg_21.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
        };
    };
    class headgear_44 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 44 (Gözlük 1)";
        model = "\z\ortadogu\Data\Glasses\glasses_1.p3d";
        hiddenSelections[] = { "Camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Glasses\tex_1\Ghillie\ghillie_threads_ard_ca.paa" };
        hiddenSelectionsMaterials[] = { "\z\ortadogu\Data\Glasses\tex_1\Ghillie\ghillie_threads.rvmat" };
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Glasses\glasses_1.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = { "Camo" };
        };
    };
    class nvg_41 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 41 (Gözlük 1)";
        model = "\z\ortadogu\Data\Glasses\glasses_1.p3d";
        hiddenSelections[] = { "Camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Glasses\tex_1\Ghillie\ghillie_threads_ard_ca.paa" };
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Glasses\glasses_1.p3d";
            modelOff = "\z\ortadogu\Data\Glasses\glasses_1.p3d";
            hiddenSelections[] = { "Camo" };
        };
    };
    class headgear_45 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 45 (Gözlük 2)";
        model = "\z\ortadogu\Data\Glasses\glasses_1.p3d";
        hiddenSelections[] = { "Camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Glasses\tex_1\Ghillie\ghillie_threads_lsh_ca.paa" };
        hiddenSelectionsMaterials[] = { "\z\ortadogu\Data\Glasses\tex_1\Ghillie\ghillie_threads.rvmat" };
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Glasses\glasses_1.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = { "Camo" };
        };
    };
    class nvg_42 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 42 (Gözlük 2)";
        model = "\z\ortadogu\Data\Glasses\glasses_1.p3d";
        hiddenSelections[] = { "Camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Glasses\tex_1\Ghillie\ghillie_threads_lsh_ca.paa" };
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Glasses\glasses_1.p3d";
            modelOff = "\z\ortadogu\Data\Glasses\glasses_1.p3d";
            hiddenSelections[] = { "Camo" };
        };
    };
    class headgear_46 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 46 (Gözlük 3)";
        model = "\z\ortadogu\Data\Glasses\glasses_1.p3d";
        hiddenSelections[] = { "Camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Glasses\tex_1\Ghillie\ghillie_threads_wht_ca.paa" };
        hiddenSelectionsMaterials[] = { "\z\ortadogu\Data\Glasses\tex_1\Ghillie\ghillie_threads.rvmat" };
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Glasses\glasses_1.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = { "Camo" };
        };
    };
    class nvg_43 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 43 (Gözlük 3)";
        model = "\z\ortadogu\Data\Glasses\glasses_1.p3d";
        hiddenSelections[] = { "Camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Glasses\tex_1\Ghillie\ghillie_threads_wht_ca.paa" };
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Glasses\glasses_1.p3d";
            modelOff = "\z\ortadogu\Data\Glasses\glasses_1.p3d";
            hiddenSelections[] = { "Camo" };
        };
    };
    class headgear_47 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 47 (Eldiven 1)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_1_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = {"camo"};
        };
    };
    class nvg_44 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 44 (Eldiven 1)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_1_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            modelOff = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            hiddenSelections[] = {"camo"};
        };
    };
    class headgear_48 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 48 (Eldiven 2)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camo1"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_2_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = {"camo1"};
        };
    };
    class nvg_45 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 45 (Eldiven 2)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camo1"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_2_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            modelOff = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            hiddenSelections[] = {"camo1"};
        };
    };
    class headgear_49 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 49 (Eldiven 3)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camo2"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_3_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = {"camo2"};
        };
    };
    class nvg_46 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 46 (Eldiven 3)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camo2"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_3_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            modelOff = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            hiddenSelections[] = {"camo2"};
        };
    };
    class headgear_50 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 50 (Eldiven 4)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_4_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = {"camob"};
        };
    };
    class nvg_47 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 47 (Eldiven 4)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_4_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            modelOff = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            hiddenSelections[] = {"camob"};
        };
    };
    class headgear_51 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 51 (Eldiven 5)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_5_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = {"camob"};
        };
    };
    class nvg_48 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 48 (Eldiven 5)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_5_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            modelOff = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            hiddenSelections[] = {"camob"};
        };
    };
    class headgear_52 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 52 (Eldiven 6)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_6_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = {"camob"};
        };
    };
    class nvg_49 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 49 (Eldiven 6)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_6_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            modelOff = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            hiddenSelections[] = {"camob"};
        };
    };
    class headgear_53 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 53 (Eldiven 7)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_7_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = {"camob"};
        };
    };
    class nvg_50 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 50 (Eldiven 7)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_7_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            modelOff = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            hiddenSelections[] = {"camob"};
        };
    };
    class headgear_54 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 54 (Eldiven 8)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_8_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = {"camob"};
        };
    };
    class nvg_51 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 51 (Eldiven 8)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_8_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            modelOff = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            hiddenSelections[] = {"camob"};
        };
    };
    class headgear_55 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 55 (Eldiven 9)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_9_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = {"camob"};
        };
    };
    class nvg_52 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 52 (Eldiven 9)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_9_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            modelOff = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            hiddenSelections[] = {"camob"};
        };
    };
    class headgear_56 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 56 (Eldiven 10)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_10_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = {"camob"};
        };
    };
    class nvg_53 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 53 (Eldiven 10)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_10_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            modelOff = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            hiddenSelections[] = {"camob"};
        };
    };
    class headgear_57 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 57 (Eldiven 11)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_11_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = {"camob"};
        };
    };
    class nvg_54 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 54 (Eldiven 11)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_11_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            modelOff = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            hiddenSelections[] = {"camob"};
        };
    };
    class headgear_58 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 58 (Eldiven 12)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_12_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = {"camob"};
        };
    };
    class nvg_55 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 55 (Eldiven 12)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_12_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            modelOff = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
            hiddenSelections[] = {"camob"};
        };
    };
    class headgear_59 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 59 (Eldiven 13)";
        model = "\z\ortadogu\Data\Gloves\gloves_13.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_13_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_13.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = {"camo"};
        };
    };
    class nvg_56 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 56 (Eldiven 13)";
        model = "\z\ortadogu\Data\Gloves\gloves_13.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_13_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_13.p3d";
            modelOff = "\z\ortadogu\Data\Gloves\gloves_13.p3d";
            hiddenSelections[] = {"camo"};
        };
    };
    class headgear_60 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 60 (Eldiven 14)";
        model = "\z\ortadogu\Data\Gloves\gloves_13.p3d";
        hiddenSelections[] = {"camo1"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_14_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_13.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = {"camo1"};
        };
    };
    class nvg_57 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 57 (Eldiven 14)";
        model = "\z\ortadogu\Data\Gloves\gloves_13.p3d";
        hiddenSelections[] = {"camo1"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_14_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_13.p3d";
            modelOff = "\z\ortadogu\Data\Gloves\gloves_13.p3d";
            hiddenSelections[] = {"camo1"};
        };
    };
    class headgear_61 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 61 (Eldiven 15)";
        model = "\z\ortadogu\Data\Gloves\gloves_13.p3d";
        hiddenSelections[] = {"camo2"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_15_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_13.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = {"camo2"};
        };
    };
    class nvg_58 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 58 (Eldiven 15)";
        model = "\z\ortadogu\Data\Gloves\gloves_13.p3d";
        hiddenSelections[] = {"camo2"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_15_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_13.p3d";
            modelOff = "\z\ortadogu\Data\Gloves\gloves_13.p3d";
            hiddenSelections[] = {"camo2"};
        };
    };
    class headgear_62 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 62 (Eldiven 16)";
        model = "\z\ortadogu\Data\Gloves\gloves_13.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_16_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_13.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = {"camob"};
        };
    };
    class nvg_59 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 59 (Eldiven 16)";
        model = "\z\ortadogu\Data\Gloves\gloves_13.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_16_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_13.p3d";
            modelOff = "\z\ortadogu\Data\Gloves\gloves_13.p3d";
            hiddenSelections[] = {"camob"};
        };
    };
    class headgear_63 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 63 (Eldiven 17)";
        model = "\z\ortadogu\Data\Gloves\gloves_17.p3d";
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_17.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
        };
    };
    class nvg_60 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 60 (Eldiven 17)";
        model = "\z\ortadogu\Data\Gloves\gloves_17.p3d";
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_17.p3d";
            modelOff = "\z\ortadogu\Data\Gloves\gloves_17.p3d";
        };
    };
    class headgear_64 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 64 (Eldiven 18)";
        model = "\z\ortadogu\Data\Gloves\gloves_17.p3d";
        hiddenSelections[] = {"Camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_18_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_17.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = {"Camo"};
        };
    };
    class nvg_61 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 61 (Eldiven 18)";
        model = "\z\ortadogu\Data\Gloves\gloves_17.p3d";
        hiddenSelections[] = {"Camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_18_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Gloves\gloves_17.p3d";
            modelOff = "\z\ortadogu\Data\Gloves\gloves_17.p3d";
            hiddenSelections[] = {"Camo"};
        };
    };
    class headgear_65 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 65 (NVG 14)";
        model = "\z\ortadogu\Data\NVG\nvg_14.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\NVG\nvg_14_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\NVG\nvg_14.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = {"camo"};
        };
    };
    class nvg_62 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 62 (NVG 14)";
        model = "\z\ortadogu\Data\NVG\nvg_14.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\NVG\nvg_14_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\NVG\nvg_14.p3d";
            modelOff = "\z\ortadogu\Data\NVG\nvg_14.p3d";
            hiddenSelections[] = {"camo"};
        };
    };
    class headgear_66 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 66 (NVG 15)";
        model = "\z\ortadogu\Data\NVG\nvg_14.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\NVG\nvg_15_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\NVG\nvg_14.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = {"camo"};
        };
    };
    class nvg_63 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 63 (NVG 15)";
        model = "\z\ortadogu\Data\NVG\nvg_14.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\NVG\nvg_15_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\NVG\nvg_14.p3d";
            modelOff = "\z\ortadogu\Data\NVG\nvg_14.p3d";
            hiddenSelections[] = {"camo"};
        };
    };
    class headgear_67 : ItemCore {
        scope = 2;
        scopeCurator = 2;
        displayName = "Başlık 67 (NVG 16)";
        model = "\z\ortadogu\Data\NVG\nvg_14.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\NVG\nvg_16_co.paa"};
        class ItemInfo : HeadgearItem {
            mass = 1;
            allowedSlots[] = {801, 901, 701, 605};
            uniformModel = "\z\ortadogu\Data\NVG\nvg_14.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = {"camo"};
        };
    };
    class nvg_64 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 64 (NVG 16)";
        model = "\z\ortadogu\Data\NVG\nvg_14.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\NVG\nvg_16_co.paa"};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\NVG\nvg_14.p3d";
            modelOff = "\z\ortadogu\Data\NVG\nvg_14.p3d";
            hiddenSelections[] = {"camo"};
        };
    };
    class uniform_32 : Uniform_Base {
        scope = 2;
        scopeArsenal = 2;
        author = "YGZ&Scary";
        displayName = "Uniforma 32";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_blufor_diver";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_32_carrier";
            containerClass = "Supply400";
            mass = 150;
        };
    };
    class uniform_33 : Uniform_Base {
        scope = 2;
        scopeArsenal = 2;
        author = "YGZ&Scary";
        displayName = "Uniforma 33";
        model = "\A3\Characters_F\Common\Suitpacks\suitpack_blufor_diver";
        class ItemInfo : UniformItem {
            uniformModel = "-";
            uniformClass = "uniform_33_carrier";
            containerClass = "Supply400";
            mass = 10;
        };
    };
    class headgear_68 : ItemCore {
        scope = 2;
        weaponPoolAvailable = 1;
        author = "YGZ&Scary";
        displayName = "Başlık 68";
        model = "\z\ortadogu\Data\Headgear\headgear_68.p3d";
        hiddenSelections[] = { "" };
        hiddenSelectionsTextures[] = { "" };
        class ItemInfo : HeadgearItem {
            mass = 40;
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_68.p3d";
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = { "" };
            class HitpointsProtectionInfo {
                class Head {
                    hitPointName = "HitHead";
                    armor = 9;
                    passThrough = 0.5;
                };
            };
        };
    };
    class vest_11 : Vest_Camo_Base {
        author = "YGZ&Scary";
        scope = 2;
        weaponPoolAvailable = 1;
        displayName = "Yelek 11";
        model = "\z\ortadogu\Data\Vests\vest_11.p3d";
        hiddenSelections[] = {""};
        hiddenSelectionsTextures[] = {""};
        class ItemInfo : VestItem {
            uniformModel = "\z\ortadogu\Data\Vests\vest_11.p3d";
            containerClass = "Supply500";
            mass = 50;
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = {""};
            class HitpointsProtectionInfo {
                class Chest { hitpointName="HitChest"; armor=16; passThrough=0.3; };
                class Diaphragm { hitpointName="HitDiaphragm"; armor=16; passThrough=0.3; };
                class Abdomen { hitpointName="HitAbdomen"; armor=16; passThrough=0.3; };
                class Body { hitpointName="HitBody"; passThrough=0.3; };
            };
        };
    };
    class vest_12 : Vest_Camo_Base {
        author = "YGZ&Scary";
        scope = 2;
        weaponPoolAvailable = 1;
        displayName = "Yelek 12";
        model = "\z\ortadogu\Data\Vests\vest_12.p3d";
        hiddenSelections[] = {""};
        hiddenSelectionsTextures[] = {""};
        class ItemInfo : VestItem {
            uniformModel = "\z\ortadogu\Data\Vests\vest_12.p3d";
            containerClass = "Supply500";
            mass = 50;
            modelSides[] = {3, 1, 2, 0, 4, 5, 6};
            hiddenSelections[] = {""};
            class HitpointsProtectionInfo {
                class Chest { hitpointName="HitChest"; armor=16; passThrough=0.3; };
                class Diaphragm { hitpointName="HitDiaphragm"; armor=16; passThrough=0.3; };
                class Abdomen { hitpointName="HitAbdomen"; armor=16; passThrough=0.3; };
                class Body { hitpointName="HitBody"; passThrough=0.3; };
            };
        };
    };
    class nvg_65 : NVGoggles {
        scope = 2;
        scopeCurator = 2;
        displayName = "NVG 65 (Başlık 68)";
        model = "\z\ortadogu\Data\Headgear\headgear_68.p3d";
        hiddenSelections[] = {""};
        hiddenSelectionsTextures[] = {""};
        modelOptics = "\A3\Weapons_F\empty";
        visionMode[] = {"Normal", "Normal"};
        class ItemInfo : ItemInfo {
            type = 616;
            hmdType = 0;
            mass = 1;
            uniformModel = "\z\ortadogu\Data\Headgear\headgear_68.p3d";
            modelOff = "\z\ortadogu\Data\Headgear\headgear_68.p3d";
            hiddenSelections[] = {""};
        };
    };
};

class CfgGlasses
{
    class G_Tactical_Clear;

    class glasses_1 : G_Tactical_Clear {
        scope = 2;
        author = "Louetta";
        displayName = "Gözlük 1";
        model = "\z\ortadogu\Data\Glasses\glasses_1.p3d";
        hiddenSelections[] = { "Camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Glasses\tex_1\Ghillie\ghillie_threads_ard_ca.paa" };
        hiddenSelectionsMaterials[] = { "\z\ortadogu\Data\Glasses\tex_1\Ghillie\ghillie_threads.rvmat" };
    };
    class glasses_2 : G_Tactical_Clear {
        scope = 2;
        author = "Louetta";
        displayName = "Gözlük 2";
        model = "\z\ortadogu\Data\Glasses\glasses_1.p3d";
        hiddenSelections[] = { "Camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Glasses\tex_1\Ghillie\ghillie_threads_lsh_ca.paa" };
        hiddenSelectionsMaterials[] = { "\z\ortadogu\Data\Glasses\tex_1\Ghillie\ghillie_threads.rvmat" };
    };
    class glasses_3 : G_Tactical_Clear {
        scope = 2;
        author = "JhowMottAA";
        displayName = "Gözlük 3";
        model = "\z\ortadogu\Data\Glasses\glasses_1.p3d";
        hiddenSelections[] = { "Camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Glasses\tex_1\Ghillie\ghillie_threads_wht_ca.paa" };
        hiddenSelectionsMaterials[] = { "\z\ortadogu\Data\Glasses\tex_1\Ghillie\ghillie_threads.rvmat" };
    };
    class glasses_4 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 4 (Başlık 1)";
        model = "\A3\Characters_F_Gamma\Guerrilla\headgear_shemagmask";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_1_co.paa"};
    };
    class glasses_5 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 5 (Başlık 2)";
        model = "\z\ortadogu\Data\Headgear\headgear_2.p3d";
    };
    class glasses_6 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 6 (Başlık 3)";
        model = "\z\ortadogu\Data\Headgear\headgear_3.p3d";
    };
    class glasses_7 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 7 (Başlık 4)";
        model = "\z\ortadogu\Data\Headgear\headgear_4.p3d";
    };
    class glasses_8 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 8 (Başlık 5)";
        model = "\z\ortadogu\Data\Headgear\headgear_5.p3d";
    };
    class glasses_9 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 9 (Başlık 6)";
        model = "\z\ortadogu\Data\Headgear\headgear_6.p3d";
    };
    class glasses_10 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 10 (Başlık 7)";
        model = "\z\ortadogu\Data\Headgear\headgear_7.p3d";
    };
    class glasses_11 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 11 (Başlık 8)";
        model = "\z\ortadogu\Data\Headgear\headgear_8.p3d";
    };
    class glasses_12 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 12 (Başlık 9)";
        model = "\z\ortadogu\Data\Headgear\headgear_9.p3d";
    };
    class glasses_13 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 13 (Başlık 10)";
        model = "\z\ortadogu\Data\Headgear\headgear_10.p3d";
    };
    class glasses_14 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 14 (Başlık 11)";
        model = "\z\ortadogu\Data\Headgear\headgear_11.p3d";
    };
    class glasses_15 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 15 (Başlık 12)";
        model = "\z\ortadogu\Data\Headgear\headgear_12.p3d";
    };
    class glasses_16 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 16 (Başlık 13)";
        model = "\z\ortadogu\Data\Headgear\headgear_13.p3d";
    };
    class glasses_17 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 17 (Başlık 14)";
        model = "\z\ortadogu\Data\Headgear\headgear_14.p3d";
    };
    class glasses_18 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 18 (Başlık 15)";
        model = "\z\ortadogu\Data\Headgear\headgear_15.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_15_co.paa"};
    };
    class glasses_19 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 19 (Başlık 16)";
        model = "\z\ortadogu\Data\Headgear\headgear_15.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_16_co.paa"};
    };
    class glasses_20 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 20 (Başlık 17)";
        model = "\A3\Characters_F_Gamma\Guerrilla\headgear_shemagmask";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_17_co.paa"};
    };
    class glasses_21 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 21 (Başlık 18)";
        model = "\A3\Characters_F_Gamma\Guerrilla\headgear_shemagmask";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_18_co.paa"};
    };
    class glasses_22 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 22 (Başlık 19)";
        model = "\z\ortadogu\Data\Headgear\headgear_19.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Uniforms\uniform_12_co.paa"};
    };
    class glasses_23 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 23 (Başlık 26)";
        model = "\z\ortadogu\Data\Headgear\headgear_26.p3d";
        hiddenSelections[] = {"Camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_26_co.paa"};
    };
    class glasses_24 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 24 (Başlık 27)";
        model = "\z\ortadogu\Data\Headgear\headgear_27.p3d";
        hiddenSelections[] = {"Camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_27_co.paa"};
    };
    class glasses_25 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 25 (Başlık 28)";
        model = "\z\ortadogu\Data\Headgear\headgear_28.p3d";
        hiddenSelections[] = {"Camo", "camo1"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_28_co.paa", "\z\ortadogu\Data\Headgear\headgear_28_band_co.paa"};
    };
    class glasses_26 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 26 (Başlık 29)";
        model = "\z\ortadogu\Data\Headgear\headgear_29.p3d";
        hiddenSelections[] = {"Camo", "camo1"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_29_co.paa", "\z\ortadogu\Data\Headgear\headgear_29_band_co.paa"};
    };
    class glasses_27 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 27 (Başlık 30)";
        model = "\z\ortadogu\Data\Headgear\headgear_30.p3d";
        hiddenSelections[] = {"Camo", "camo1"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_30_co.paa", "\z\ortadogu\Data\Headgear\headgear_30_band_co.paa"};
    };
    class glasses_28 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 28 (Başlık 31)";
        model = "\z\ortadogu\Data\Headgear\headgear_31.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Headgear\headgear_31_co.paa"};
    };
    class glasses_29 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 29 (Başlık 32)";
        model = "\z\ortadogu\Data\armband_isis.p3d";
    };
    class glasses_30 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 30 (Başlık 33)";
        model = "\z\ortadogu\Data\armband_syria.p3d";
    };
    class glasses_31 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 31 (Başlık 34)";
        model = "\z\ortadogu\Data\Headgear\headgear_34.p3d";
        hiddenSelections[] = {""};
        hiddenSelectionsTextures[] = {""};
    };
    class glasses_32 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 32 (Başlık 35)";
        model = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
        hiddenSelections[] = { "camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Headgear\tex_1\Gear\Shemags\Data\hezbollah_co.paa" };
    };
    class glasses_33 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 33 (Başlık 36)";
        model = "\z\ortadogu\Data\Headgear\headgear_36.p3d";
        hiddenSelections[] = { "camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Headgear\tex_1\Gear\Shemags\Data\islamist_co.paa" };
    };
    class glasses_34 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 34 (Başlık 37)";
        model = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
        hiddenSelections[] = { "camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Headgear\tex_1\Gear\Shemags\Data\liwaquds_co.paa" };
    };
    class glasses_35 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 35 (Başlık 38)";
        model = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
        hiddenSelections[] = { "camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Headgear\tex_1\Gear\Shemags\Data\pij_co.paa" };
    };
    class glasses_36 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 36 (Başlık 39)";
        model = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
        hiddenSelections[] = { "camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Headgear\tex_1\Gear\Shemags\Data\tehrik_co.paa" };
    };
    class glasses_37 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 37 (Başlık 40)";
        model = "\z\ortadogu\Data\Headgear\headgear_35.p3d";
        hiddenSelections[] = { "camo" };
        hiddenSelectionsTextures[] = { "\z\ortadogu\Data\Headgear\tex_1\Gear\Shemags\Data\turkipat_co.paa" };
    };
    class glasses_38 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 38 (NVG 19)";
        model = "\z\ortadogu\Data\NVG\nvg_19.p3d";
    };
    class glasses_39 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 39 (NVG 20)";
        model = "\z\ortadogu\Data\NVG\nvg_20.p3d";
    };
    class glasses_40 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 40 (NVG 21)";
        model = "\z\ortadogu\Data\NVG\nvg_21.p3d";
    };
    class glasses_41 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 41 (Eldiven 1)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_1_co.paa"};
    };
    class glasses_42 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 42 (Eldiven 2)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camo1"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_2_co.paa"};
    };
    class glasses_43 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 43 (Eldiven 3)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camo2"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_3_co.paa"};
    };
    class glasses_44 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 44 (Eldiven 4)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_4_co.paa"};
    };
    class glasses_45 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 45 (Eldiven 5)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_5_co.paa"};
    };
    class glasses_46 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 46 (Eldiven 6)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_6_co.paa"};
    };
    class glasses_47 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 47 (Eldiven 7)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_7_co.paa"};
    };
    class glasses_48 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 48 (Eldiven 8)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_8_co.paa"};
    };
    class glasses_49 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 49 (Eldiven 9)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_9_co.paa"};
    };
    class glasses_50 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 50 (Eldiven 10)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_10_co.paa"};
    };
    class glasses_51 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 51 (Eldiven 11)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_11_co.paa"};
    };
    class glasses_52 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 52 (Eldiven 12)";
        model = "\z\ortadogu\Data\Gloves\gloves_1.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_12_co.paa"};
    };
    class glasses_53 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 53 (Eldiven 13)";
        model = "\z\ortadogu\Data\Gloves\gloves_13.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_13_co.paa"};
    };
    class glasses_54 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 54 (Eldiven 14)";
        model = "\z\ortadogu\Data\Gloves\gloves_13.p3d";
        hiddenSelections[] = {"camo1"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_14_co.paa"};
    };
    class glasses_55 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 55 (Eldiven 15)";
        model = "\z\ortadogu\Data\Gloves\gloves_13.p3d";
        hiddenSelections[] = {"camo2"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_15_co.paa"};
    };
    class glasses_56 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 56 (Eldiven 16)";
        model = "\z\ortadogu\Data\Gloves\gloves_13.p3d";
        hiddenSelections[] = {"camob"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_16_co.paa"};
    };
    class glasses_57 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 57 (Eldiven 17)";
        model = "\z\ortadogu\Data\Gloves\gloves_17.p3d";
    };
    class glasses_58 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 58 (Eldiven 18)";
        model = "\z\ortadogu\Data\Gloves\gloves_17.p3d";
        hiddenSelections[] = {"Camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\Gloves\gloves_18_co.paa"};
    };
    class glasses_59 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 59 (NVG 14)";
        model = "\z\ortadogu\Data\NVG\nvg_14.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\NVG\nvg_14_co.paa"};
    };
    class glasses_60 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 60 (NVG 15)";
        model = "\z\ortadogu\Data\NVG\nvg_14.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\NVG\nvg_15_co.paa"};
    };
    class glasses_61 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 61 (NVG 16)";
        model = "\z\ortadogu\Data\NVG\nvg_14.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\z\ortadogu\Data\NVG\nvg_16_co.paa"};
    };
    class glasses_62 : G_Tactical_Clear {
        scope = 2;
        displayName = "Gözlük 62 (Başlık 68)";
        model = "\z\ortadogu\Data\Headgear\headgear_68.p3d";
        hiddenSelections[] = {""};
        hiddenSelectionsTextures[] = {""};
    };
};
