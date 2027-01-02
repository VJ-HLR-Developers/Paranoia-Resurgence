AddCSLuaFile("shared.lua")
include("shared.lua")
/*-----------------------------------------------
    *** Copyright (c) 2012-2027 by DrVrej, All rights reserved. ***
    No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
    without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = "models/vj_parr/par1/custom/dog.mdl"
ENT.StartHealth = 200
ENT.HullType = HULL_WIDE_SHORT
ENT.ControllerParams = {
    FirstP_Bone = "joint4",
    FirstP_Offset = Vector(10, 0, 11.5),
    FirstP_ShrinkBone = false
}

ENT.VJ_NPC_Class = {"CLASS_ZOMBIE"}
ENT.BloodColor = VJ.BLOOD_COLOR_RED
ENT.BloodParticle = "vj_parr1_blood_red"
ENT.BloodDecal = "VJ_ParR1_Blood_Red"
ENT.HasBloodPool = false
ENT.Immune_Toxic = true

ENT.HasMeleeAttack = true
ENT.AnimTbl_MeleeAttack = {ACT_MELEE_ATTACK1, ACT_MELEE_ATTACK2}
ENT.TimeUntilMeleeAttackDamage = false
ENT.HasMeleeAttackKnockBack = true

ENT.HasRangeAttack = true
ENT.AnimTbl_RangeAttack = ACT_RANGE_ATTACK1
ENT.RangeAttackProjectiles = "obj_vj_hlr1_toxicspit"
ENT.TimeUntilRangeAttackProjectileRelease = false
ENT.NextRangeAttackTime = 1.5
ENT.RangeAttackMaxDistance = 784
ENT.RangeAttackMinDistance = 256

ENT.LimitChaseDistance = "OnlyRange"
ENT.LimitChaseDistance_Max = "UseRangeDistance"
ENT.LimitChaseDistance_Min = "UseRangeDistance"

ENT.CanTurnWhileMoving = false
ENT.CanEat = true
ENT.EatCooldown = 5

ENT.CanFlinch = true
ENT.AnimTbl_Flinch = ACT_SMALL_FLINCH

ENT.HasDeathAnimation = true
ENT.AnimTbl_Death = {ACT_DIESIMPLE, ACT_DIEFORWARD}
ENT.DisableFootStepSoundTimer = true
ENT.HasBreathSound = false

ENT.SoundTbl_FootStep = {"vj_parr/par1/player/pl_wood_scr1.wav", "vj_parr/par1/player/pl_wood_scr2.wav", "vj_parr/par1/player/pl_wood_scr3.wav", "vj_parr/par1/player/pl_wood_scr4.wav"}
ENT.SoundTbl_Breath = "vj_parr/par2/shared/hungrysoldier.wav"
ENT.SoundTbl_Alert = {"vj_parr/par1/bullchicken/bc_idle1.wav", "vj_parr/par1/bullchicken/bc_idle2.wav", "vj_parr/par1/bullchicken/bc_idle2.wav", "vj_parr/par1/bullchicken/bc_idle3.wav", "vj_parr/par1/bullchicken/bc_idle4.wav"}
ENT.SoundTbl_BeforeMeleeAttack = {"vj_parr/par1/bullchicken/bc_attackgrowl.wav", "vj_parr/par1/bullchicken/bc_attackgrowl2.wav", "vj_parr/par1/bullchicken/bc_attackgrowl3.wav"}
ENT.SoundTbl_MeleeAttack = {"vj_parr/par1/bullchicken/bc_bite1.wav", "vj_parr/par1/bullchicken/bc_bite2.wav", "vj_parr/par1/bullchicken/bc_bite3.wav"}
ENT.SoundTbl_MeleeAttackMiss = {"vj_parr/par1/zombie/claw_miss1.wav", "vj_parr/par1/zombie/claw_miss2.wav"}
ENT.SoundTbl_RangeAttack = {"vj_parr/par1/bullchicken/bc_attack2.wav", "vj_parr/par1/bullchicken/bc_attack3.wav"}
ENT.SoundTbl_Pain = {"vj_parr/par1/bullchicken/bc_pain1.wav", "vj_parr/par1/bullchicken/bc_pain2.wav", "vj_parr/par1/bullchicken/bc_pain3.wav", "vj_parr/par1/bullchicken/bc_pain4.wav"}
ENT.SoundTbl_Death = {"vj_parr/par1/bullchicken/bc_die1.wav", "vj_parr/par1/bullchicken/bc_die2.wav", "vj_parr/par1/bullchicken/bc_die3.wav"}
ENT.SoundTbl_Impact = {"vj_parr/par1/shared/bullet_hit1.wav", "vj_parr/par1/shared/bullet_hit2.wav"}

-- Custom
ENT.Zombie_Buffed = false
ENT.Zombie_AttackingDoor = false
ENT.Zombie_NextDoorAttackAnimT = 0
ENT.Zombie_DoorEnt = NULL
ENT.Brain_Ent = NULL

local ACT_EAT;

local doorEnts = {
    prop_door = true,
    prop_door_rotating = true,
    func_door = true,
    func_door_rotating = true
}
local math_clamp = math.Clamp
local math_random = math.random

local doorPound = {"vj_parr/par1/shared/metal1.wav", "vj_parr/par1/shared/metal2.wav", "vj_parr/par1/shared/metal3.wav", "vj_parr/par1/shared/metal4.wav"}
local doorBreak = {"vj_parr/par1/shared/bustmetal1.wav", "vj_parr/par1/shared/bustmetal2.wav"}
--
function ENT:OnInput(key, activator, caller, data)
    //print(key)
    if key == "step" then
        self:PlayFootstepSound()
    elseif key == "melee_whip" then
        self.MeleeAttackDamage = 25
        self:ExecuteMeleeAttack()
    elseif key == "melee_bite" then
        self.MeleeAttackDamage = 15
        self:ExecuteMeleeAttack()
    elseif key == "range" then
        self:ExecuteRangeAttack()
    elseif key == "body" then
        VJ.EmitSound(self, "vj_parr/par1/shared/bodydrop" .. math_random(1, 2) .. ".wav", 75, 100)
        local watLevel = self:WaterLevel()
        if watLevel > 0 and watLevel < 3 then
            ParticleEffect("water_splash_01", self:GetPos(), Angle())
            VJ.EmitSound(self, "vj_parr/par1/shared/splash_impact1.wav", 75, 100)
            /*local effectdata = EffectData()
            effectdata:SetOrigin(self:GetPos())
            effectdata:SetScale(10)
            util.Effect("watersplash", effectdata)*/
        end
    end
    if key == "melee_whip" or key == "melee_bite" then
        if IsValid(self.Zombie_DoorEnt) then
            VJ.EmitSound(self, doorPound, 75, 100)
            local doorDmg = self.MeleeAttackDamage
            local door = self.Zombie_DoorEnt
            if door.doorHP == nil then
                door.doorHP = 200 - doorDmg
            elseif door.doorHP <= 0 then
                return
            else
                door.doorHP = door.doorHP - doorDmg
            end
            if doorEnts[door:GetClass()] and door.doorHP <= 0 then
                self:BreakDoor(door)
            end
        end
    end
