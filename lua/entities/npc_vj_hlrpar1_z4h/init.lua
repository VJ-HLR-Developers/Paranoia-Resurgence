include("entities/npc_vj_hlrpar1_zombie/init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")
/*-----------------------------------------------
    *** Copyright (c) 2012-2026 by DrVrej, All rights reserved. ***
    No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
    without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = "models/vj_parr/par1/zombie.mdl"
ENT.AnimTbl_LeapAttack = false
ENT.LeapAttackMaxDistance = 400
ENT.LeapAttackMinDistance = 150
ENT.TimeUntilLeapAttackDamage = 0.2
ENT.NextLeapAttackTime = 3
ENT.NextAnyAttackTime_Leap = 1
ENT.LeapAttackExtraTimers = {0.4, 0.6, 0.8, 1}
ENT.TimeUntilLeapAttackVelocity = 0.2
ENT.LeapAttackDamage = 40
ENT.LeapAttackDamageDistance = 100
ENT.ControllerParams.FirstP_Bone = "Bip01_Head2"
ENT.FlinchHitGroupMap = {{HitGroup = HITGROUP_LEFTARM, Animation = ACT_FLINCH_LEFTARM}, {HitGroup = HITGROUP_RIGHTARM, Animation = ACT_FLINCH_RIGHTARM}}
ENT.AnimTbl_Death = {ACT_DIEBACKWARD, ACT_DIEFORWARD, ACT_DIESIMPLE}

local math_normalizeangle = math.NormalizeAngle
local math_random = math.random

function ENT:Zombie_Init()
    -- Spawn animation
    local myMDL = self:GetModel()
    if VJ_CVAR_AI_ENABLED and (math_random(1, 3) == 1 or self.Zombie_Turned) and myMDL != "models/vj_parr/par1/early/v1/zombie.mdl" then
        timer.Simple(0, function()
            if IsValid(self) then
                self:PlayAnim("scr", true, false)
                self:SetState(VJ_STATE_ONLY_ANIMATION_NOATTACK)
            end
        end)
        timer.Simple(VJ.AnimDuration(self, "scr"), function()
            if IsValid(self) then
                self:SetState()
            end
        end)
    end
    if myMDL == "models/vj_parr/par1/early/v1/zombie.mdl" then
        self.AnimTbl_Death = {ACT_DIEBACKWARD, ACT_DIEFORWARD}
    end
    self:SetBodygroup(1, math_random(0, 2))
    self:SetCollisionBounds(Vector(13, 13, 60), Vector(-13, -13, 0))
end

function ENT:OnLeapAttack(status, enemy)
    if status == "PreInit" then
        self:PlayAnim("leap", true, false, true, 0, {OnFinish = function(interrupted, anim)
            if interrupted then return end
            local animPick, animDur = self:PlayAnim("leapstrike", false, 0, false)
            if animPick != ACT_INVALID then
                local curTime = CurTime()
                self.AttackAnim = animPick
                self.AttackAnimDuration = animDur + 0.25
                self.AttackAnimTime = curTime + self.AttackAnimDuration
            end
        end})
    elseif status == "Jump" then
        return VJ.CalculateTrajectory(self, enemy, "Curve", self:GetPos() + self:OBBCenter(), enemy:GetPos() + enemy:OBBCenter(), 25) + self:GetForward() * 150
    end
end

function ENT:OnLeapAttackExecute(status, ent)
    /*if status == "PreDamage" then
        self:StopAttacks()*/
    if status == "Miss" then
        local ene = self.EnemyData.Target
        if IsValid(ene) and !self:IsInViewCone(ene) and self:OnGround() then
            local targYaw = (ene:GetPos() - self:GetPos()):Angle().y
            local curYaw = self:GetAngles().y
            local yawDiff = math_normalizeangle(targYaw - curYaw)
            if yawDiff < 0 then
                self:PlayAnim("landright", true, false, true)
            else
                self:PlayAnim("landleft", true, false, true)
            end
        end
    end
end