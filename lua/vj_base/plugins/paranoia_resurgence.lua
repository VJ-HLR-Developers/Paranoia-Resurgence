/*--------------------------------------------------
    *** Copyright (c) 2012-2027 by DrVrej, All rights reserved. ***
    No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
    without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
--------------------------------------------------*/
local parVersion = "1.0.0"

VJ.AddPlugin("Paranoia Resurgence", "NPC", parVersion)

VJ.HLR_VERSION = parVersion
VJ.HLR_NPC_Crow_Leader = NULL

-- Paranoia --
local spawnCategory = "HL Resurgence: Paranoia"
VJ.AddCategoryInfo(spawnCategory, {Icon = "vj_parr/icons/par.png"})
local subCategory = "Russians"
-- Civilians
VJ.AddNPC("Medic", "npc_vj_hlrpar1_medic", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Medic (V1)", "npc_vj_hlrpar1_medic_v1", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Paulina Korolev", "npc_vj_hlrpar1_paulina", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Rammstein Fan", "npc_vj_hlrpar1_rammfan", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Scientist", "npc_vj_hlrpar1_scientist", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Scientist (Female)", "npc_vj_hlrpar1_sci_fem", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Scientist (Hazmat)", "npc_vj_hlrpar1_sci_haz", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Worker", "npc_vj_hlrpar1_worker", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Worker (V1)", "npc_vj_hlrpar1_worker_v1", spawnCategory, {SubCategory = subCategory})
-- Russian Military
VJ.AddNPC("Russian BMD-3", "npc_vj_hlrpar1_rus_bmd3", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian BMP-2", "npc_vj_hlrpar1_rus_bmp2", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian BTR-90", "npc_vj_hlrpar1_rus_btr90", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian Cook", "npc_vj_hlrpar1_rus_cook", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian Cook (V1)", "npc_vj_hlrpar1_rus_cook_v1", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian Cook (V2)", "npc_vj_hlrpar1_rus_cook_v2", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian General", "npc_vj_hlrpar1_rus_general", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian General (V1)", "npc_vj_hlrpar1_rus_general_v1", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian GRU Soldier", "npc_vj_hlrpar1_rus_gru", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian Mil Mi-24", "npc_vj_hlrpar1_rus_mil", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian Mil Mi-24 (V1)", "npc_vj_hlrpar1_rus_mil_v1", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian National Guard", "npc_vj_hlrpar1_rus_ng", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian Off-Duty Soldier", "npc_vj_hlrpar1_rus_soldier_offd", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian Off-Duty Soldier (V1)", "npc_vj_hlrpar1_rus_soldier_offd_v1", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian Off-Duty Soldier (V2)", "npc_vj_hlrpar1_rus_soldier_offd_v2", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian Off-Duty Spetsnaz", "npc_vj_hlrpar1_rus_alpha_offd", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian Off-Duty Spetsnaz (V1)", "npc_vj_hlrpar1_rus_alpha_offd_v1", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian Off-Duty Spetsnaz (V2)", "npc_vj_hlrpar1_rus_alpha_offd_v2", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian Officer", "npc_vj_hlrpar1_rus_officer", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian PKM Emplacement", "npc_vj_hlrpar1_rus_pkm", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian Soldier", "npc_vj_hlrpar1_rus_soldier", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian Soldier (V1)", "npc_vj_hlrpar1_rus_soldier_v1", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian Soldier (V2)", "npc_vj_hlrpar1_rus_soldier_v2", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian Spetsnaz", "npc_vj_hlrpar1_rus_alpha", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian Spetsnaz (Savior)", "npc_vj_hlrpar1_rus_alpha_savior", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian Spetsnaz (V1)", "npc_vj_hlrpar1_rus_alpha_v1", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian Spetsnaz (V2)", "npc_vj_hlrpar1_rus_alpha_v2", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian T-90", "npc_vj_hlrpar1_rus_t90", spawnCategory, {SubCategory = subCategory})
-- Terrorists
subCategory = "Terrorists"
VJ.AddNPC("Terrorist", "npc_vj_hlrpar1_terrorist", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Terrorist (Shahid)", "npc_vj_hlrpar1_ter_shahid", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Terrorist (Urban)", "npc_vj_hlrpar1_ter_urban", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Terrorist (V1)", "npc_vj_hlrpar1_ter_v1", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Terrorist PKM Emplacement", "npc_vj_hlrpar1_ter_pkm", spawnCategory, {SubCategory = subCategory})
-- Saboteurs
subCategory = "Saboteurs"
VJ.AddNPC("Saboteur", "npc_vj_hlrpar1_saboteur", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Saboteur (Black Ops)", "npc_vj_hlrpar1_sab_blackops", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Saboteur Kamov Ka-50", "npc_vj_hlrpar1_sab_kamov", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Saboteur Kamov Ka-50 (V1)", "npc_vj_hlrpar1_sab_kamov_v1", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Saboteur PKM Emplacement", "npc_vj_hlrpar1_sab_pkm", spawnCategory, {SubCategory = subCategory})
-- Clones
subCategory = "Clones"
VJ.AddNPC("Clone Heavy Soldier", "npc_vj_hlrpar1_clo_heavy", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Clone Heavy Soldier (V1)", "npc_vj_hlrpar1_clo_heavy_v1", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Clone PKM Emplacement", "npc_vj_hlrpar1_clo_pkm", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Clone Soldier", "npc_vj_hlrpar1_clone", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Clone Soldier (V1)", "npc_vj_hlrpar1_clo_v1", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Clone Soldier (V2)", "npc_vj_hlrpar1_clo_v2", spawnCategory, {SubCategory = subCategory})
-- Zombies
subCategory = "Zombies"
VJ.AddNPC("Zombie", "npc_vj_hlrpar1_zombie", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie (V1)", "npc_vj_hlrpar1_zombie_v1", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie 4-Armed Mutant", "npc_vj_hlrpar1_z4h", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie 4-Armed Mutant (V1)", "npc_vj_hlrpar1_z4h_v1", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie 3-Armed Mutant", "npc_vj_hlrpar1_z3h", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie 3-Armed Mutant (V1)", "npc_vj_hlrpar1_z3h_v1", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie Brain Tree", "npc_vj_hlrpar1_zbrain", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie Clone", "npc_vj_hlrpar1_zclone", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie Clone (Armed)", "npc_vj_hlrpar1_zclone_armed", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie Clone (V1)", "npc_vj_hlrpar1_zclone_v1", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie Dog Mutant", "npc_vj_hlrpar1_zdog", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie Ceiling Mutant", "npc_vj_hlrpar1_zceiling", spawnCategory, {SubCategory = subCategory/*, OnCeiling = true, Offset = 0*/})
VJ.AddNPC("Zombie Ceiling Mutant (V1)", "npc_vj_hlrpar1_zceiling_v1", spawnCategory, {SubCategory = subCategory/*, OnCeiling = true, Offset = 0*/})
VJ.AddNPC("Zombie Scientist", "npc_vj_hlrpar1_zscientist", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie Scientist (Female)", "npc_vj_hlrpar1_zscientist_fem", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie Scientist (Hazmat)", "npc_vj_hlrpar1_zhazmat", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie Spetsnaz", "npc_vj_hlrpar1_zalpha", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie Spider Mutant", "npc_vj_hlrpar1_zspider", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie Spider Mutant (V1)", "npc_vj_hlrpar1_zspider_v1", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie Spider Mutant (V2)", "npc_vj_hlrpar1_zspider_v2", spawnCategory, {SubCategory = subCategory})
-- Animals
subCategory = "Animals"
VJ.AddNPC("Crow", "npc_vj_hlrpar1_crow", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Rat", "npc_vj_hlrpar1_rat", spawnCategory, {SubCategory = subCategory})
-- Spawners
VJ.AddNPC("Random Clone", "sent_vj_hlrpar1_clone", spawnCategory)
VJ.AddNPC("Random Clone Spawner", "sent_vj_hlrpar1_clo_sp", spawnCategory)
VJ.AddNPC("Random Clone Spawner (Single)", "sent_vj_hlrpar1_clo_sin", spawnCategory)
VJ.AddNPC("Random Russian", "sent_vj_hlrpar1_russian", spawnCategory)
VJ.AddNPC("Random Russian Spawner", "sent_vj_hlrpar1_rus_sp", spawnCategory)
VJ.AddNPC("Random Russian Spawner (Single)", "sent_vj_hlrpar1_rus_sin", spawnCategory)
VJ.AddNPC("Random Saboteur", "sent_vj_hlrpar1_saboteur", spawnCategory)
VJ.AddNPC("Random Saboteur Spawner", "sent_vj_hlrpar1_sab_sp", spawnCategory)
VJ.AddNPC("Random Saboteur Spawner (Single)", "sent_vj_hlrpar1_sab_sin", spawnCategory)
VJ.AddNPC("Random Terrorist", "sent_vj_hlrpar1_terrorist", spawnCategory)
VJ.AddNPC("Random Terrorist Spawner", "sent_vj_hlrpar1_ter_sp", spawnCategory)
VJ.AddNPC("Random Terrorist Spawner (Single)", "sent_vj_hlrpar1_ter_sin", spawnCategory)
VJ.AddNPC("Random Zombie", "sent_vj_hlrpar1_zombie", spawnCategory)
VJ.AddNPC("Random Zombie Spawner", "sent_vj_hlrpar1_zsp", spawnCategory)
VJ.AddNPC("Random Zombie Spawner (Single)", "sent_vj_hlrpar1_zsin", spawnCategory)

-- Paranoia 2: Savior --
spawnCategory = "HL Resurgence: Paranoia 2: Savior"
VJ.AddCategoryInfo(spawnCategory, {Icon = "vj_parr/icons/par2.png"})
subCategory = "Russians"
-- Civilians
VJ.AddNPC("Paulina Korolev", "npc_vj_hlrpar2_paulina", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Professor Pirogov", "npc_vj_hlrpar2_pirogov", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Professor Pirogov (V1)", "npc_vj_hlrpar2_pirogov_v1", spawnCategory, {SubCategory = subCategory})
-- Russian Military
VJ.AddNPC("Russian BTR-80", "npc_vj_hlrpar2_rus_btr80", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian PKM Emplacement", "npc_vj_hlrpar2_rus_pkm", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian Soldier", "npc_vj_hlrpar2_rus_soldier", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian Soldier (V1)", "npc_vj_hlrpar2_rus_soldier_v1", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian Spetsnaz", "npc_vj_hlrpar2_rus_alpha", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian Spetsnaz (V1)", "npc_vj_hlrpar2_rus_alpha_v1", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Russian Spetsnaz (V2)", "npc_vj_hlrpar2_rus_alpha_v2", spawnCategory, {SubCategory = subCategory})
-- Clones
subCategory = "Clones"
VJ.AddNPC("Clone PKM Emplacement", "npc_vj_hlrpar2_clo_pkm", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Clone Soldier", "npc_vj_hlrpar2_clone", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Clone Soldier (1.0)", "npc_vj_hlrpar2_clone_v1", spawnCategory, {SubCategory = subCategory})
-- Zombies
subCategory = "Zombies"
VJ.AddNPC("Zombie", "npc_vj_hlrpar2_zombie", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie (Classic)", "npc_vj_hlrpar2_zclassic", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie (V1)", "npc_vj_hlrpar2_zombie_v1", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie Clone Soldier", "npc_vj_hlrpar2_zclone", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie Dog", "npc_vj_hlrpar2_zdog", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie General", "npc_vj_hlrpar2_zgeneral", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie Elite Soldier", "npc_vj_hlrpar2_zarmed_elite", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie Officer", "npc_vj_hlrpar2_zarmed_officer", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie Soldier", "npc_vj_hlrpar2_zarmed", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie Soldier (1.0)", "npc_vj_hlrpar2_zarmed_v1", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie (Rotten)", "npc_vj_hlrpar2_zrotten", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie RHB Soldier", "npc_vj_hlrpar2_zrhb", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie Scientist", "npc_vj_hlrpar2_zscientist", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie Scientist (Female)", "npc_vj_hlrpar2_zscientist_fem", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie Scientist (Female) (1.0)", "npc_vj_hlrpar2_zscientist_fem_v1", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie Scientist (Hazmat)", "npc_vj_hlrpar2_zhazmat", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie Spider", "npc_vj_hlrpar2_zspider", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie Striker Mutant", "npc_vj_hlrpar2_zstriker", spawnCategory, {SubCategory = subCategory})
-- Animals
subCategory = "Animals"
VJ.AddNPC("Rat", "npc_vj_hlrpar2_rat", spawnCategory, {SubCategory = subCategory})
-- Spawners
VJ.AddNPC("Random Clone", "sent_vj_hlrpar2_clone", spawnCategory)
VJ.AddNPC("Random Clone Spawner", "sent_vj_hlrpar2_clo_sp", spawnCategory)
VJ.AddNPC("Random Clone Spawner (Single)", "sent_vj_hlrpar2_clo_sin", spawnCategory)
VJ.AddNPC("Random Russian", "sent_vj_hlrpar2_russian", spawnCategory)
VJ.AddNPC("Random Russian Spawner", "sent_vj_hlrpar2_rus_sp", spawnCategory)
VJ.AddNPC("Random Russian Spawner (Single)", "sent_vj_hlrpar2_rus_sin", spawnCategory)
VJ.AddNPC("Random Zombie", "sent_vj_hlrpar2_zombie", spawnCategory)
VJ.AddNPC("Random Zombie Spawner", "sent_vj_hlrpar2_zsp", spawnCategory)
VJ.AddNPC("Random Zombie Spawner (Single)", "sent_vj_hlrpar2_zsin", spawnCategory)

-- Decals
game.AddDecal("VJ_ParR1_Blood_Red", {"vj_parr/decals/parr1_blood01", "vj_parr/decals/parr1_blood02", "vj_parr/decals/parr1_blood03", "vj_parr/decals/parr1_blood04", "vj_parr/decals/parr1_blood05", "vj_parr/decals/parr1_blood06", "vj_parr/decals/parr1_blood07"})
game.AddDecal("VJ_ParR1_Blood_Red_Large", {"vj_parr/decals/parr1_bloodbigsplat", "vj_parr/decals/parr1_bloodbigsplat2"})
game.AddDecal("VJ_ParR1_Brains", "vj_parr/decals/parr1_brains")
game.AddDecal("VJ_ParR1_Impact", "vj_parr/decals/parr1_shot")
game.AddDecal("VJ_ParR1_Scorch", {"vj_parr/decals/parr1_scorch1", "vj_parr/decals/parr1_scorch2", "vj_parr/decals/parr1_scorch3"})
game.AddDecal("VJ_ParR2_Blood_Red", {"vj_parr/decals/parr2_blood1", "vj_parr/decals/parr2_blood2", "vj_parr/decals/parr2_blood3", "vj_parr/decals/parr2_blood4", "vj_parr/decals/parr2_blood5", "vj_parr/decals/parr2_blood6", "vj_parr/decals/parr2_blood7"})
game.AddDecal("VJ_ParR2_Impact", {"vj_parr/decals/parr2_shot1", "vj_parr/decals/parr2_shot2", "vj_parr/decals/parr2_shot3"})
game.AddDecal("VJ_ParR2_Scorch", {"vj_parr/decals/parr2_scorch1", "vj_parr/decals/parr2_scorch2", "vj_parr/decals/parr2_scorch3"})

-- Particles
VJ.AddParticle("particles/vj_parr_blood.pcf", {
    "vj_parr1_blood_red",
    "vj_parr1_blood_red_large",
    "vj_parr1_blood_boob_red",
    "vj_parr2_blood_red",
    "vj_parr2_blood_red_large"
})

-- Add to paint tool
list.Add("PaintMaterials", "VJ_ParR1_Blood_Red")
list.Add("PaintMaterials", "VJ_ParR1_Blood_Red_Large")
list.Add("PaintMaterials", "VJ_ParR1_Brains")
list.Add("PaintMaterials", "VJ_ParR1_Impact")
list.Add("PaintMaterials", "VJ_ParR1_Scorch")
list.Add("PaintMaterials", "VJ_ParR2_Blood_Red")
list.Add("PaintMaterials", "VJ_ParR2_Impact")
list.Add("PaintMaterials", "VJ_ParR2_Scorch")

-- Precache
util.PrecacheModel("models/vj_parr/par1/gibs/hgib1.mdl")
util.PrecacheModel("models/vj_parr/par1/gibs/hgib2.mdl")
util.PrecacheModel("models/vj_parr/par1/gibs/hgib3.mdl")
util.PrecacheModel("models/vj_parr/par1/gibs/hgib4.mdl")
util.PrecacheModel("models/vj_parr/par1/gibs/hgib5.mdl")
util.PrecacheModel("models/vj_parr/par1/gibs/hgib6.mdl")
util.PrecacheModel("models/vj_parr/par1/gibs/hgib7.mdl")
util.PrecacheModel("models/vj_parr/par1/gibs/metalplategibs_green.mdl")
util.PrecacheModel("models/vj_parr/par1/gibs/metalplategibs_green2.mdl")
util.PrecacheModel("models/vj_parr/par1/gibs/metalplategibs_green3.mdl")
util.PrecacheModel("models/vj_parr/par1/gibs/metalplategibs_green4.mdl")
util.PrecacheModel("models/vj_parr/par1/gibs/metalplategibs_green5.mdl")
util.PrecacheModel("models/vj_parr/par1/gibs/metalplategibs_green6.mdl")
util.PrecacheModel("models/vj_parr/par1/gibs/metalplategibs_green7.mdl")

-- Weapon Sounds
local SNDLVL_GUNFIRE = 140
local PITCH_NORM = 100
local PITCH_RANDOM = {90, 110}

-- Paranoia
sound.Add({
    name = "VJ.ParR1_AK74.Single",
    channel = CHAN_WEAPON,
    volume = 1.0,
    level = SNDLVL_GUNFIRE,
    pitch = PITCH_RANDOM,
    sound = {
        "^vj_parr/par1/weapons/ak74/ak74-1.wav",
        "^vj_parr/par1/weapons/ak74/ak74-2.wav"
    }
})
sound.Add({
    name = "VJ.ParR1_AKS.Single",
    channel = CHAN_WEAPON,
    volume = 1.0,
    level = SNDLVL_GUNFIRE,
    pitch = PITCH_RANDOM,
    sound = {
        "^vj_parr/par1/weapons/aks/aks_fire1.wav",
        "^vj_parr/par1/weapons/aks/aks_fire2.wav",
        "^vj_parr/par1/weapons/aks/aks_fire3.wav"
    }
})
sound.Add({
    name = "VJ.ParR1_AKS_Sup.Single",
    channel = CHAN_WEAPON,
    volume = 1.0,
    level = SNDLVL_GUNFIRE,
    pitch = PITCH_RANDOM,
    sound = {
        "^vj_parr/par1/weapons/aks/suppressed/aks_fire1.wav",
        "^vj_parr/par1/weapons/aks/suppressed/aks_fire2.wav",
        "^vj_parr/par1/weapons/aks/suppressed/aks_fire3.wav"
    }
})
sound.Add({
    name = "VJ.ParR1_AKS_Savior.Single",
    channel = CHAN_WEAPON,
    volume = 1.0,
    level = SNDLVL_GUNFIRE,
    pitch = PITCH_RANDOM,
    sound = {
        "^vj_parr/par1/weapons/aks/savior/aks_fire1.wav",
        "^vj_parr/par1/weapons/aks/savior/aks_fire2.wav",
        "^vj_parr/par1/weapons/aks/savior/aks_fire3.wav"
    }
})
sound.Add({
    name = "VJ.ParR1_APS.Single",
    channel = CHAN_WEAPON,
    volume = 1.0,
    level = SNDLVL_GUNFIRE,
    pitch = PITCH_RANDOM,
    sound =
        "^vj_parr/par1/weapons/aps/aps_fire.wav"
})
sound.Add({
    name = "VJ.ParR1_Glock17.Single",
    channel = CHAN_WEAPON,
    volume = 1.0,
    level = SNDLVL_GUNFIRE,
    pitch = PITCH_RANDOM,
    sound =
        "^vj_parr/par1/weapons/glock/glock_fire.wav"
})
sound.Add({
    name = "VJ.ParR1_Groza.Single",
    channel = CHAN_WEAPON,
    volume = 1.0,
    level = SNDLVL_GUNFIRE,
    pitch = PITCH_RANDOM,
    sound = {
        "^vj_parr/par1/weapons/groza/groza_fire1.wav",
        "^vj_parr/par1/weapons/groza/groza_fire2.wav",
        "^vj_parr/par1/weapons/groza/groza_fire3.wav"
    }
})
sound.Add({
    name = "VJ.ParR1_MP5.Single",
    channel = CHAN_WEAPON,
    volume = 1.0,
    level = SNDLVL_GUNFIRE,
    pitch = PITCH_RANDOM,
    sound = {
        "^vj_parr/par1/weapons/mp5/hks1.wav",
        "^vj_parr/par1/weapons/mp5/hks2.wav"
    }
})
sound.Add({
    name = "VJ.ParR1_PKM.Single",
    channel = CHAN_WEAPON,
    volume = 1.0,
    level = SNDLVL_GUNFIRE,
    pitch = PITCH_RANDOM,
    sound = {
        "^vj_parr/par1/weapons/pkm/rpk_fire1.wav",
        "^vj_parr/par1/weapons/pkm/rpk_fire2.wav",
        "^vj_parr/par1/weapons/pkm/rpk_fire3.wav"
    }
})
sound.Add({
    name = "VJ.ParR1_SPAS12.Single",
    channel = CHAN_WEAPON,
    volume = 1.0,
    level = SNDLVL_GUNFIRE,
    pitch = PITCH_RANDOM,
    sound = {
        "^vj_parr/par1/weapons/spas12/spas12-1.wav",
        "^vj_parr/par1/weapons/spas12/spas12-2.wav"
    }
})
sound.Add({
    name = "VJ.ParR1_VAL.Single",
    channel = CHAN_WEAPON,
    volume = 1.0,
    level = SNDLVL_GUNFIRE,
    pitch = PITCH_RANDOM,
    sound = {
        "^vj_parr/par1/weapons/val/val_fire1.wav",
        "^vj_parr/par1/weapons/val/val_fire2.wav",
        "^vj_parr/par1/weapons/val/val_fire3.wav"
    }
})
sound.Add({
    name = "VJ.ParR1_Turret.Single",
    channel = CHAN_WEAPON,
    volume = 1.0,
    level = SNDLVL_GUNFIRE,
    pitch = PITCH_RANDOM,
    sound =
        "^vj_parr/par1/turret/tu_fire1.wav"
})
sound.Add({
    name = "VJ.ParR1_MG.Single",
    channel = CHAN_WEAPON,
    volume = 1.0,
    level = SNDLVL_GUNFIRE,
    pitch = PITCH_RANDOM,
    sound =
        "^vj_parr/par1/weapons/machinegun_fire.wav"
})
sound.Add({
    name = "VJ.ParR1_Cannon.Single",
    channel = CHAN_STATIC,
    volume = 1.0,
    level = SNDLVL_GUNFIRE,
    pitch = PITCH_RANDOM,
    sound =
        "^vj_parr/par1/tanks/biggun2.wav"
})
sound.Add({
    name = "VJ.ParR1_Explosion.Single",
    channel = CHAN_STATIC,
    volume = 1.0,
    level = SNDLVL_GUNFIRE,
    pitch = PITCH_NORM,
    sound = {
        "^vj_parr/par1/weapons/explode3.wav",
        "^vj_parr/par1/weapons/explode4.wav",
        "^vj_parr/par1/weapons/explode5.wav"
    }
})

-- Paranoia 2: Savior
sound.Add({
    name = "VJ.ParR2_AKS.Single",
    channel = CHAN_WEAPON,
    volume = 1.0,
    level = SNDLVL_GUNFIRE,
    pitch = PITCH_RANDOM,
    sound =
        "^vj_parr/par2/weapons/aks/aks_fire1.wav"
})
sound.Add({
    name = "VJ.ParR2_AK74.Single",
    channel = CHAN_WEAPON,
    volume = 1.0,
    level = SNDLVL_GUNFIRE,
    pitch = PITCH_RANDOM,
    sound = {
        "^vj_parr/par2/weapons/ak74/ak74_fire1-inside.wav",
        "^vj_parr/par2/weapons/ak74/ak74_fire2-inside.wav"
    }
})
sound.Add({
    name = "VJ.ParR2_Groza.Single",
    channel = CHAN_WEAPON,
    volume = 1.0,
    level = SNDLVL_GUNFIRE,
    pitch = PITCH_RANDOM,
    sound =
        "^vj_parr/par2/weapons/groza/groza-inside.wav"
})
sound.Add({
    name = "VJ.ParR2_KS23.Single",
    channel = CHAN_WEAPON,
    volume = 1.0,
    level = SNDLVL_GUNFIRE,
    pitch = PITCH_RANDOM,
    sound =
        "^vj_parr/par2/weapons/ks23/ks-23-outside.wav"
})
sound.Add({
    name = "VJ.ParR2_PKM.Single",
    channel = CHAN_WEAPON,
    volume = 1.0,
    level = SNDLVL_GUNFIRE,
    pitch = PITCH_RANDOM,
    sound =
        "^vj_parr/par2/weapons/pkm/pkm_outside.wav"
})
sound.Add({
    name = "VJ.ParR2_VAL.Single",
    channel = CHAN_WEAPON,
    volume = 1.0,
    level = SNDLVL_GUNFIRE,
    pitch = PITCH_RANDOM,
    sound =
        "^vj_parr/par2/weapons/val/vss_fire1.wav"
})
sound.Add({
    name = "VJ.ParR2_Explosion.Single",
    channel = CHAN_STATIC,
    volume = 1.0,
    level = SNDLVL_GUNFIRE,
    pitch = PITCH_NORM,
    sound = {
        "^vj_parr/par2/weapons/explode3.wav",
        "^vj_parr/par2/weapons/explode4.wav",
        "^vj_parr/par2/weapons/explode5.wav"
    }
})

local excludedMats = {
    [MAT_ANTLION] = true,
    [MAT_ALIENFLESH] = true,
    [MAT_BLOODYFLESH] = true,
    [MAT_FLESH] = true
}
--
function VJ.ParR1_Effect_Impact(tr)
    if excludedMats[tr.MatType] then return end
    local effectData = EffectData()
    effectData:SetEntity(tr.Entity)
    effectData:SetStart(tr.StartPos)
    effectData:SetOrigin(tr.HitPos)
    effectData:SetNormal(tr.HitNormal)
    effectData:SetHitBox(tr.HitBox)
    effectData:SetSurfaceProp(tr.SurfaceProps)
    effectData:SetFlags(1)
    util.Effect("Impact_GMOD", effectData)
    util.Decal("VJ_ParR1_Impact", tr.HitPos + tr.HitNormal, tr.HitPos - tr.HitNormal)
    return true
end

function VJ.ParR2_Effect_Impact(tr)
    if excludedMats[tr.MatType] then return end
    local effectData = EffectData()
    effectData:SetEntity(tr.Entity)
    effectData:SetStart(tr.StartPos)
    effectData:SetOrigin(tr.HitPos)
    effectData:SetNormal(tr.HitNormal)
    effectData:SetHitBox(tr.HitBox)
    effectData:SetSurfaceProp(tr.SurfaceProps)
    effectData:SetFlags(1)
    util.Effect("Impact_GMOD", effectData)
    util.Decal("VJ_ParR2_Impact", tr.HitPos + tr.HitNormal, tr.HitPos - tr.HitNormal)
    return true
end

local bit_bor = bit.bor

-- ConVars
VJ.AddConVar("VJ_ParR_Hostile_Russians", 0, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))
VJ.AddConVar("VJ_ParR_Hostile_Terrorists", 0, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))
VJ.AddConVar("VJ_ParR_Friendly_Clones", 0, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))
VJ.AddConVar("VJ_ParR_Zombie_BreakDoors", 1, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))
VJ.AddConVar("VJ_ParR_Zombie_Infection", 1, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))
VJ.AddConVar("VJ_ParR_Zombie_Disarm", 1, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))
//VJ.AddConVar("VJ_ParR_DropWeapon", 1, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))
VJ.AddConVar("VJ_ParR_Brain_Par2", 0, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))
VJ.AddConVar("VJ_ParR_Zombie_InfectionChance", 2, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))
VJ.AddConVar("VJ_ParR_Brain_MaxDistance", 2000, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))

