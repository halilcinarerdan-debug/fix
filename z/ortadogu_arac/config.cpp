class CfgPatches
{
    class z_ortadogu_arac
    {
        name = "Ortadogu Arac";
        author = "Ortadogu";
        requiredVersion = 0.1;
        requiredAddons[] = { "A3_Soft_F", "A3_Soft_F_MRAP_01", "A3_Soft_F_MRAP_02", "A3_Soft_F_Offroad_01", "A3_Soft_F_Quadbike_01" };
        units[] = { "arac_1", "arac_2", "arac_3", "arac_4", "arac_5", "arac_6", "arac_7", "arac_8" };
        weapons[] = {};
    };
};

class CfgVehicles
{
    class B_MRAP_01_F;
    class B_MRAP_01_gmg_F;
    class B_MRAP_01_hmg_F;
    class B_Quadbike_01_F;
    class C_Offroad_01_F;
    class O_MRAP_02_F;
    class O_MRAP_02_gmg_F;
    class O_MRAP_02_hmg_F;

    class arac_1 : C_Offroad_01_F
    {
        scope = 2;
        scopeCurator = 2;
        displayName = "Araç 1";
        author = "Ortadogu";
        hiddenSelectionsTextures[] = { "\z\ortadogu_arac\Data\Offroad\kum_ext_co.paa", "\z\ortadogu_arac\Data\Offroad\kum_ext_co.paa" };
        textureList[] = { "kum", 1 };
        class TextureSources
        {
            class kum
            {
                displayName = "Çöl Kumu";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Offroad\kum_ext_co.paa", "\z\ortadogu_arac\Data\Offroad\kum_ext_co.paa" };
                factions[] = { "CIV_F" };
            };
            class camur
            {
                displayName = "Kahverengi Çamur";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Offroad\camur_ext_co.paa", "\z\ortadogu_arac\Data\Offroad\camur_ext_co.paa" };
                factions[] = { "CIV_F" };
            };
            class zeytin
            {
                displayName = "Zeytin Savan";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Offroad\zeytin_ext_co.paa", "\z\ortadogu_arac\Data\Offroad\zeytin_ext_co.paa" };
                factions[] = { "CIV_F" };
            };
            class gri
            {
                displayName = "Gri Balçık";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Offroad\gri_ext_co.paa", "\z\ortadogu_arac\Data\Offroad\gri_ext_co.paa" };
                factions[] = { "CIV_F" };
            };
            class kamuflaj
            {
                displayName = "Çöl Kamuflajı";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Offroad\kamuflaj_ext_co.paa", "\z\ortadogu_arac\Data\Offroad\kamuflaj_ext_co.paa" };
                factions[] = { "CIV_F" };
            };
            class temiz
            {
                displayName = "Temiz Kum (Çamursuz)";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Offroad\temiz_ext_co.paa", "\z\ortadogu_arac\Data\Offroad\temiz_ext_co.paa" };
                factions[] = { "CIV_F" };
            };
            class karalama
            {
                displayName = "Siyah Sprey Karalama";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Offroad\karalama_ext_co.paa", "\z\ortadogu_arac\Data\Offroad\karalama_ext_co.paa" };
                factions[] = { "CIV_F" };
            };
        };
    };

    class arac_2 : B_MRAP_01_F
    {
        scope = 2;
        scopeCurator = 2;
        displayName = "Araç 2";
        author = "Ortadogu";
        hiddenSelectionsTextures[] = { "\z\ortadogu_arac\Data\Hunter\kum_base_co.paa", "\z\ortadogu_arac\Data\Hunter\kum_adds_co.paa", "" };
        textureList[] = { "kum", 1 };
        class TextureSources
        {
            class kum
            {
                displayName = "Çöl Kumu";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Hunter\kum_base_co.paa", "\z\ortadogu_arac\Data\Hunter\kum_adds_co.paa", "" };
                factions[] = { "BLU_F" };
            };
            class camur
            {
                displayName = "Kahverengi Çamur";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Hunter\camur_base_co.paa", "\z\ortadogu_arac\Data\Hunter\camur_adds_co.paa", "" };
                factions[] = { "BLU_F" };
            };
            class zeytin
            {
                displayName = "Zeytin Savan";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Hunter\zeytin_base_co.paa", "\z\ortadogu_arac\Data\Hunter\zeytin_adds_co.paa", "" };
                factions[] = { "BLU_F" };
            };
            class gri
            {
                displayName = "Gri Balçık";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Hunter\gri_base_co.paa", "\z\ortadogu_arac\Data\Hunter\gri_adds_co.paa", "" };
                factions[] = { "BLU_F" };
            };
            class kamuflaj
            {
                displayName = "Çöl Kamuflajı";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Hunter\kamuflaj_base_co.paa", "\z\ortadogu_arac\Data\Hunter\kamuflaj_adds_co.paa", "" };
                factions[] = { "BLU_F" };
            };
        };
    };