end

function ENT:PreInit()
    if GetConVar("VJ_ParR_Zombie_BreakDoors"):GetInt() == 1 then
        self.CanOpenDoors = false
    end
end

function ENT:Init()
    hook.Add("PlayerButtonDown", self, function(self, ply, button)
        if ply.VJ_Controlling and IsValid(ply.VJ_Controller) then
            local contEnt = ply.VJ_Controller
            if contEnt:GetNPC() == self then
                contEnt:GetNPC():OnKeyPressed(ply, button)
            end
        end
    end)

    ACT_EAT = util.GetActivityIDByName("ACT_EAT")

    self:SetCollisionBounds(Vector(30, 30, 44), Vector(-30, -30, 0))
    self:SetSurroundingBounds(Vector(80, 80, 150), Vector(-80, -80, 0))
end

function ENT:Controller_Initialize(ply, controlEnt)
    ply:ChatPrint("E: Use")
    if GetConVar("VJ_ParR_Zombie_BreakDoors"):GetInt() == 1 then ply:ChatPrint("DUCK: Attack Door") end
    function controlEnt:OnThink()
        local myNPC = self:GetNPC()
        local myCamMode = self:GetCameraMode()
        myNPC:SetArrivalSpeed(9999)
        self.VJC_NPC_CanTurn = myCamMode == 2
        self.VJC_BullseyeTracking = (myNPC:IsMoving() and myCamMode == 1) or myCamMode == 2
    end
