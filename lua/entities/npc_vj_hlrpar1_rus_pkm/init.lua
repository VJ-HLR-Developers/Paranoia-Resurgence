AddCSLuaFile("shared.lua")
include("shared.lua")
/*-----------------------------------------------
    *** Copyright (c) 2012-2027 by DrVrej, All rights reserved. ***
    No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
    without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = "models/vj_parr/par1/mgun.mdl"
ENT.StartHealth = 200
ENT.Bleeds = false
ENT.HullType = HULL_HUMAN
ENT.SightDistance = 6000
ENT.SightAngle = 360
ENT.MovementType = VJ_MOVETYPE_STATIONARY
ENT.CanTurnWhileStationary = false
ENT.PoseParameterLooking_TurningSpeed = 5
ENT.ControllerParams = {
    ThirdP_Offset = Vector(),
    FirstP_Bone = "joint3",
    FirstP_Offset = Vector(0, 0, 50),
    FirstP_ShrinkBone = false
}

ENT.VJ_NPC_Class = {"CLASS_PLAYER_ALLY", "CLASS_RUSSIAN_FRIENDLY"}
ENT.AlliedWithPlayerAllies = true
ENT.BecomeEnemyToPlayer = 2

ENT.HasMeleeAttack = false

ENT.HasRangeAttack = true
ENT.AnimTbl_RangeAttack = false
ENT.RangeAttackMaxDistance = 3000
ENT.RangeAttackMinDistance = 50
ENT.TimeUntilRangeAttackProjectileRelease = 0
ENT.NextRangeAttackTime = 0.06

ENT.VJ_ID_Healable = false

ENT.CanFlinch = true
ENT.AnimTbl_Flinch = ACT_RANGE_ATTACK1

ENT.HasDeathAnimation = true
ENT.AnimTbl_Death = ACT_RANGE_ATTACK1

ENT.SoundTbl_Death = {"vj_parr/par1/shared/bustmetal1.wav", "vj_parr/par1/shared/bustmetal2.wav"}

-- Custom
ENT.PKM_HasLOS = false
ENT.PKM_Shooting = false
ENT.PKM_Reload = false
ENT.PKM_LockTime = 0
ENT.PKM_Ammo = 100

local gunnerRus = {
    "npc_vj_hlrpar1_rus_gru",
    "npc_vj_hlrpar1_rus_ng",
    "npc_vj_hlrpar1_rus_soldier",
    "npc_vj_hlrpar1_rus_soldier_v1",
    "npc_vj_hlrpar1_rus_soldier_v2",
    "npc_vj_hlrpar1_rus_alpha",
    "npc_vj_hlrpar1_rus_alpha_savior",
    "npc_vj_hlrpar1_rus_alpha_v1",
    "npc_vj_hlrpar1_rus_alpha_v2"
}
local gunnerTer = {
    "npc_vj_hlrpar1_terrorist",
    "npc_vj_hlrpar1_ter_shahid",
    "npc_vj_hlrpar1_ter_v1"
}
local gunnerClo = {
    "npc_vj_hlrpar1_clo_heavy",
    "npc_vj_hlrpar1_clo_heavy_v1",
    "npc_vj_hlrpar1_clone",
    "npc_vj_hlrpar1_clo_v1",
    "npc_vj_hlrpar1_clo_v2"
}
local gunnerSab = {
    "npc_vj_hlrpar1_saboteur",
    "npc_vj_hlrpar1_sab_blackops"
}
local gunnerRus2 = {
    "npc_vj_hlrpar2_rus_soldier",
    "npc_vj_hlrpar2_rus_soldier_v1",
    "npc_vj_hlrpar2_rus_alpha",
    "npc_vj_hlrpar2_rus_alpha_v1",
    "npc_vj_hlrpar2_rus_alpha_v2"
}
local gunnerClo2 = {
    "npc_vj_hlrpar2_clone",
    "npc_vj_hlrpar2_clone_v1"
}
local CurTime = CurTime
//local bit_bor = bit.bor
local math_abs = math.abs
local math_approachangle = math.ApproachAngle
local math_angledifference = math.AngleDifference
local math_random = math.random
local math_rand = math.Rand

function ENT:Init()
    self.PKM_Gunners = {}

    -- Spawn the gunner
    local myClass = self:GetClass()
    local gunner = ents.Create((myClass == "npc_vj_hlrpar1_clo_pkm" and VJ.PICK(gunnerClo)) or (myClass == "npc_vj_hlrpar1_sab_pkm" and VJ.PICK(gunnerSab)) or (myClass == "npc_vj_hlrpar1_ter_pkm" and VJ.PICK(gunnerTer)) or (myClass == "npc_vj_hlrpar2_clo_pkm" and VJ.PICK(gunnerClo2)) or (myClass == "npc_vj_hlrpar2_rus_pkm" and VJ.PICK(gunnerRus2)) or VJ.PICK(gunnerRus))
    local gunnerClass = gunner:GetClass()
    local att = ((gunnerClass == "npc_vj_hlrpar2_rus_soldier_v1" or gunnerClass == "npc_vj_hlrpar2_rus_alpha_v1") and self:GetAttachment(self:LookupAttachment("gunner_alt"))) or self:GetAttachment(self:LookupAttachment("gunner"))
    gunner:SetPos(att.Pos)
    gunner:SetAngles(att.Ang)
    gunner:SetOwner(self)
    gunner:SetParent(self)
    gunner.MovementType = VJ_MOVETYPE_STATIONARY
    gunner.PoseParameterLooking_TurningSpeed = 5
    gunner.PKM_Gunner = true
    gunner.HasMeleeAttack = false
    gunner.Weapon_Disabled = true
    gunner.HasGrenadeAttack = false
    gunner.AnimTbl_DamageAllyResponse = false
    gunner.AnimTbl_CallForHelp = false
    gunner.AnimTbl_TakingCover = false
    gunner.CanTurnWhileStationary = false
    gunner.Weapon_UnarmedBehavior = false
    gunner.PhysgunDisabled = true
    gunner.VJ_NPC_Class = self.VJ_NPC_Class
    gunner.DoNotDuplicate = true -- Otherwise you will have double gunners
    gunner:Spawn()
    gunner:SetBodygroup(gunner.Soldier_WepBG, gunner.Soldier_WepBGRemove) -- Remove weapon bodygroups
    self:SetRelationshipMemory(gunner, VJ.MEM_OVERRIDE_DISPOSITION, D_LI) -- In case relation class is changed dynamically!
    gunner:SetRelationshipMemory(self, VJ.MEM_OVERRIDE_DISPOSITION, D_LI) -- In case relation class is changed dynamically!
    self.PKM_Gunners = gunner

    VJ.HLR_ApplyFactionOptions(self)

    local curTime = CurTime()
    self.PKM_LockTime = curTime + 0.3 -- Prevent spawn-killing
    self:SetSolid(SOLID_VPHYSICS) -- Fixes issue where impact VFX would display on non-metal MATs due to surround bounds
    self:SetPhysicsDamageScale(0.001) -- Take minimum physics damage
    self:SetCollisionBounds(Vector(13, 13, 35), Vector(-13, -13, 0))
    self:SetSurroundingBounds(Vector(60, 60, 50), Vector(-60, -60, 0))
end

local threshold = 3
--
function ENT:OnUpdatePoseParamTracking(pitch, yaw, roll)
    -- Compare the difference between the current position of the pose parameter and the position it's suppose to go to
    local poseYaw = self:GetPoseParameter("aim_yaw")
    local posePitch = self:GetPoseParameter("aim_pitch")
    local gunner = self.PKM_Gunners
    if (math_abs(math_angledifference(poseYaw, math_approachangle(poseYaw, yaw, self.PoseParameterLooking_TurningSpeed))) >= threshold) or (math_abs(math_angledifference(posePitch, math_approachangle(posePitch, pitch, self.PoseParameterLooking_TurningSpeed))) >= threshold) then
        self.PKM_HasLOS = false
        gunner.WeaponAttackState = VJ.WEP_ATTACK_STATE_AIM
    else
        self.PKM_HasLOS = true
        gunner.WeaponAttackState = VJ.WEP_ATTACK_STATE_FIRE
    end
end

function ENT:OnRangeAttack(status, enemy)
    if status == "PreInit" then
        local curTime = CurTime()
        return !(self.PKM_HasLOS and curTime > self.PKM_LockTime) or self.PKM_Ammo <= 0 or self.Flinching or !IsValid(self.PKM_Gunners)
    elseif status == "PostInit" then
        self:PlayAnim(ACT_RANGE_ATTACK1, false, false, false, 0, {AlwaysUseGesture = true})
    end
end

function ENT:OnRangeAttackExecute(status, enemy, projectile)
    if status == "Init" then
        local attPos = self:GetAttachment(self:LookupAttachment("muzzle")).Pos
        local aimPos = (self:GetAimPosition(enemy, attPos, 0) - attPos):Angle():Forward()
        local spread = self.GetAimSpread(self, enemy, aimPos, 1)
        self.PKM_Ammo = self.PKM_Ammo - 1
        if self.PKM_Ammo <= 0 then self:Reload() end
        VJ.EmitSound(self, (self.VJ_ParR2_NPC and "VJ.ParR2_PKM.Single") or "VJ.ParR1_PKM.Single")
        self:FireBullets({
            Attacker = self.PKM_Gunners,
            Src = attPos,
            Dir = aimPos,
            Spread = Vector(spread, spread, 0),
            TracerName = "VJ_ParR_Tracer",
            Damage = self:ScaleByDifficulty(12),
            Force = 5,
            AmmoType = "SMG",
            /*Callback = function(attack, tr, dmginfo)
                dmginfo:SetDamageType(bit_bor(DMG_BULLET, DMG_AIRBOAT))
            end*/
        })
        self:FireFX()
        return true
    end