    class arac_3 : B_MRAP_01_hmg_F
    {
        scope = 2;
        scopeCurator = 2;
        displayName = "Araç 3";
        author = "Ortadogu";
        hiddenSelectionsTextures[] = { "\z\ortadogu_arac\Data\Hunter\kum_base_co.paa", "\z\ortadogu_arac\Data\Hunter\kum_adds_co.paa", "\A3\Data_F\Vehicles\Turret_CO.paa" };
        textureList[] = { "kum", 1 };
        class TextureSources
        {
            class kum
            {
                displayName = "Çöl Kumu";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Hunter\kum_base_co.paa", "\z\ortadogu_arac\Data\Hunter\kum_adds_co.paa", "\A3\Data_F\Vehicles\Turret_CO.paa" };
                factions[] = { "BLU_F" };
            };
            class camur
            {
                displayName = "Kahverengi Çamur";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Hunter\camur_base_co.paa", "\z\ortadogu_arac\Data\Hunter\camur_adds_co.paa", "\A3\Data_F\Vehicles\Turret_CO.paa" };
                factions[] = { "BLU_F" };
            };
            class zeytin
            {
                displayName = "Zeytin Savan";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Hunter\zeytin_base_co.paa", "\z\ortadogu_arac\Data\Hunter\zeytin_adds_co.paa", "\A3\Data_F\Vehicles\Turret_CO.paa" };
                factions[] = { "BLU_F" };
            };
            class gri
            {
                displayName = "Gri Balçık";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Hunter\gri_base_co.paa", "\z\ortadogu_arac\Data\Hunter\gri_adds_co.paa", "\A3\Data_F\Vehicles\Turret_CO.paa" };
                factions[] = { "BLU_F" };
            };
            class kamuflaj
            {
                displayName = "Çöl Kamuflajı";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Hunter\kamuflaj_base_co.paa", "\z\ortadogu_arac\Data\Hunter\kamuflaj_adds_co.paa", "\A3\Data_F\Vehicles\Turret_CO.paa" };
                factions[] = { "BLU_F" };
            };
        };
    };

    class arac_4 : B_MRAP_01_gmg_F
    {
        scope = 2;
        scopeCurator = 2;
        displayName = "Araç 4";
        author = "Ortadogu";
        hiddenSelectionsTextures[] = { "\z\ortadogu_arac\Data\Hunter\kum_base_co.paa", "\z\ortadogu_arac\Data\Hunter\kum_adds_co.paa", "\A3\Data_F\Vehicles\Turret_CO.paa" };
        textureList[] = { "kum", 1 };
        class TextureSources
        {
            class kum
            {
                displayName = "Çöl Kumu";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Hunter\kum_base_co.paa", "\z\ortadogu_arac\Data\Hunter\kum_adds_co.paa", "\A3\Data_F\Vehicles\Turret_CO.paa" };
                factions[] = { "BLU_F" };
            };
            class camur
            {
                displayName = "Kahverengi Çamur";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Hunter\camur_base_co.paa", "\z\ortadogu_arac\Data\Hunter\camur_adds_co.paa", "\A3\Data_F\Vehicles\Turret_CO.paa" };
                factions[] = { "BLU_F" };
            };
            class zeytin
            {
                displayName = "Zeytin Savan";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Hunter\zeytin_base_co.paa", "\z\ortadogu_arac\Data\Hunter\zeytin_adds_co.paa", "\A3\Data_F\Vehicles\Turret_CO.paa" };
                factions[] = { "BLU_F" };
            };
            class gri
            {
                displayName = "Gri Balçık";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Hunter\gri_base_co.paa", "\z\ortadogu_arac\Data\Hunter\gri_adds_co.paa", "\A3\Data_F\Vehicles\Turret_CO.paa" };
                factions[] = { "BLU_F" };
            };
            class kamuflaj
            {
                displayName = "Çöl Kamuflajı";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Hunter\kamuflaj_base_co.paa", "\z\ortadogu_arac\Data\Hunter\kamuflaj_adds_co.paa", "\A3\Data_F\Vehicles\Turret_CO.paa" };
                factions[] = { "BLU_F" };
            };
        };
    };