end

function ENT:OnKeyPressed(ply, key)
    if key == KEY_E then
        local eyePos = self:EyePos()
        local tr = util.TraceLine({
            start = eyePos,
            endpos = eyePos + ply:GetAimVector() * 125,
            filter = {self, ply}
        })
        local ent = tr.Entity
        if tr.Hit and IsValid(ent) then
            //self:PlayAnim(ACT_OPEN_DOOR, true, false)
            ent:Fire("Use", nil, 0, ply, self)
        end
    end
end

function ENT:OnThinkActive()
    if GetConVar("VJ_ParR_Zombie_BreakDoors"):GetInt() == 0 then return end
    if self.Dead or self.Flinching or self:GetState() == VJ_STATE_ONLY_ANIMATION_NOATTACK then self.Zombie_DoorEnt = NULL return end
    if !IsValid(self.Zombie_DoorEnt) and !self.Zombie_AttackingDoor and ((!self.VJ_Controlled) or (self.VJ_Controlled and self.VJ_Controller:GetPlayer():KeyDown(IN_DUCK))) then
        for _, v in pairs(ents.FindInSphere(self:GetPos(), 35)) do
            local vClass = v:GetClass()
            if IsValid(v) and doorEnts[vClass] and v:Visible(self) then
                local anim = string_lower(v:GetSequenceName(v:GetSequence()))
                if vClass == "prop_door_rotating" and !string_find(anim, "locked") then
                    self.Zombie_AttackingDoor = true
                end
                self.Zombie_AttackingDoor = true
                self.Zombie_DoorEnt = v
                break
            end
        end
    else
        if IsValid(self.Zombie_DoorEnt) then
            local curTime = CurTime()
            local door = self.Zombie_DoorEnt
            local dist = VJ.GetNearestDistance(self, door)
            if IsValid(door) and self.Zombie_AttackingDoor and (self.AttackAnimTime > curTime /*or !door:Visible(self)*/ or dist > 35) then self.Zombie_AttackingDoor = false self.Zombie_DoorEnt = NULL self:SetState() return end
            if IsValid(door) and self.Zombie_NextDoorAttackAnimT < curTime and self:GetSequenceActivity(self:GetIdealSequence()) != ACT_MELEE_ATTACK1 and self:GetSequenceActivity(self:GetIdealSequence()) != ACT_MELEE_ATTACK2 then
                local anim = VJ.PICK(self.AnimTbl_MeleeAttack)
                self:SetTurnTarget(door, 1)
                self:PlaySoundSystem("BeforeMeleeAttack")
                self:PlayAnim(anim, true, false)
                self:SetState(VJ_STATE_ONLY_ANIMATION)
                self.Zombie_NextDoorAttackAnimT = curTime + VJ.AnimDuration(self, anim)
            end
        end
    end
    if !IsValid(self.Zombie_DoorEnt) and self.Zombie_AttackingDoor then
        self.Zombie_AttackingDoor = false
        self:SetState()
        /*if self.CurrentSchedule then
            self.CurrentSchedule = nil
            self.CurrentTask = nil
            self.CurrentTaskID = nil
        end
        self.NextIdleStandTime = 0
        self.NextIdleTime = 0
        self.NextChaseTime = 0
        self.AnimLockTime = 0
        self.PauseAttacks = false*/
    end
