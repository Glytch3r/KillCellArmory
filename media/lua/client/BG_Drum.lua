AWCWF_AllowModDataTable = {}
AWCWF_AllowModDataTable["ItemAffix"] = true
AWCWF_AllowModDataTable["ItemAffixIdentify"] = true
AWCWF_AllowModDataTable["UpgradeLevel"] = true
AWCWF_AllowModDataTable["weaponpart"] = true
AWCWF_AllowModDataTable["NowLightSet"] = true

--556x45 Mags
AWCWF_MagazineTypeToPart = AWCWF_MagazineTypeToPart or {}
AWCWF_MagazineTypeToPart["556Clip"] = "Gunpart.Clip_mag_556_30rnd"
AWCWF_MagazineTypeToPart["556Drum_60rnd"] = "Gunpart.Clip_drum_556_60rnd"
AWCWF_MagazineTypeToPart["556Drum_100rnd"] = "Gunpart.Clip_drum_556_100rnd"
--Guns
AWCWF_WeaponMagazineType = AWCWF_WeaponMagazineType or {}
--556x45 Guns
--M4A1;M4A1_black;M4A1_tan;HK416_Vanguard_black_tan;HK416_Vanguard_tan;HK416_Vanguard_black;Sig_MCX_tan;Sig_MCX_black;Sig_MCX_LVAW;Sig_MCX_LVAW_black
AWCWF_WeaponMagazineType["M4A1"] = {"556Clip","556Drum_60rnd","556Drum_100rnd"}
AWCWF_WeaponMagazineType["M4A1_tan"] = {"556Clip","556Drum_60rnd","556Drum_100rnd"}
AWCWF_WeaponMagazineType["M4A1_black"] = {"556Clip","556Drum_60rnd","556Drum_100rnd"}
AWCWF_WeaponMagazineType["HK416_Vanguard_black_tan"] = {"556Clip","556Drum_60rnd","556Drum_100rnd"}
AWCWF_WeaponMagazineType["HK416_Vanguard_tan"] = {"556Clip","556Drum_60rnd","556Drum_100rnd"}
AWCWF_WeaponMagazineType["HK416_Vanguard_black"] = {"556Clip","556Drum_60rnd","556Drum_100rnd"}
AWCWF_WeaponMagazineType["Sig_MCX_tan"] = {"556Clip","556Drum_60rnd","556Drum_100rnd"}
AWCWF_WeaponMagazineType["Sig_MCX_black"] = {"556Clip","556Drum_60rnd","556Drum_100rnd"}
AWCWF_WeaponMagazineType["Sig_MCX_LVAW"] = {"556Clip","556Drum_60rnd","556Drum_100rnd"}
AWCWF_WeaponMagazineType["Sig_MCX_LVAW_black"] = {"556Clip","556Drum_60rnd","556Drum_100rnd"}
AWCWF_WeaponMagazineType["SR16"] = {"556Clip","556Drum_60rnd","556Drum_100rnd"}
--LASER ATTACHMENTS
AWCWF_LaserAndGunLightSet = AWCWF_LaserAndGunLightSet or {}
AWCWF_LaserAndGunLightSet.PEQ15 = {
    Beam = "Base.PEQ15_BEAM"
}