-- Configure Menu
if CLIENT then
    surface.CreateFont("VJ_ParR_Font", {
        font = "Stencil",
        size = 14,
        weight = 50,
        antialias = true
    })
    hook.Add("PopulateToolMenu", "VJ_ADDTOMENU_HLRPAR", function()
        spawnmenu.AddToolMenuOption("DrVrej", "SNPC Configures", "Paranoia Resurgence", "Paranoia Resurgence", "", "", function(panel)
            if !game.SinglePlayer() and !LocalPlayer():IsAdmin() then
                panel:Help("#vjbase.menu.general.admin.not"):SetFont("VJ_ParR_Font")
                panel:Help("#vjbase.menu.general.admin.only"):SetFont("VJ_ParR_Font")
                return
            end
            panel:Help("#vjbase.menu.general.admin.only"):SetFont("VJ_ParR_Font")
            panel:Help("#vjbase.menu.general.npc.note.future"):SetFont("VJ_ParR_Font")
            panel:AddControl("Button", {Text = "#vjbase.menu.general.reset.everything", Command = "VJ_ParR_Hostile_Russians 0\nVJ_ParR_Hostile_Terrorists 0\nVJ_ParR_Friendly_Clones 0\nVJ_ParR_Zombie_BreakDoors 1\nVJ_ParR_Zombie_Infection 1\nVJ_ParR_Zombie_Disarm 1\nVJ_ParR_DropWeapon 1\nVJ_ParR_Brain_Par2 0\nVJ_ParR_Brain_MaxDistance 2000\nVJ_ParR_Zombie_InfectionChance 2"}):SetFont("VJ_ParR_Font")
            panel:Help("Server-Side Options:"):SetFont("VJ_ParR_Font")
            panel:CheckBox("Russians Are Hostile?", "VJ_ParR_Hostile_Russians").Label:SetFont("VJ_ParR_Font")
            panel:CheckBox("Terrorists Are Allied With Nobody?", "VJ_ParR_Hostile_Terrorists").Label:SetFont("VJ_ParR_Font")
            panel:CheckBox("Clones Are Friendly?", "VJ_ParR_Friendly_Clones").Label:SetFont("VJ_ParR_Font")
            panel:ControlHelp("Note: If Hostile Russians option is enabled, Clones will also be on the same faction."):SetFont("VJ_ParR_Font")
            panel:CheckBox("Zombies Can Break Doors?", "VJ_ParR_Zombie_BreakDoors").Label:SetFont("VJ_ParR_Font")
            panel:CheckBox("Zombies Infect Victims On Death?", "VJ_ParR_Zombie_Infection").Label:SetFont("VJ_ParR_Font")
            panel:ControlHelp("Note: Will only apply to valid biped models."):SetFont("VJ_ParR_Font")
            panel:CheckBox("Zombies Can Disarm Players?", "VJ_ParR_Zombie_Disarm").Label:SetFont("VJ_ParR_Font")
            //panel:CheckBox("Weapons Drop On Death For Static Corpses?", "VJ_ParR_DropWeapon").Label:SetFont("VJ_ParR_Font")
            panel:CheckBox("Brain Tree Spawns Par2 Zombies?", "VJ_ParR_Brain_Par2").Label:SetFont("VJ_ParR_Font")
            panel:NumSlider("Infection Chance", "VJ_ParR_Zombie_InfectionChance", 1, 100, 0).Label:SetFont("VJ_ParR_Font")
            panel:ControlHelp("Chance to be infected upon killed by zombie."):SetFont("VJ_ParR_Font")
            panel:ControlHelp("Ex: 1 = 100%, 100 = 1%."):SetFont("VJ_ParR_Font")
            panel:NumSlider("Brain Tree Distance", "VJ_ParR_Brain_MaxDistance", 500, 100000, 0).Label:SetFont("VJ_ParR_Font")
            panel:ControlHelp("Max distance the Brain Tree can send out signals."):SetFont("VJ_ParR_Font")
        end)
    end)
    /*hook.Add("PopulateNPCs", "VJ_ParR_CategoryFont", function(pnlContent, tree, node)
        timer.Simple(0, function()
            if IsValid(tree) then
                for _, child in ipairs(tree:Root():GetChildNodes()) do
                    local childText = child:GetText()
                    if childText == "HL Resurgence: Paranoia" or childText == "HL Resurgence: Paranoia 2 Savior" then
                        child.Label:SetFont("VJ_ParR_Font")
                        child:SizeToContents()
                    end
                end
            end
        end)
    end)*/
end