end

function ENT:OnAlert(ent)
    if math_random(1, 3) == 1 then
        if ent.VJ_ID_Headcrab then
            self:PlayAnim("seecrab", true, false, true)
        else
            self:PlayAnim(ACT_HOP, true, false, true)
        end
    end
end

function ENT:MeleeAttackKnockbackVelocity(ent)
    return self:GetForward() * 55 + self:GetUp() * 255
end

local wepIgnore = {
    ["weapon_physgun"] = true,
    ["gmod_tool"] = true,
    ["gmod_camera"] = true,
    ["weapon_hands"] = true,
    ["weapon_empty_hands"] = true,
    ["gmod_hands"] = true,
    ["weapon_fists"] = true,
    ["weapon_bsmod_punch"] = true,
    ["sligwolf_weapon_hands"] = true
}
--
function ENT:OnMeleeAttackExecute(status, ent, isProp)
    if GetConVar("VJ_ParR_Zombie_Disarm"):GetInt() == 0 then return end
    if status == "PreDamage" and ent:IsPlayer() then
        local wep = ent:GetActiveWeapon()
        if IsValid(wep) and !wepIgnore[wep:GetClass()] and math_random(1, 5) == 1 then
            local vel = ent:GetForward() * 150 + ent:GetUp() * 150
            ent:DropWeapon(wep, nil, vel)
        end
    end
end

function ENT:RangeAttackProjPos(projectile)
    return self:GetAttachment(self:LookupAttachment("mouth")).Pos
end

function ENT:RangeAttackProjVel(projectile)
    ParticleEffect("vj_hlr_spit_acid_spawn", self:GetPos() + self:OBBCenter() + self:GetForward() * 35, self:GetForward():Angle(), projectile)
    return VJ.CalculateTrajectory(self, self.EnemyData.Target, "Curve", projectile:GetPos(), 1, 10)
end

function ENT:OnRangeAttackExecute(status, enemy, projectile)
    if status == "PostSpawn" then
        projectile.RadiusDamage = 20
        projectile.SoundTbl_Idle = {
            "vj_parr/par1/bullchicken/bc_acid1.wav",
            "vj_parr/par1/bullchicken/bc_acid2.wav"
        }
        projectile.SoundTbl_OnCollide = {
            "vj_parr/par1/bullchicken/bc_spithit1.wav",
            "vj_parr/par1/bullchicken/bc_spithit2.wav"
        }
    end
end

