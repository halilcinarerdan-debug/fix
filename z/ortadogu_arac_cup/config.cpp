class CfgPatches
{
	class z_ortadogu_arac_cup
	{
		units[]={"arac_9","arac_10","arac_11","arac_12","arac_13","arac_14","arac_15","arac_16"};
		weapons[]={};
		requiredVersion=0.1;
		requiredAddons[]={"A3_Characters_F","CUP_TrackedVehicles_T72","CUP_TrackedVehicles_T90M","CUP_TrackedVehicles_BMP3","CUP_TrackedVehicles_MTLB"};
		author="ortadogu";
	};
};
class CfgVehicles
{
	class CUP_O_T72_RU;
	class arac_9: CUP_O_T72_RU
	{
		scope=2;
		scopeCurator=2;
		displayName="Araç 9";
		faction="CUP_O_RU";
		hiddenSelectionsTextures[]=
		{
				"\z\ortadogu_arac_cup\Data\T72\t72_1_co.paa",
				"\z\ortadogu_arac_cup\Data\T72\t72_2_iso_co.paa",
				"\z\ortadogu_arac_cup\Data\T72\t72_3_co.paa"
		};
		textureList[]={"isaretsiz",1};
		class TextureSources
		{
			class isaretsiz
			{
				displayName="İşaretsiz";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\T72\t72_1_co.paa",
					"\z\ortadogu_arac_cup\Data\T72\t72_2_iso_co.paa",
					"\z\ortadogu_arac_cup\Data\T72\t72_3_co.paa"
				};
				factions[]={};
			};
			class z
			{
				displayName="Beyaz Z";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\T72\t72_1_co.paa",
					"\z\ortadogu_arac_cup\Data\T72\t72_2_z_co.paa",
					"\z\ortadogu_arac_cup\Data\T72\t72_3_co.paa"
				};
				factions[]={};
			};
			class v
			{
				displayName="Beyaz V";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\T72\t72_1_co.paa",
					"\z\ortadogu_arac_cup\Data\T72\t72_2_v_co.paa",
					"\z\ortadogu_arac_cup\Data\T72\t72_3_co.paa"
				};
				factions[]={};
			};
			class ucgen
			{
				displayName="Üçgen";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\T72\t72_1_co.paa",
					"\z\ortadogu_arac_cup\Data\T72\t72_2_ucgen_co.paa",
					"\z\ortadogu_arac_cup\Data\T72\t72_3_co.paa"
				};
				factions[]={};
			};
			class kareo
			{
				displayName="Kare O";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\T72\t72_1_co.paa",
					"\z\ortadogu_arac_cup\Data\T72\t72_2_kareo_co.paa",
					"\z\ortadogu_arac_cup\Data\T72\t72_3_co.paa"
				};
				factions[]={};
			};
			class serit
			{
				displayName="Beyaz Şerit";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\T72\t72_1_co.paa",
					"\z\ortadogu_arac_cup\Data\T72\t72_2_serit_co.paa",
					"\z\ortadogu_arac_cup\Data\T72\t72_3_co.paa"
				};
				factions[]={};
			};
			class karalanmis_z
			{
				displayName="Ganimet: Z karalanmış";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\T72\t72_1_co.paa",
					"\z\ortadogu_arac_cup\Data\T72\t72_2_zs_co.paa",
					"\z\ortadogu_arac_cup\Data\T72\t72_3_co.paa"
				};
				factions[]={};
			};
			class karalanmis_v
			{
				displayName="Ganimet: V karalanmış";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\T72\t72_1_co.paa",
					"\z\ortadogu_arac_cup\Data\T72\t72_2_vs_co.paa",
					"\z\ortadogu_arac_cup\Data\T72\t72_3_co.paa"
				};
				factions[]={};
			};
			class karalanmis_ucgen
			{
				displayName="Ganimet: Üçgen karalanmış";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\T72\t72_1_co.paa",
					"\z\ortadogu_arac_cup\Data\T72\t72_2_ucgens_co.paa",
					"\z\ortadogu_arac_cup\Data\T72\t72_3_co.paa"
				};
				factions[]={};
			};
			class karalanmis_kareo
			{
				displayName="Ganimet: Kare O karalanmış";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\T72\t72_1_co.paa",
					"\z\ortadogu_arac_cup\Data\T72\t72_2_kareos_co.paa",
					"\z\ortadogu_arac_cup\Data\T72\t72_3_co.paa"
				};
				factions[]={};
			};
		};
	};
	class CUP_O_T90M_RU;
	class arac_10: CUP_O_T90M_RU
	{
		scope=2;
		scopeCurator=2;
		displayName="Araç 10";
		faction="CUP_O_RUS_M";
		hiddenSelectionsTextures[]=
		{
				"\z\ortadogu_arac_cup\Data\T90M\t90m_hull_co.paa",
				"\z\ortadogu_arac_cup\Data\T90M\t90m_wheels_co.paa",
				"\z\ortadogu_arac_cup\Data\T90M\t90m_hullmp_co.paa",
				"\z\ortadogu_arac_cup\Data\T90M\t90m_turbase_iso_co.paa",
				"\z\ortadogu_arac_cup\Data\T90M\t90m_turmp_co.paa",
				"\a3\armor_f\data\camonet_nato_green_co.paa"
		};
		textureList[]={"isaretsiz",1};
		class TextureSources
		{
			class isaretsiz
			{
				displayName="İşaretsiz";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\T90M\t90m_hull_co.paa",
					"\z\ortadogu_arac_cup\Data\T90M\t90m_wheels_co.paa",
					"\z\ortadogu_arac_cup\Data\T90M\t90m_hullmp_co.paa",
					"\z\ortadogu_arac_cup\Data\T90M\t90m_turbase_iso_co.paa",
					"\z\ortadogu_arac_cup\Data\T90M\t90m_turmp_co.paa",
					"\a3\armor_f\data\camonet_nato_green_co.paa"
				};
				factions[]={};
			};
			class kareo
			{
				displayName="Kare O";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\T90M\t90m_hull_co.paa",
					"\z\ortadogu_arac_cup\Data\T90M\t90m_wheels_co.paa",
					"\z\ortadogu_arac_cup\Data\T90M\t90m_hullmp_co.paa",
					"\z\ortadogu_arac_cup\Data\T90M\t90m_turbase_kareo_co.paa",
					"\z\ortadogu_arac_cup\Data\T90M\t90m_turmp_co.paa",
					"\a3\armor_f\data\camonet_nato_green_co.paa"
				};
				factions[]={};
			};
			class karalanmis_kareo
			{
				displayName="Ganimet: Kare O karalanmış";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\T90M\t90m_hull_co.paa",
					"\z\ortadogu_arac_cup\Data\T90M\t90m_wheels_co.paa",
					"\z\ortadogu_arac_cup\Data\T90M\t90m_hullmp_co.paa",
					"\z\ortadogu_arac_cup\Data\T90M\t90m_turbase_kareos_co.paa",
					"\z\ortadogu_arac_cup\Data\T90M\t90m_turmp_co.paa",
					"\a3\armor_f\data\camonet_nato_green_co.paa"
				};
				factions[]={};
			};
		};
	};
	class CUP_O_BMP3_RU;
	class arac_11: CUP_O_BMP3_RU
	{
		scope=2;
		scopeCurator=2;
		displayName="Araç 11";
		faction="CUP_O_RU";
		hiddenSelectionsTextures[]=
		{
				"\z\ortadogu_arac_cup\Data\BMP3\bmp3_body_iso_co.paa",
				"\z\ortadogu_arac_cup\Data\BMP3\bmp3_body2_co.paa",
				"\z\ortadogu_arac_cup\Data\BMP3\bmp3_wheels_co.paa"
		};
		textureList[]={"isaretsiz",1};
		class TextureSources
		{
			class isaretsiz
			{
				displayName="İşaretsiz";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_body_iso_co.paa",
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_body2_co.paa",
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_wheels_co.paa"
				};
				factions[]={};
			};
			class z
			{
				displayName="Beyaz Z";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_body_z_co.paa",
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_body2_co.paa",
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_wheels_co.paa"
				};
				factions[]={};
			};
			class v
			{
				displayName="Beyaz V";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_body_v_co.paa",
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_body2_co.paa",
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_wheels_co.paa"
				};
				factions[]={};
			};
			class ucgen
			{
				displayName="Üçgen";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_body_ucgen_co.paa",
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_body2_co.paa",
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_wheels_co.paa"
				};
				factions[]={};
			};
			class kareo
			{
				displayName="Kare O";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_body_kareo_co.paa",
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_body2_co.paa",
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_wheels_co.paa"
				};
				factions[]={};
			};
			class serit
			{
				displayName="Beyaz Şerit";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_body_serit_co.paa",
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_body2_co.paa",
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_wheels_co.paa"
				};
				factions[]={};
			};
			class karalanmis_z
			{
				displayName="Ganimet: Z karalanmış";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_body_zs_co.paa",
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_body2_co.paa",
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_wheels_co.paa"
				};
				factions[]={};
			};
			class karalanmis_v
			{
				displayName="Ganimet: V karalanmış";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_body_vs_co.paa",
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_body2_co.paa",
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_wheels_co.paa"
				};
				factions[]={};
			};
			class karalanmis_ucgen
			{
				displayName="Ganimet: Üçgen karalanmış";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_body_ucgens_co.paa",
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_body2_co.paa",
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_wheels_co.paa"
				};
				factions[]={};
			};
			class karalanmis_kareo
			{
				displayName="Ganimet: Kare O karalanmış";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_body_kareos_co.paa",
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_body2_co.paa",
					"\z\ortadogu_arac_cup\Data\BMP3\bmp3_wheels_co.paa"
				};
				factions[]={};
			};
		};
	};
	class CUP_O_MTLB_pk_Green_RU;
	class arac_12: CUP_O_MTLB_pk_Green_RU
	{
		scope=2;
		scopeCurator=2;
		displayName="Araç 12";
		faction="CUP_O_RU";
		hiddenSelectionsTextures[]=
		{
				"\z\ortadogu_arac_cup\Data\MTLB\mtlb_body_iso_co.paa",
				"\z\ortadogu_arac_cup\Data\MTLB\mtlb_pk_co.paa"
		};
		textureList[]={"isaretsiz",1};
		class TextureSources
		{
			class isaretsiz
			{
				displayName="İşaretsiz";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\MTLB\mtlb_body_iso_co.paa",
					"\z\ortadogu_arac_cup\Data\MTLB\mtlb_pk_co.paa"
				};
				factions[]={};
			};
			class z
			{
				displayName="Beyaz Z";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\MTLB\mtlb_body_z_co.paa",
					"\z\ortadogu_arac_cup\Data\MTLB\mtlb_pk_co.paa"
				};
				factions[]={};
			};
			class v
			{
				displayName="Beyaz V";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\MTLB\mtlb_body_v_co.paa",
					"\z\ortadogu_arac_cup\Data\MTLB\mtlb_pk_co.paa"
				};
				factions[]={};
			};
			class ucgen
			{
				displayName="Üçgen";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\MTLB\mtlb_body_ucgen_co.paa",
					"\z\ortadogu_arac_cup\Data\MTLB\mtlb_pk_co.paa"
				};
				factions[]={};
			};
			class kareo
			{
				displayName="Kare O";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\MTLB\mtlb_body_kareo_co.paa",
					"\z\ortadogu_arac_cup\Data\MTLB\mtlb_pk_co.paa"
				};
				factions[]={};
			};
			class serit
			{
				displayName="Beyaz Şerit";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\MTLB\mtlb_body_serit_co.paa",
					"\z\ortadogu_arac_cup\Data\MTLB\mtlb_pk_co.paa"
				};
				factions[]={};
			};
			class karalanmis_z
			{
				displayName="Ganimet: Z karalanmış";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\MTLB\mtlb_body_zs_co.paa",
					"\z\ortadogu_arac_cup\Data\MTLB\mtlb_pk_co.paa"
				};
				factions[]={};
			};
			class karalanmis_v
			{
				displayName="Ganimet: V karalanmış";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\MTLB\mtlb_body_vs_co.paa",
					"\z\ortadogu_arac_cup\Data\MTLB\mtlb_pk_co.paa"
				};
				factions[]={};
			};
			class karalanmis_ucgen
			{
				displayName="Ganimet: Üçgen karalanmış";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\MTLB\mtlb_body_ucgens_co.paa",
					"\z\ortadogu_arac_cup\Data\MTLB\mtlb_pk_co.paa"
				};
				factions[]={};
			};
			class karalanmis_kareo
			{
				displayName="Ganimet: Kare O karalanmış";
				author="ortadogu";
				textures[]=
				{
					"\z\ortadogu_arac_cup\Data\MTLB\mtlb_body_kareos_co.paa",
					"\z\ortadogu_arac_cup\Data\MTLB\mtlb_pk_co.paa"
				};
				factions[]={};
			};
		};
	};
	class arac_13: arac_9
	{
		displayName="Araç 13";
		side=1;
		faction="BLU_F";
		crew="B_crew_F";
		typicalCargo[]={"B_Soldier_F"};
		hiddenSelectionsTextures[]=
		{
				"\z\ortadogu_arac_cup\Data\T72\t72_1_co.paa",
				"\z\ortadogu_arac_cup\Data\T72\t72_2_zs_co.paa",
				"\z\ortadogu_arac_cup\Data\T72\t72_3_co.paa"
		};
		textureList[]={"karalanmis_z",1};
	};
	class arac_14: arac_10
	{
		displayName="Araç 14";
		side=1;
		faction="BLU_F";
		crew="B_crew_F";
		typicalCargo[]={"B_Soldier_F"};
		hiddenSelectionsTextures[]=
		{
				"\z\ortadogu_arac_cup\Data\T90M\t90m_hull_co.paa",
				"\z\ortadogu_arac_cup\Data\T90M\t90m_wheels_co.paa",
				"\z\ortadogu_arac_cup\Data\T90M\t90m_hullmp_co.paa",
				"\z\ortadogu_arac_cup\Data\T90M\t90m_turbase_kareos_co.paa",
				"\z\ortadogu_arac_cup\Data\T90M\t90m_turmp_co.paa",
				"\a3\armor_f\data\camonet_nato_green_co.paa"
		};
		textureList[]={"karalanmis_kareo",1};
	};
	class arac_15: arac_11
	{
		displayName="Araç 15";
		side=1;
		faction="BLU_F";
		crew="B_crew_F";
		typicalCargo[]={"B_Soldier_F"};
		hiddenSelectionsTextures[]=
		{
				"\z\ortadogu_arac_cup\Data\BMP3\bmp3_body_zs_co.paa",
				"\z\ortadogu_arac_cup\Data\BMP3\bmp3_body2_co.paa",
				"\z\ortadogu_arac_cup\Data\BMP3\bmp3_wheels_co.paa"
		};
		textureList[]={"karalanmis_z",1};
	};
	class arac_16: arac_12
	{
		displayName="Araç 16";
		side=1;
		faction="BLU_F";
		crew="B_crew_F";
		typicalCargo[]={"B_Soldier_F"};
		hiddenSelectionsTextures[]=
		{
				"\z\ortadogu_arac_cup\Data\MTLB\mtlb_body_zs_co.paa",
				"\z\ortadogu_arac_cup\Data\MTLB\mtlb_pk_co.paa"
		};
		textureList[]={"karalanmis_z",1};
	};
};
