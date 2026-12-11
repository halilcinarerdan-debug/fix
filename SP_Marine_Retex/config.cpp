class CfgPatches
{
	class SP_Marine_Retex
	{
		name = "SP Marine Custom Camo";
		author = "Gokhan";
		units[] = {"SP_Marine_Retex_Soldier"};
		weapons[] = {"SP_Marine_Retex_Uniform"};
		requiredVersion = 0.1;
		requiredAddons[] = {"A3_Characters_F","BMS_BF3_USMC_U"};
	};
};

class CfgVehicles
{
	class B_Soldier_F;
	class SP_Marine_Retex_Soldier: B_Soldier_F
	{
		scope = 2;
		scopeCurator = 2;
		side = 1;
		faction = "BLU_F";
		author = "Gokhan";
		displayName = "Marine Rifleman (Custom Camo)";
		uniformClass = "SP_Marine_Retex_Uniform";
		model = "\z\SP_Marine_Retex\BF3_SP_Marine_01.p3d";
		hiddenSelections[] = {""};
	};
};

class CfgWeapons
{
	class Uniform_Base;
	class UniformItem;
	class SP_Marine_Retex_Uniform: Uniform_Base
	{
		scope = 2;
		scopeArsenal = 2;
		author = "Gokhan";
		displayName = "Marine Combat Uniform (Custom Camo)";
		picture = "\A3\characters_f\data\ui\icon_U_B_CombatUniform_mcam_ca.paa";
		model = "\A3\Characters_F\Common\Suitpacks\suitpack_universal_F.p3d";
		class ItemInfo: UniformItem
		{
			uniformModel = "-";
			uniformClass = "SP_Marine_Retex_Soldier";
			containerClass = "Supply40";
			mass = 40;
		};
	};
};