local colorRed = VJ.Color2Byte(Color(130, 19, 10))
local cloneList = {["npc_vj_hlrpar1_clone"] = true, ["npc_vj_hlrpar1_clo_v1"] = true, ["npc_vj_hlrpar1_clo_v2"] = true, ["npc_vj_hlrpar1_clo_heavy"] = true, ["npc_vj_hlrpar1_clo_heavy_v1"] = true, ["npc_vj_hlrpar2_clone"] = true, ["npc_vj_hlrpar2_clone_v1"] = true}
local sciList = {["npc_vj_hlrpar1_scientist"] = true, ["npc_vj_hlrpar2_pirogov_v1"] = true}
local hazmatSciList = {["npc_vj_hlrpar1_sci_haz"] = true, ["npc_vj_hlrpar2_pirogov"] = true}
local sciFemaleList = {["npc_vj_hlrpar1_sci_fem"] = true, ["npc_vj_hlrpar1_paulina"] = true, ["npc_vj_hlrpar2_paulina"] = true}
local spetsnazList = {["npc_vj_hlrpar1_rus_alpha"] = true, ["npc_vj_hlrpar1_rus_alpha_savior"] = true, ["npc_vj_hlrpar1_rus_alpha_v1"] = true, ["npc_vj_hlrpar1_rus_alpha_v2"] = true, ["npc_vj_hlrpar1_rus_alpha_offd"] = true, ["npc_vj_hlrpar1_rus_alpha_offd_v1"] = true, ["npc_vj_hlrpar1_rus_alpha_offd_v2"] = true, ["npc_vj_hlrpar2_rus_alpha"] = true, ["npc_vj_hlrpar2_rus_alpha_v1"] = true, ["npc_vj_hlrpar2_rus_alpha_v2"] = true}
--
function ENT:OnKilledEnemy(ent, inflictor, wasLast)
    if GetConVar("VJ_ParR_Zombie_Infection"):GetInt() == 0 then return end
    if ent.LNR_InfectedVictim or ent.GOTDR_InfectedVictim or ent.NMRIHR_InfectedVictim or ent.CNCR_InfectedVictim or ent.ZPS_InfectedVictim or ent.OSZ_InfectedVictim then return end
    if ent.VJ_ID_Undead or ent.IsVJBaseSNPC_Creature or (ent.IsVJBaseSNPC_Human and ent.BloodColor != VJ.BLOOD_COLOR_RED) then return end
    if math_random(1, GetConVar("VJ_ParR_Zombie_InfectionChance"):GetInt()) == 1 and (ent:LookupBone("Bip01 Pelvis") or ent:LookupBone("Bip02 Pelvis") or ent:LookupBone("bip01_pelvis") or ent:LookupBone("unnamed002") or ent:LookupBone("ValveBiped.Bip01_Pelvis")) then
        local findPos = ent:GetPos()
        local findMDL = ent:GetModel()
        timer.Simple(0, function()
            for _, v in pairs(ents.FindInSphere(findPos, 1)) do
                if IsValid(v) and GetConVar("ai_serverragdolls"):GetInt() == 1 and v:GetClass() == "prop_ragdoll" and v:GetModel() == findMDL then
                    v:Remove()
                end
            end
        end)
        if IsValid(ent:GetParent()) then
            ent:SetPos(ent:GetParent():GetAttachment(ent:GetParentAttachment()).Pos)
            ent:SetParent(NULL)
        end
        if ent.IsVJBaseSNPC then
            ent.HasDeathCorpse = false
            ent.DeathAnimationTime = 99
            //ent.DeathDelayTime = 5
            ent.CanGib = false
        end
        if ent.IsDrGNextbot then
            ent.RagdollOnDeath = false
        end
        if ent:IsPlayer() then
            local plyRag = ent:GetRagdollEntity()
            if IsValid(plyRag) then
                plyRag:Remove()
            end
        end
        if ent:IsNPC() or ent:IsNextBot() then
            if ent:IsNPC() and !ent.IsVJBaseSNPC then
                local wep = ent:GetActiveWeapon()
                if IsValid(wep) then
                    wep:Remove()
                end
            end
            ent.HasRagdoll = false
        end
        if ent:GetClass() == "npc_vj_hlrpar1_sci_haz" then ent:SetSkin(4) end
        local entDeath = VJ.PICK(ent.AnimTbl_Death)
        if ent.IsVJBaseSNPC then
            timer.Simple(0, function() if IsValid(ent) then ent:PlayAnim(entDeath, true, false) end end)
        end
        timer.Simple(VJ.AnimDuration(ent, entDeath), function()
            if IsValid(ent) then
                local entClass = ent:GetClass()
                local zomList = VJ.PICK({"npc_vj_hlrpar1_zombie", "npc_vj_hlrpar1_zombie_v1"})
                local zomCloneList = VJ.PICK({"npc_vj_hlrpar1_zclone", "npc_vj_hlrpar1_zclone_v1", "npc_vj_hlrpar1_zclone_armed"})
                local zombie = ents.Create(
                    (cloneList[entClass] and zomCloneList) or (spetsnazList[entClass] and "npc_vj_hlrpar1_zalpha")
                    or (sciList[entClass] and "npc_vj_hlrpar1_zscientist") or (sciFemaleList[entClass] and "npc_vj_hlrpar1_zscientist_fem") or (hazmatSciList[entClass] and "npc_vj_hlrpar1_zhazmat") or zomList
                )
                if ent.VJ_ID_Living then
                    zombie:SetPos(ent:GetPos())
                    zombie:SetAngles(ent:GetAngles())
                    zombie.Zombie_Turned = true
                    zombie.GodMode = true
                    zombie:Spawn()
                    undo.ReplaceEntity(ent, zombie)
                end
                if ent:IsPlayer() then
                    ent:Spectate(OBS_MODE_CHASE)
                    ent:SpectateEntity(zombie)
                end
                zombie:PlaySoundSystem("Gib", "vj_parr/par1/shared/bodysplat.wav")
                if zombie.HasGibOnDeathEffects then
                    local effectData = EffectData()
                    effectData:SetOrigin(zombie:GetPos() + zombie:OBBCenter())
                    effectData:SetColor(colorRed)
                    effectData:SetScale(80)
                    util.Effect("VJ_Blood1", effectData)
                    effectData:SetScale(8)
                    effectData:SetFlags(3)
                    effectData:SetColor(0)
                    util.Effect("bloodspray", effectData)
                    util.Effect("bloodspray", effectData)
                end
                timer.Simple(1, function()
                    if IsValid(zombie) then
                        local zomBleedTmr = "timer_melee_bleed" .. zombie:EntIndex()
                        zombie.GodMode = false
                        if timer.Exists(zomBleedTmr) then timer.Remove(zomBleedTmr) end
                    end
                end)
                local wepEnt = ent.WeaponEntity
                if IsValid(wepEnt) then wepEnt:Remove() end
                ent:Remove()
            end
        end)
    end
