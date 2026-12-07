@echo off
chcp 65001 >nul
rem ===== ortadogu klasor duzenleme (ONCE YEDEK ALIN) =====
rem Bu dosyayi 'ortadogu' klasorunun icinde (config.cpp ve Data klasoru ile ayni yerde) calistirin.
if not exist "Data\IR_uniform.paa" (echo HATA: Yanlis klasor veya zaten donusturulmus. & pause & exit /b 1)
if not exist "Data\Uniforms" mkdir "Data\Uniforms"
if not exist "Data\Vests" mkdir "Data\Vests"
if not exist "Data\Headgear" mkdir "Data\Headgear"
if not exist "Data\Gloves" mkdir "Data\Gloves"
if not exist "Data\Backpacks" mkdir "Data\Backpacks"
if not exist "Data\NVG" mkdir "Data\NVG"
if not exist "Data\_Unused" mkdir "Data\_Unused"
rem --- KOPYALANANLAR (p3d/rvmat icinde sabit yolu var; orijinal yerinde kalir)
copy /Y "Data\CPS_disha3_co.paa" "Data\Uniforms\uniform_20_co.paa" >nul
copy /Y "Data\CPS_disha_co.paa" "Data\Uniforms\uniform_18_co.paa" >nul
copy /Y "Data\CPS_disha_jacket_co.paa" "Data\Uniforms\uniform_19_co.paa" >nul
copy /Y "Data\Okl.paa" "Data\NVG\nvg_16_co.paa" >nul
copy /Y "Data\hamas_co.paa" "Data\Headgear\headgear_21_co.paa" >nul
rem --- TASINANLAR / YENIDEN ADLANDIRILANLAR
move /Y "Data\officer_hex_co.paa" "Data\Uniforms\uniform_1_co.paa" >nul
move /Y "Data\IR_uniform.paa" "Data\Uniforms\uniform_2_co.paa" >nul
move /Y "Data\swat_uniform.paa" "Data\Uniforms\uniform_3_co.paa" >nul
move /Y "Data\isof_uniform.paa" "Data\Uniforms\uniform_4_co.paa" >nul
move /Y "Data\pilot_uniform.paa" "Data\Uniforms\uniform_5_co.paa" >nul
move /Y "Data\police_uniform.paa" "Data\Uniforms\uniform_6_co.paa" >nul
move /Y "Data\IS_desert.paa" "Data\Uniforms\uniform_8_co.paa" >nul
move /Y "Data\IS_urban.paa" "Data\Uniforms\uniform_9_co.paa" >nul
move /Y "Data\IS_jungle.paa" "Data\Uniforms\uniform_10_co.paa" >nul
move /Y "Data\IS_casual.paa" "Data\Uniforms\uniform_11_co.paa" >nul
move /Y "Data\IS_casual2.paa" "Data\Uniforms\uniform_12_co.paa" >nul
move /Y "Data\officer_shirt.paa" "Data\Uniforms\uniform_13_co.paa" >nul
move /Y "Data\officer_pants.paa" "Data\Uniforms\uniform_13_2_co.paa" >nul
move /Y "Data\officer_shirt2.paa" "Data\Uniforms\uniform_14_co.paa" >nul
move /Y "Data\officer_pants2.paa" "Data\Uniforms\uniform_14_2_co.paa" >nul
move /Y "Data\KR_uniformA.paa" "Data\Uniforms\uniform_15_co.paa" >nul
move /Y "Data\KR_uniformZ.paa" "Data\Uniforms\uniform_16_co.paa" >nul
move /Y "Data\KR_uniformZ2.paa" "Data\Uniforms\uniform_17_co.paa" >nul
move /Y "Data\MEC_Dishdasha1.p3d" "Data\Uniforms\uniform_18.p3d" >nul
move /Y "Data\MEC_Dishdasha2.p3d" "Data\Uniforms\uniform_19.p3d" >nul
move /Y "Data\MEC_Dishdasha3.p3d" "Data\Uniforms\uniform_20.p3d" >nul
move /Y "Data\IR_vest.paa" "Data\Vests\vest_1_co.paa" >nul
move /Y "Data\IS_vest.paa" "Data\Vests\vest_2_co.paa" >nul
move /Y "Data\IS_vest2.paa" "Data\Vests\vest_3_co.paa" >nul
move /Y "Data\KR_vest.paa" "Data\Vests\vest_4_co.paa" >nul
move /Y "Data\h_shemag_olive_co.paa" "Data\Headgear\headgear_1_co.paa" >nul
move /Y "Data\gopro_hero8.p3d" "Data\Headgear\headgear_2.p3d" >nul
move /Y "Data\Cl_armband_blue.p3d" "Data\Headgear\headgear_3.p3d" >nul
move /Y "Data\Cl_armband_blue_L.p3d" "Data\Headgear\headgear_4.p3d" >nul
move /Y "Data\Cl_armband_blue_M.p3d" "Data\Headgear\headgear_5.p3d" >nul
move /Y "Data\Cl_armband_green.p3d" "Data\Headgear\headgear_6.p3d" >nul
move /Y "Data\Cl_armband_green_L.p3d" "Data\Headgear\headgear_7.p3d" >nul
move /Y "Data\Cl_armband_green_M.p3d" "Data\Headgear\headgear_8.p3d" >nul
move /Y "Data\Cl_armband_orange.p3d" "Data\Headgear\headgear_9.p3d" >nul
move /Y "Data\Cl_armband_orange_L.p3d" "Data\Headgear\headgear_10.p3d" >nul
move /Y "Data\Cl_armband_orange_M.p3d" "Data\Headgear\headgear_11.p3d" >nul
move /Y "Data\Cl_armband_white.p3d" "Data\Headgear\headgear_12.p3d" >nul
move /Y "Data\Cl_armband_white_L.p3d" "Data\Headgear\headgear_13.p3d" >nul
move /Y "Data\Cl_armband_white_M.p3d" "Data\Headgear\headgear_14.p3d" >nul
move /Y "Data\IR_helmet.paa" "Data\Headgear\headgear_15_co.paa" >nul
move /Y "Data\SWAT_helmet.paa" "Data\Headgear\headgear_16_co.paa" >nul
move /Y "Data\isof_helmet.paa" "Data\Headgear\headgear_17_co.paa" >nul
move /Y "Data\pilot_helmet.paa" "Data\Headgear\headgear_18_co.paa" >nul
move /Y "Data\KR_HelmetA.paa" "Data\Headgear\headgear_19_co.paa" >nul
move /Y "Data\KR_HelmetZ.paa" "Data\Headgear\headgear_20_co.paa" >nul
move /Y "Data\headband.p3d" "Data\Headgear\headgear_21.p3d" >nul
move /Y "Data\ISIS_co.paa" "Data\Headgear\headgear_22_co.paa" >nul
move /Y "Data\c_shemag_red_co.paa" "Data\Headgear\headgear_23_co.paa" >nul
move /Y "Data\solid_black_shemag_co.paa" "Data\Headgear\headgear_24_co.paa" >nul
move /Y "Data\MEC_Pakol.p3d" "Data\Headgear\headgear_25.p3d" >nul
move /Y "Data\gloves.p3d" "Data\Gloves\gloves_1.p3d" >nul
move /Y "Data\Mechamix_blk_co.paa" "Data\Gloves\gloves_1_co.paa" >nul
move /Y "Data\Mechamix_tan_co.paa" "Data\Gloves\gloves_2_co.paa" >nul
move /Y "Data\Mechamix_green_co.paa" "Data\Gloves\gloves_3_co.paa" >nul
move /Y "Data\mechanix_mc_co.paa" "Data\Gloves\gloves_4_co.paa" >nul
move /Y "Data\mechanix_black_co.paa" "Data\Gloves\gloves_5_co.paa" >nul
move /Y "Data\pig_alpha_co.paa" "Data\Gloves\gloves_6_co.paa" >nul
move /Y "Data\thegun_p_co.paa" "Data\Gloves\gloves_7_co.paa" >nul
move /Y "Data\thegun_blk_co.paa" "Data\Gloves\gloves_8_co.paa" >nul
move /Y "Data\thegun_co.paa" "Data\Gloves\gloves_9_co.paa" >nul
move /Y "Data\thegun_tan_co.paa" "Data\Gloves\gloves_10_co.paa" >nul
move /Y "Data\pig_alpha_g_co.paa" "Data\Gloves\gloves_11_co.paa" >nul
move /Y "Data\mechanix_ins_co.paa" "Data\Gloves\gloves_12_co.paa" >nul
move /Y "Data\gloves_2.p3d" "Data\Gloves\gloves_13.p3d" >nul
move /Y "Data\Black_co.paa" "Data\Gloves\gloves_13_co.paa" >nul
move /Y "Data\tan_co.paa" "Data\Gloves\gloves_14_co.paa" >nul
move /Y "Data\Grey_co.paa" "Data\Gloves\gloves_15_co.paa" >nul
move /Y "Data\MC_co.paa" "Data\Gloves\gloves_16_co.paa" >nul
move /Y "Data\gloves_3.p3d" "Data\Gloves\gloves_17.p3d" >nul
move /Y "Data\mpact_blk_co.paa" "Data\Gloves\gloves_18_co.paa" >nul
move /Y "Data\backpack2_compact_rgr_co.paa" "Data\Backpacks\backpack_1_co.paa" >nul
move /Y "Data\backpack2_compact_medic_rgr_co.paa" "Data\Backpacks\backpack_2_co.paa" >nul
move /Y "Data\ui_gopro_hero8_icon_ca.paa" "Data\NVG\nvg_1_ca.paa" >nul
move /Y "Data\gloves_4.p3d" "Data\NVG\nvg_14.p3d" >nul
move /Y "Data\OKl2.paa" "Data\NVG\nvg_14_co.paa" >nul
move /Y "Data\OKL3_co.paa" "Data\NVG\nvg_15_co.paa" >nul
rem --- KULLANILMAYANLAR (config/p3d/rvmat referansi yok) -> Data\_Unused (PBO'ya dahil etmeyin)
move /Y "Data\bdu_camo_shemag_co.paa" "Data\_Unused\bdu_camo_shemag_co.paa" >nul
move /Y "Data\c_shemag_bw_co.paa" "Data\_Unused\c_shemag_bw_co.paa" >nul
move /Y "Data\CPS_disha3a_co.paa" "Data\_Unused\CPS_disha3a_co.paa" >nul
move /Y "Data\CPS_disha3b_co.paa" "Data\_Unused\CPS_disha3b_co.paa" >nul
move /Y "Data\CPS_disha3c_co.paa" "Data\_Unused\CPS_disha3c_co.paa" >nul
move /Y "Data\CPS_disha3d_co.paa" "Data\_Unused\CPS_disha3d_co.paa" >nul
move /Y "Data\CPS_disha3e_co.paa" "Data\_Unused\CPS_disha3e_co.paa" >nul
move /Y "Data\cps_disha_jacketblk_co.paa" "Data\_Unused\cps_disha_jacketblk_co.paa" >nul
move /Y "Data\cps_disha_jacketdes2_co.paa" "Data\_Unused\cps_disha_jacketdes2_co.paa" >nul
move /Y "Data\cps_disha_jacketdes_co.paa" "Data\_Unused\cps_disha_jacketdes_co.paa" >nul
move /Y "Data\cps_disha_jacketwood_co.paa" "Data\_Unused\cps_disha_jacketwood_co.paa" >nul
move /Y "Data\cps_dishaw_jacketdes2_co.paa" "Data\_Unused\cps_dishaw_jacketdes2_co.paa" >nul
move /Y "Data\CPS_dishaw_jacketdes_co.paa" "Data\_Unused\CPS_dishaw_jacketdes_co.paa" >nul
move /Y "Data\CPS_dishaw_jacketwood_co.paa" "Data\_Unused\CPS_dishaw_jacketwood_co.paa" >nul
move /Y "Data\des_camo_shemag_co.paa" "Data\_Unused\des_camo_shemag_co.paa" >nul
move /Y "Data\gloves.paa" "Data\_Unused\gloves.paa" >nul
move /Y "Data\glovesblack.paa" "Data\_Unused\glovesblack.paa" >nul
move /Y "Data\glovesmodern.paa" "Data\_Unused\glovesmodern.paa" >nul
move /Y "Data\gloveswhite.paa" "Data\_Unused\gloveswhite.paa" >nul
move /Y "Data\green_AAF_pants_co.paa" "Data\_Unused\green_AAF_pants_co.paa" >nul
move /Y "Data\headband_l.p3d" "Data\_Unused\headband_l.p3d" >nul
move /Y "Data\helper.p3d" "Data\_Unused\helper.p3d" >nul
move /Y "Data\hezbollah_co.paa" "Data\_Unused\hezbollah_co.paa" >nul
move /Y "Data\IS_jacket.paa" "Data\_Unused\IS_jacket.paa" >nul
move /Y "Data\islamist_co.paa" "Data\_Unused\islamist_co.paa" >nul
move /Y "Data\KR_HelmetA - Copy.paa" "Data\_Unused\KR_HelmetA - Copy.paa" >nul
move /Y "Data\mec_disha1.rvmat" "Data\_Unused\mec_disha1.rvmat" >nul
move /Y "Data\MEC_Dishdasha.rvmat" "Data\_Unused\MEC_Dishdasha.rvmat" >nul
move /Y "Data\police_uniform_2.paa" "Data\_Unused\police_uniform_2.paa" >nul
move /Y "Data\solid_green_shemag_co.paa" "Data\_Unused\solid_green_shemag_co.paa" >nul
move /Y "Data\solid_white_shemag_co.paa" "Data\_Unused\solid_white_shemag_co.paa" >nul
move /Y "Data\tshirt_black_co.paa" "Data\_Unused\tshirt_black_co.paa" >nul
echo Tamamlandi. Simdi yeni config.cpp'yi bu klasore kopyalayin.
pause