    class arac_5 : O_MRAP_02_F
    {
        scope = 2;
        scopeCurator = 2;
        displayName = "Araç 5";
        author = "Ortadogu";
        hiddenSelectionsTextures[] = { "\z\ortadogu_arac\Data\Ifrit\kum_ext1_co.paa", "\z\ortadogu_arac\Data\Ifrit\kum_ext2_co.paa", "\A3\Data_F\Vehicles\turret_opfor_co.paa" };
        textureList[] = { "kum", 1 };
        class TextureSources
        {
            class kum
            {
                displayName = "Çöl Kumu";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Ifrit\kum_ext1_co.paa", "\z\ortadogu_arac\Data\Ifrit\kum_ext2_co.paa", "\A3\Data_F\Vehicles\turret_opfor_co.paa" };
                factions[] = { "OPF_F" };
            };
            class camur
            {
                displayName = "Kahverengi Çamur";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Ifrit\camur_ext1_co.paa", "\z\ortadogu_arac\Data\Ifrit\camur_ext2_co.paa", "\A3\Data_F\Vehicles\turret_opfor_co.paa" };
                factions[] = { "OPF_F" };
            };
            class zeytin
            {
                displayName = "Zeytin Savan";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Ifrit\zeytin_ext1_co.paa", "\z\ortadogu_arac\Data\Ifrit\zeytin_ext2_co.paa", "\A3\Data_F\Vehicles\turret_opfor_co.paa" };
                factions[] = { "OPF_F" };
            };
            class gri
            {
                displayName = "Gri Balçık";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Ifrit\gri_ext1_co.paa", "\z\ortadogu_arac\Data\Ifrit\gri_ext2_co.paa", "\A3\Data_F\Vehicles\turret_opfor_co.paa" };
                factions[] = { "OPF_F" };
            };
            class kamuflaj
            {
                displayName = "Çöl Kamuflajı";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Ifrit\kamuflaj_ext1_co.paa", "\z\ortadogu_arac\Data\Ifrit\kamuflaj_ext2_co.paa", "\A3\Data_F\Vehicles\turret_opfor_co.paa" };
                factions[] = { "OPF_F" };
            };
        };
    };

    class arac_6 : O_MRAP_02_hmg_F
    {
        scope = 2;
        scopeCurator = 2;
        displayName = "Araç 6";
        author = "Ortadogu";
        hiddenSelectionsTextures[] = { "\z\ortadogu_arac\Data\Ifrit\kum_ext1_co.paa", "\z\ortadogu_arac\Data\Ifrit\kum_ext2_co.paa", "\A3\Data_F\Vehicles\turret_opfor_co.paa" };
        textureList[] = { "kum", 1 };
        class TextureSources
        {
            class kum
            {
                displayName = "Çöl Kumu";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Ifrit\kum_ext1_co.paa", "\z\ortadogu_arac\Data\Ifrit\kum_ext2_co.paa", "\A3\Data_F\Vehicles\turret_opfor_co.paa" };
                factions[] = { "OPF_F" };
            };
            class camur
            {
                displayName = "Kahverengi Çamur";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Ifrit\camur_ext1_co.paa", "\z\ortadogu_arac\Data\Ifrit\camur_ext2_co.paa", "\A3\Data_F\Vehicles\turret_opfor_co.paa" };
                factions[] = { "OPF_F" };
            };
            class zeytin
            {
                displayName = "Zeytin Savan";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Ifrit\zeytin_ext1_co.paa", "\z\ortadogu_arac\Data\Ifrit\zeytin_ext2_co.paa", "\A3\Data_F\Vehicles\turret_opfor_co.paa" };
                factions[] = { "OPF_F" };
            };
            class gri
            {
                displayName = "Gri Balçık";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Ifrit\gri_ext1_co.paa", "\z\ortadogu_arac\Data\Ifrit\gri_ext2_co.paa", "\A3\Data_F\Vehicles\turret_opfor_co.paa" };
                factions[] = { "OPF_F" };
            };
            class kamuflaj
            {
                displayName = "Çöl Kamuflajı";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Ifrit\kamuflaj_ext1_co.paa", "\z\ortadogu_arac\Data\Ifrit\kamuflaj_ext2_co.paa", "\A3\Data_F\Vehicles\turret_opfor_co.paa" };
                factions[] = { "OPF_F" };
            };
        };
    };