end

function ENT:OnDamaged(dmginfo, hitgroup, status)
    if status == "Init" then
        -- Make zombies immune to DMG_NERVEGAS, based on source code
        if dmginfo:IsDamageType(DMG_NERVEGAS) then
            dmginfo:SetDamage(0)
        end
    elseif status == "PreDamage" then
        -- Take 30% of bullet damage, based on source code
        if self.Zombie_Buffed and dmginfo:IsBulletDamage() then
            dmginfo:ScaleDamage(0.3)
        end
        if VJ.AnimExists(self, ACT_BIG_FLINCH) then
            local hvyDmg = dmginfo:GetDamage() > 30
            self.FlinchChance = (hvyDmg and 6) or 14
            self.AnimTbl_Flinch = (hvyDmg and ACT_BIG_FLINCH) or ACT_SMALL_FLINCH
        end
    end
end

function ENT:OnDeath(dmginfo, hitgroup, status)
    if status == "Init" and GetConVar("vj_hlr1_corpse_static"):GetInt() == 1 and VJ_CVAR_AI_ENABLED and self.HasDeathAnimation then
        self.DeathAnimationDecreaseLengthAmount = -1
        self.DeathCorpseEntityClass = "prop_vj_animatable"
        VJ.HLR_StaticCorpseCheck(self)
    end
end

