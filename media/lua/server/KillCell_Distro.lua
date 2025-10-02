----------------------------------------------------------------
-----  ▄▄▄   ▄    ▄   ▄  ▄▄▄▄▄   ▄▄▄   ▄   ▄   ▄▄▄    ▄▄▄  -----
----- █   ▀  █    █▄▄▄█    █    █   ▀  █▄▄▄█  ▀  ▄█  █ ▄▄▀ -----
----- █  ▀█  █      █      █    █   ▄  █   █  ▄   █  █   █ -----
-----  ▀▀▀▀  ▀▀▀▀   ▀      ▀     ▀▀▀   ▀   ▀   ▀▀▀   ▀   ▀ -----
----------------------------------------------------------------
--                                                            --
--   Project Zomboid Modding Commissions                      --
--   https://steamcommunity.com/id/glytch3r/myworkshopfiles   --
--                                                            --
--   ▫ Discord  ꞉   glytch3r                                  --
--   ▫ Support  ꞉   https://ko-fi.com/glytch3r                --
--   ▫ Youtube  ꞉   https://www.youtube.com/@glytch3r         --
--   ▫ Github   ꞉   https://github.com/Glytch3r               --
--                                                            --
----------------------------------------------------------------
----- ▄   ▄   ▄▄▄   ▄   ▄   ▄▄▄     ▄      ▄   ▄▄▄▄  ▄▄▄▄  -----
----- █   █  █   ▀  █   █  ▀   █    █      █      █  █▄  █ -----
----- ▄▀▀ █  █▀  ▄  █▀▀▀█  ▄   █    █    █▀▀▀█    █  ▄   █ -----
-----  ▀▀▀    ▀▀▀   ▀   ▀   ▀▀▀   ▀▀▀▀▀  ▀   ▀    ▀   ▀▀▀  -----
----------------------------------------------------------------

if not luautils.stringStarts(getCore():getVersion(), "41") then return end

require "Items/Distributions"
require "Items/ProceduralDistributions"
require "SuburbsDistributions"


local loc_guns = {
    "ArmyStorageGuns",
    "ArmySurplusOutfit",
    "ArmySurplusTools",
    "BarCounterWeapon",
    "BurglarTools",
    "FirearmWeapons",
    "GarageFirearms",
    "PoliceStorageGuns",
    "GunStoreCounter",
    "GunStoreDisplayCase",
    "GunStoreShelf",
    "Hunter",
    "HuntingLockers",
    "LockerArmyBedroom",
    "PoliceDesk",
    "PoliceEvidence",
    "PoliceLockers",
    "PoliceStorageGuns",

}
local loc_parts = {
    "ArmySurplusMisc",
    "GunStoreShelf",
    "PoliceStorageGuns",
    "PoliceLockers",
    "PawnShopGuns",
    "GarageFirearms",
    "DrugLabGuns",
    "FirearmWeapons",
    "SecurityLockers",
    "PawnShopCases",
    "BarCounterWeapon",
    "Hunter",
    "HuntingLockers",
    "PoliceEvidence",

}
local loc_ammo = {
    "GunStoreAmmunition",
    "PoliceStorageAmmunition",
    "ArmyStorageAmmunition",
    "GunStoreShelf",
    "Hunter",
    "HuntingLockers",
    "PoliceEvidence",
}

-----------------------            ---------------------------

local item_guns = {
    "Base.M4A1",
    "Base.M4A1_black",
    "Base.M4A1_tan",
    "Base.HK416_Vanguard_black_tan",
    "Base.HK416_Vanguard_tan",
    "Base.HK416_Vanguard_black",
    "Base.Sig_MCX_tan",
    "Base.Sig_MCX_black",
    "Base.Sig_MCX_LVAW",
    "Base.Sig_MCX_LVAW_black",
}

local item_parts = {

    "Gunpart.M4A1_aimpoint_magnifer_tan",
    "Gunpart.M4A1_aimpoint_tan",
    "Gunpart.M4A1_eotech_magnifer",
    "Gunpart.M4A1_eotech_vudu",
    "Gunpart.M4A1_specter",
    "Gunpart.Aimpoint_laser",
    "Gunpart.Eotech_black",
    "Gunpart.Eotech_tan",
    "Gunpart.Leopold_combo",
    "Gunpart.NightForce",
    "Gunpart.NightForce_reddot",
    "Gunpart.Vortex_black",
    "Gunpart.AngleGrip",
    "Gunpart.Grip_1",
    "Gunpart.Grip_2",
    "Gunpart.Grip_3",
    "Gunpart.Grip_4",
    "Gunpart.PEQ12",
    "Gunpart.M4A1_suppressor_tan",
    "Gunpart.M4A1_suppressor_black",
    "Gunpart.Sig_suppressor",
}

local item_ammo = {
	"Base.226Drum_60rnd",
    "Base.226Drum_10rnd",
	"Base.556Clip",
	"Base.556Drum_60rnd",
	"Base.556Drum_100rnd",
}




local function distribItem(item, lists)
    for _, list in ipairs(lists) do
        if ProceduralDistributions.list[list] then
            table.insert(ProceduralDistributions.list[list].items, item)
            table.insert(ProceduralDistributions.list[list].items, 2)
        end
    end
end


Events.OnPostDistributionMerge.Add(function()

    for _, item in ipairs(item_guns) do 
        distribItem(item, loc_guns)
    end 

    for _, item in ipairs(item_parts) do 
        distribItem(item, loc_parts)
    end 

    for _, item in ipairs(item_ammo) do 
        distribItem(item, loc_ammo)
    end 

end)