end

function ENT:FireFX()
    local attShell = self:GetAttachment(self:LookupAttachment("shell"))

    local effectData = EffectData()
    effectData:SetEntity(self)
    effectData:SetOrigin(attShell.Pos)
    effectData:SetAngles(attShell.Ang)
    util.Effect("RifleShellEject", effectData, true, true)

    local muz = ents.Create("env_sprite")
    muz:SetKeyValue("model", (self.VJ_ParR2_NPC and "vj_parr/sprites/muzzleflash2.vmt") or "vj_parr/sprites/muzzleflash1.vmt")
    muz:SetKeyValue("scale", "" .. math_rand(0.3, 0.5))
    muz:SetKeyValue("GlowProxySize", "2.0") -- Size of the glow to be rendered for visibility testing.
    muz:SetKeyValue("HDRColorScale", "1.0")
    muz:SetKeyValue("renderfx", "14")
    muz:SetKeyValue("rendermode", "3") -- Set the render mode to "3" (Glow)
    muz:SetKeyValue("renderamt", "255") -- Transparency
    muz:SetKeyValue("disablereceiveshadows", "0") -- Disable receiving shadows
    muz:SetKeyValue("framerate", "10.0") -- Rate at which the sprite should animate, if at all.
    muz:SetKeyValue("spawnflags", "0")
    muz:SetParent(self)
    muz:Fire("SetParentAttachment", "muzzle")
    muz:SetAngles(Angle(math_random(-100, 100), math_random(-100, 100), math_random(-100, 100)))
    muz:Spawn()
    muz:Activate()
    muz:Fire("Kill", nil, 0.08)

    local muzLight = ents.Create("light_dynamic")
    muzLight:SetKeyValue("brightness", "4")
    muzLight:SetKeyValue("distance", "120")
    muzLight:Fire("Color", "255 150 60")
    muzLight:SetParent(self)
    muzLight:Fire("SetParentAttachment", "muzzle")
    muzLight:Spawn()
    muzLight:Activate()
    muzLight:Fire("TurnOn")
    muzLight:Fire("Kill", nil, 0.07)
    self:DeleteOnRemove(muzLight)