local gibsCollideSd = {"vj_parr/par1/shared/flesh1.wav", "vj_parr/par1/shared/flesh2.wav", "vj_parr/par1/shared/flesh3.wav", "vj_parr/par1/shared/flesh5.wav", "vj_parr/par1/shared/flesh6.wav", "vj_parr/par1/shared/flesh7.wav"}
--
function ENT:HandleGibOnDeath(dmginfo, hitgroup)
    self.HasDeathSounds = false
    if self.HasGibOnDeathEffects then
        local effectData = EffectData()
        effectData:SetOrigin(self:GetPos() + self:OBBCenter())
        effectData:SetColor(colorRed)
        effectData:SetScale(120)
        util.Effect("VJ_Blood1", effectData)
        effectData:SetScale(8)
        effectData:SetFlags(3)
        effectData:SetColor(0)
        util.Effect("bloodspray", effectData)
        util.Effect("bloodspray", effectData)
    end

    self:CreateGibEntity("obj_vj_gib", "models/vj_parr/par1/gibs/zgib1.mdl", {BloodType = "Red", CollisionDecal = "VJ_ParR1_Blood_Red", CollideSound = gibsCollideSd, Pos = self:LocalToWorld(Vector(0, 0, 40))})
    self:CreateGibEntity("obj_vj_gib", "models/vj_parr/par1/gibs/zgib2.mdl", {BloodType = "Red", CollisionDecal = "VJ_ParR1_Blood_Red", CollideSound = gibsCollideSd, Pos = self:LocalToWorld(Vector(0, 0, 20))})
    self:CreateGibEntity("obj_vj_gib", "models/vj_parr/par1/gibs/zgib3.mdl", {BloodType = "Red", CollisionDecal = "VJ_ParR1_Blood_Red", CollideSound = gibsCollideSd, Pos = self:LocalToWorld(Vector(0, 0, 30))})
    self:CreateGibEntity("obj_vj_gib", "models/vj_parr/par1/gibs/zgib4.mdl", {BloodType = "Red", CollisionDecal = "VJ_ParR1_Blood_Red", CollideSound = gibsCollideSd, Pos = self:LocalToWorld(Vector(0, 0, 35))})
    self:CreateGibEntity("obj_vj_gib", "models/vj_parr/par1/gibs/zgib5.mdl", {BloodType = "Red", CollisionDecal = "VJ_ParR1_Blood_Red", CollideSound = gibsCollideSd, Pos = self:LocalToWorld(Vector(0, 0, 50))})
    self:CreateGibEntity("obj_vj_gib", "models/vj_parr/par1/gibs/zgib6.mdl", {BloodType = "Red", CollisionDecal = "VJ_ParR1_Blood_Red", CollideSound = gibsCollideSd, Pos = self:LocalToWorld(Vector(0, 0, 55))})
    self:CreateGibEntity("obj_vj_gib", "models/vj_parr/par1/gibs/zgib1.mdl", {BloodType = "Red", CollisionDecal = "VJ_ParR1_Blood_Red", CollideSound = gibsCollideSd, Pos = self:LocalToWorld(Vector(0, 1, 40))})
    self:CreateGibEntity("obj_vj_gib", "models/vj_parr/par1/gibs/zgib2.mdl", {BloodType = "Red", CollisionDecal = "VJ_ParR1_Blood_Red", CollideSound = gibsCollideSd, Pos = self:LocalToWorld(Vector(0, 0, 45))})
    self:CreateGibEntity("obj_vj_gib", "models/vj_parr/par1/gibs/zgib3.mdl", {BloodType = "Red", CollisionDecal = "VJ_ParR1_Blood_Red", CollideSound = gibsCollideSd, Pos = self:LocalToWorld(Vector(0, 0, 25))})
    self:CreateGibEntity("obj_vj_gib", "models/vj_parr/par1/gibs/zgib4.mdl", {BloodType = "Red", CollisionDecal = "VJ_ParR1_Blood_Red", CollideSound = gibsCollideSd, Pos = self:LocalToWorld(Vector(0, 0, 15))})
    self:PlaySoundSystem("Gib", "vj_parr/par1/shared/bodysplat.wav")
    return true, {AllowSound = false}
end

local gibs = {"models/vj_parr/par1/gibs/zgib1.mdl", "models/vj_parr/par1/gibs/zgib2.mdl", "models/vj_parr/par1/gibs/zgib3.mdl", "models/vj_parr/par1/gibs/zgib4.mdl", "models/vj_parr/par1/gibs/zgib5.mdl", "models/vj_parr/par1/gibs/zgib6.mdl"}
--
function ENT:OnCreateDeathCorpse(dmginfo, hitgroup, corpse)
    VJ.HLR_ApplyCorpseSystem(self, corpse, gibs, {CollisionSound = gibsCollideSd, ExpSound = "vj_parr/par1/shared/bodysplat.wav", SplatDecal = "VJ_ParR1_Blood_Red_Large"})
