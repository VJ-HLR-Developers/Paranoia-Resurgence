/*-----------------------------------------------
    *** Copyright (c) 2012-2026 by DrVrej, All rights reserved. ***
    No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
    without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
AddCSLuaFile()

ENT.Base = "obj_vj_spawner_base"
ENT.Type = "anim"
ENT.PrintName = "Random Terrorist Spawner"
ENT.Author = "Darkborn"
ENT.Contact = "http://steamcommunity.com/groups/vrejgaming"
ENT.Category = "Paranoia Resurgence"
--------------------------------------------------------------------------------
if !SERVER then return end

local entsList = {
    "npc_vj_hlrpar1_terrorist",
    "npc_vj_hlrpar1_ter_v1",
    "npc_vj_hlrpar1_ter_shahid:3",
    "npc_vj_hlrpar1_ter_urban:3"
}
ENT.EntitiesToSpawn = {
    {SpawnPosition = Vector(0, 0, 10), Entities = entsList},
    {SpawnPosition = Vector(50, 50, 10), Entities = entsList},
    {SpawnPosition = Vector(50, -50, 10), Entities = entsList},
    {SpawnPosition = Vector(-50, 50, 10), Entities = entsList},
    {SpawnPosition = Vector(-50, -50, 10), Entities = entsList}
}