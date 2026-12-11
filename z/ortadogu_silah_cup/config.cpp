class CfgPatches
{
	class z_ortadogu_silah_cup
	{
		units[]={};
		weapons[]={};
		requiredVersion=0.1;
		requiredAddons[]={"CUP_Weapons_Ammunition"};
		author="ortadogu";
	};
};
class CfgMagazines
{
	class CUP_PG7V_M;
	class CUP_PG7VM_M;
	class roket_1: CUP_PG7V_M
	{
		scope=2;
		author="ortadogu";
		displayName="Roket 1";
		hiddenSelectionsTextures[]=
		{
			"\z\ortadogu_silah_cup\Data\Roket\roket_1_co.paa"
		};
	};
	class roket_2: CUP_PG7VM_M
	{
		scope=2;
		author="ortadogu";
		displayName="Roket 2";
		hiddenSelectionsTextures[]=
		{
			"\z\ortadogu_silah_cup\Data\Roket\roket_2_co.paa"
		};
	};
	class roket_3: CUP_PG7V_M
	{
		scope=2;
		author="ortadogu";
		displayName="Roket 3";
		hiddenSelectionsTextures[]=
		{
			"\z\ortadogu_silah_cup\Data\Roket\roket_3_co.paa"
		};
	};
	class roket_4: CUP_PG7VM_M
	{
		scope=2;
		author="ortadogu";
		displayName="Roket 4";
		hiddenSelectionsTextures[]=
		{
			"\z\ortadogu_silah_cup\Data\Roket\roket_4_co.paa"
		};
	};
};
class CfgMagazineWells
{
	class RPG7
	{
		ortadogu_mags[]={"roket_1","roket_2","roket_3","roket_4"};
	};
	class CBA_RPG7
	{
		ortadogu_mags[]={"roket_1","roket_2","roket_3","roket_4"};
	};
};