end

function ENT:OnFootstepSound(moveType, sdFile)
    if !self:OnGround() then return end
    local watLevel = self:WaterLevel()
    if watLevel > 0 and watLevel < 3 then
        VJ.EmitSound(self, "vj_parr/par1/shared/npc_slosh" .. math_random(1, 2) .. ".wav", self.FootstepSoundLevel, self:GetSoundPitch(self.FootstepSoundPitch))
    end
end

function ENT:BreakDoor(door)
    local doorPos = door:GetPos()
    local doorAng = door:GetAngles()
    if IsValid(door) and doorEnts[door:GetClass()] then
        //VJ.EmitSound(door, doorPound, 75, 100)
        VJ.EmitSound(door, doorBreak, 75, 100)
        ParticleEffect("door_pound_core", doorPos, doorAng, nil)
        ParticleEffect("door_explosion_chunks", doorPos, doorAng, nil)
        local doorGib = ents.Create("prop_physics")
        doorGib:SetPos(doorPos)
        doorGib:SetAngles(doorAng)
        doorGib:SetModel(door:GetModel())
        doorGib:SetSkin(door:GetSkin())
        for i = 0, door:GetNumBodyGroups() - 1 do
            doorGib:SetBodygroup(i, door:GetBodygroup(i))
        end
        doorGib:Spawn()
        doorGib:Activate()
        doorGib:SetCollisionGroup(COLLISION_GROUP_DEBRIS)
        local dir = (doorGib:GetPos() - self:GetPos()):GetNormalized()
        local phys = doorGib:GetPhysicsObject()
        if IsValid(phys) then
            phys:ApplyForceCenter(dir * 8000)
        end
        SafeRemoveEntityDelayed(doorGib, 30)
        door:Remove()
    end
end

local vecZ50 = Vector(0, 0, -50)
local validMatTypes = {bloodyflesh = true, flesh = true, player = true}
--
function ENT:OnEat(status, statusData)
    if status == "CheckFood" then
        -- Only look for food with the listed surfaceprop types
        local physObj = statusData.owner:GetPhysicsObject()
        return true and IsValid(physObj) and validMatTypes[physObj:GetMaterial()]
    elseif status == "BeginEating" then
        self.AnimationTranslations[ACT_IDLE] = ACT_EAT -- Eating animation
    elseif status == "Eat" then
        self.HasBreathSound = true
        -- Health changes
        local food = self.EatingData.Target
        local damage = 5 -- How much damage food will receive
        local foodHP = food:Health() -- Food's health
        local myHP = self:Health() -- NPC's current health
        self:SetHealth(math_clamp(myHP + ((damage > foodHP and foodHP) or damage), myHP, self:GetMaxHealth() < myHP and myHP or self:GetMaxHealth())) -- Give health to the NPC
        food:SetHealth(foodHP - damage) -- Decrease corpse health
        -- Blood effects
        local bloodData = food.BloodData
        if bloodData then
            local bloodPos = food:GetPos()
            bloodPos:Add(food:OBBCenter())
            local bloodParticle = VJ.PICK(bloodData.Particle)
            if bloodParticle then
                ParticleEffect(bloodParticle, bloodPos, self:GetAngles())
            end
            local bloodDecal = VJ.PICK(bloodData.Decal)
            if bloodDecal then
                local tr = util.TraceLine({start = bloodPos, endpos = bloodPos + vecZ50, filter = {food, self}})
                util.Decal(bloodDecal, tr.HitPos + tr.HitNormal + Vector(math_random(-45, 45), math_random(-45, 45), 0), tr.HitPos - tr.HitNormal, food)
            end
        end
        return 2 -- Eat every this seconds
    elseif status == "StopEating" then
        self.HasBreathSound = false
        VJ.STOPSOUND(self.CurrentBreathSound)
    end
    return 0
end