end

function ENT:Reload()
    if !self.PKM_Reload then
        self.PKM_Reload = true
        self:PlayAnim(ACT_RANGE_ATTACK1, true, false)
        self:RemoveAllGestures()
        VJ.EmitSound(self, (self.VJ_ParR2_NPC and "vj_parr/par2/weapons/pkm/pkm_boxout.wav") or "vj_parr/par1/weapons/pkm/pkm_boxout.wav", 60, 100)
    end
    timer.Simple(1.5, function() if IsValid(self) then VJ.EmitSound(self, (self.VJ_ParR2_NPC and "vj_parr/par2/weapons/pkm/pkm_boxin.wav") or "vj_parr/par1/weapons/pkm/pkm_boxin.wav", 60, 100) end end)
    timer.Simple(2.5, function() if IsValid(self) then VJ.EmitSound(self, (self.VJ_ParR2_NPC and "vj_parr/par2/weapons/pkm/pkm_slideback1.wav") or "vj_parr/par1/weapons/pkm/pkm_slideback1.wav", 60, 100) end end)
    timer.Simple(VJ.AnimDuration(self, ACT_RANGE_ATTACK1) + 3, function()
        if IsValid(self) and self.PKM_Reload and !self.Dead then
            self.PKM_Reload = false
            self.PKM_Ammo = self.PKM_Ammo + 100
        end
    end)
end

function ENT:DoImpactEffect(tr, damageType)
    return (self.VJ_ParR2_NPC and VJ.ParR2_Effect_Impact(tr)) or VJ.ParR1_Effect_Impact(tr)
end