    class arac_7 : O_MRAP_02_gmg_F
    {
        scope = 2;
        scopeCurator = 2;
        displayName = "Araç 7";
        author = "Ortadogu";
        hiddenSelectionsTextures[] = { "\z\ortadogu_arac\Data\Ifrit\kum_ext1_co.paa", "\z\ortadogu_arac\Data\Ifrit\kum_ext2_co.paa", "\A3\Data_F\Vehicles\turret_opfor_co.paa" };
        textureList[] = { "kum", 1 };
        class TextureSources
        {
            class kum
            {
                displayName = "Çöl Kumu";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Ifrit\kum_ext1_co.paa", "\z\ortadogu_arac\Data\Ifrit\kum_ext2_co.paa", "\A3\Data_F\Vehicles\turret_opfor_co.paa" };
                factions[] = { "OPF_F" };
            };
            class camur
            {
                displayName = "Kahverengi Çamur";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Ifrit\camur_ext1_co.paa", "\z\ortadogu_arac\Data\Ifrit\camur_ext2_co.paa", "\A3\Data_F\Vehicles\turret_opfor_co.paa" };
                factions[] = { "OPF_F" };
            };
            class zeytin
            {
                displayName = "Zeytin Savan";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Ifrit\zeytin_ext1_co.paa", "\z\ortadogu_arac\Data\Ifrit\zeytin_ext2_co.paa", "\A3\Data_F\Vehicles\turret_opfor_co.paa" };
                factions[] = { "OPF_F" };
            };
            class gri
            {
                displayName = "Gri Balçık";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Ifrit\gri_ext1_co.paa", "\z\ortadogu_arac\Data\Ifrit\gri_ext2_co.paa", "\A3\Data_F\Vehicles\turret_opfor_co.paa" };
                factions[] = { "OPF_F" };
            };
            class kamuflaj
            {
                displayName = "Çöl Kamuflajı";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Ifrit\kamuflaj_ext1_co.paa", "\z\ortadogu_arac\Data\Ifrit\kamuflaj_ext2_co.paa", "\A3\Data_F\Vehicles\turret_opfor_co.paa" };
                factions[] = { "OPF_F" };
            };
        };
    };

    class arac_8 : B_Quadbike_01_F
    {
        scope = 2;
        scopeCurator = 2;
        displayName = "Araç 8";
        author = "Ortadogu";
        hiddenSelectionsTextures[] = { "\z\ortadogu_arac\Data\Quad\kum_body_co.paa", "\z\ortadogu_arac\Data\Quad\kum_wheel_co.paa" };
        textureList[] = { "kum", 1 };
        class TextureSources
        {
            class kum
            {
                displayName = "Çöl Kumu";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Quad\kum_body_co.paa", "\z\ortadogu_arac\Data\Quad\kum_wheel_co.paa" };
                factions[] = { "BLU_F" };
            };
            class camur
            {
                displayName = "Kahverengi Çamur";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Quad\camur_body_co.paa", "\z\ortadogu_arac\Data\Quad\camur_wheel_co.paa" };
                factions[] = { "BLU_F" };
            };
            class zeytin
            {
                displayName = "Zeytin Savan";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Quad\zeytin_body_co.paa", "\z\ortadogu_arac\Data\Quad\zeytin_wheel_co.paa" };
                factions[] = { "BLU_F" };
            };
            class gri
            {
                displayName = "Gri Balçık";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Quad\gri_body_co.paa", "\z\ortadogu_arac\Data\Quad\gri_wheel_co.paa" };
                factions[] = { "BLU_F" };
            };
            class kamuflaj
            {
                displayName = "Çöl Kamuflajı";
                author = "Ortadogu";
                textures[] = { "\z\ortadogu_arac\Data\Quad\kamuflaj_body_co.paa", "\z\ortadogu_arac\Data\Quad\kamuflaj_wheel_co.paa" };
                factions[] = { "BLU_F" };
            };
        };
    };

};
