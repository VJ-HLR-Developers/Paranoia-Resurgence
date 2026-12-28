/*-----------------------------------------------
    *** Copyright (c) 2012-2027 by DrVrej, All rights reserved. ***
    No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
    without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
AddCSLuaFile()

ENT.Base = "obj_vj_spawner_base"
ENT.Type = "anim"
ENT.PrintName = "Random Russian Spawner"
ENT.Author = "Darkborn"
ENT.Contact = "http://steamcommunity.com/groups/vrejgaming"
ENT.Category = "Paranoia Resurgence"
--------------------------------------------------------------------------------
if !SERVER then return end

local entsList = {
    "npc_vj_hlrpar1_rus_soldier",
    "npc_vj_hlrpar1_rus_soldier_v1",
    "npc_vj_hlrpar1_rus_soldier_v2",
    "npc_vj_hlrpar1_rus_ng:3",
    "npc_vj_hlrpar1_rus_gru:3",
    "npc_vj_hlrpar1_rus_alpha:5",
    "npc_vj_hlrpar1_rus_alpha_savior:5",
    "npc_vj_hlrpar1_rus_alpha_v1:5",
    "npc_vj_hlrpar1_rus_alpha_v2:5",
    "npc_vj_hlrpar1_rus_general_v1:10"
}
ENT.EntitiesToSpawn = {
    {SpawnPosition = Vector(0, 0, 10), Entities = entsList},
    {SpawnPosition = Vector(50, 50, 10), Entities = entsList},
    {SpawnPosition = Vector(50, -50, 10), Entities = entsList},
    {SpawnPosition = Vector(-50, 50, 10), Entities = entsList},
    {SpawnPosition = Vector(-50, -50, 10), Entities = entsList},
}