local vec = Vector()
--
function ENT:OnDamaged(dmginfo, hitgroup, status)
    if status == "Init" and dmginfo:GetDamagePosition() != vec then
        local rico = EffectData()
        rico:SetOrigin(dmginfo:GetDamagePosition())
        rico:SetScale(4) -- Size
        rico:SetMagnitude(2) -- Effect type | 1 = Animated | 2 = Basic
        util.Effect("VJ_ParR_Rico", rico)
    end
end

function ENT:OnDeath(dmginfo, hitgroup, status)
    if status == "Init" then
        if self:IsGibDamage(dmginfo:GetDamageType()) then self.HasDeathAnimation = false end
        -- Unmount the gunner if the PKM Emplacement is killed.
        local gunner = self.PKM_Gunners
        if IsValid(gunner) then
            undo.ReplaceEntity(self, gunner)
            gunner:Unmount()
            /*gunner:SetParent(NULL)
            gunner:SetPos(self:GetAttachment(self:LookupAttachment("gunner")).Pos)
            local doDmg = DamageInfo()
            doDmg:SetDamage(gunner:Health())
            doDmg:SetDamageType(dmginfo:GetDamageType())
            gunner:TakeDamageInfo(doDmg)*/
        end
    /*elseif status == "DeathAnim" then
        gunner = self.PKM_Gunners
        if IsValid(gunner) then
            self.DeathAnimationTime = VJ.AnimDuration(gunner, gunner:GetSequenceName(gunner:GetSequence()))
        end*/
    end
end

local gibCollideSd = {"vj_parr/par1/shared/metal1.wav", "vj_parr/par1/shared/metal2.wav", "vj_parr/par1/shared/metal3.wav", "vj_parr/par1/shared/metal4.wav"}
--
function ENT:HandleGibOnDeath(dmginfo, hitgroup)
    self:CreateGibEntity("obj_vj_gib", "models/vj_parr/par1/gibs/metalplategibs_green.mdl", {CollisionDecal = false, Pos = self:LocalToWorld(Vector(1, 0, 20)), CollisionSound = gibCollideSd})
    self:CreateGibEntity("obj_vj_gib", "models/vj_parr/par1/gibs/metalplategibs_green2.mdl", {CollisionDecal = false, Pos = self:LocalToWorld(Vector(0, 1, 20)), CollisionSound = gibCollideSd})
    self:CreateGibEntity("obj_vj_gib", "models/vj_parr/par1/gibs/metalplategibs_green3.mdl", {CollisionDecal = false, Pos = self:LocalToWorld(Vector(2, 0, 20)), CollisionSound = gibCollideSd})
    self:CreateGibEntity("obj_vj_gib", "models/vj_parr/par1/gibs/metalplategibs_green4.mdl", {CollisionDecal = false, Pos = self:LocalToWorld(Vector(0, 2, 20)), CollisionSound = gibCollideSd})
    self:CreateGibEntity("obj_vj_gib", "models/vj_parr/par1/gibs/metalplategibs_green5.mdl", {CollisionDecal = false, Pos = self:LocalToWorld(Vector(3, 0, 20)), CollisionSound = gibCollideSd})
    self:CreateGibEntity("obj_vj_gib", "models/vj_parr/par1/gibs/metalplategibs_green6.mdl", {CollisionDecal = false, Pos = self:LocalToWorld(Vector(0, 3, 20)), CollisionSound = gibCollideSd})
    self:CreateGibEntity("obj_vj_gib", "models/vj_parr/par1/gibs/metalplategibs_green7.mdl", {CollisionDecal = false, Pos = self:LocalToWorld(Vector(4, 0, 20)), CollisionSound = gibCollideSd})
    self:CreateGibEntity("obj_vj_gib", "models/vj_parr/par1/gibs/metalplategibs_green3.mdl", {CollisionDecal = false, Pos = self:LocalToWorld(Vector(0, 4, 20)), CollisionSound = gibCollideSd})
    self:CreateGibEntity("obj_vj_gib", "models/vj_parr/par1/gibs/metalplategibs_green4.mdl", {CollisionDecal = false, Pos = self:LocalToWorld(Vector(5, 0, 20)), CollisionSound = gibCollideSd})
    self:CreateGibEntity("obj_vj_gib", "models/vj_parr/par1/gibs/metalplategibs_green5.mdl", {CollisionDecal = false, Pos = self:LocalToWorld(Vector(0, 5, 20)), CollisionSound = gibCollideSd})
    return true, {AllowCorpse = false, AllowSound = false}
end

function ENT:CustomOnRemove()
    -- Remove the gunner but NOT when the PKM Emplacement is killed
    if !self.Dead then
        local gunner = self.PKM_Gunners
        if IsValid(gunner) then
            gunner:Remove()
        end
    end
end