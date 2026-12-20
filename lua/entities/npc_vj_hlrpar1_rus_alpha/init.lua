AddCSLuaFile("shared.lua")
include("shared.lua")
/*-----------------------------------------------
    *** Copyright (c) 2012-2026 by DrVrej, All rights reserved. ***
    No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
    without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/vj_parr/par1/soldier_alpha.mdl", "models/vj_parr/par1/soldier_alpha_pistol.mdl"}
ENT.StartHealth = 200
ENT.HullType = HULL_HUMAN
ENT.ControllerParams = {
    ThirdP_Offset = Vector(30, 25, -50),
    FirstP_Bone = "Bip01 Head",
    FirstP_Offset = Vector(3, 0, 5)
}

ENT.BloodColor = VJ.BLOOD_COLOR_RED
ENT.BloodParticle = "vj_parr1_blood_red"
ENT.BloodDecal = "VJ_PARR1_Blood_Red"
ENT.HasBloodPool = false
ENT.VJ_NPC_Class = {"CLASS_PLAYER_ALLY", "CLASS_RUSSIAN_FRIENDLY"}
ENT.AlliedWithPlayerAllies = true
ENT.BecomeEnemyToPlayer = 2
ENT.HasOnPlayerSight = true

-- Melee Attack
ENT.HasMeleeAttack = true
ENT.AnimTbl_MeleeAttack = ACT_MELEE_ATTACK1
ENT.MeleeAttackDamage = 15
ENT.TimeUntilMeleeAttackDamage = false

-- Grenade Attack
ENT.HasGrenadeAttack = true
ENT.GrenadeAttackEntity = "obj_vj_hlrpar1_grenade"
ENT.AnimTbl_GrenadeAttack = ACT_SPECIAL_ATTACK1
ENT.GrenadeAttackAttachment = "rhand"
ENT.GrenadeAttackThrowTime = false
ENT.NextGrenadeAttackTime = VJ.SET(10, 12)
ENT.GrenadeAttackChance = 3

-- Weapon Attack
ENT.Weapon_IgnoreSpawnMenu = true
ENT.Weapon_Strafe = false
ENT.AnimTbl_WeaponAttackGesture = false
ENT.AnimTbl_WeaponAttackSecondary = ACT_RANGE_ATTACK2
ENT.Weapon_SecondaryFireTime = 0.7

ENT.CanTurnWhileMoving = false
ENT.AnimTbl_DamageAllyResponse = ACT_SIGNAL3
ENT.AnimTbl_CallForHelp = ACT_SIGNAL1
ENT.AnimTbl_TakingCover = {ACT_CROUCHIDLE, ACT_TWITCH}
ENT.CanFlinch = true
ENT.AnimTbl_Flinch = ACT_SMALL_FLINCH
ENT.FlinchHitGroupMap = {{HitGroup = HITGROUP_LEFTARM, Animation = ACT_FLINCH_LEFTARM}, {HitGroup = HITGROUP_RIGHTARM, Animation = ACT_FLINCH_RIGHTARM}, {HitGroup = HITGROUP_LEFTLEG, Animation = ACT_FLINCH_LEFTLEG}, {HitGroup = HITGROUP_RIGHTLEG, Animation = ACT_FLINCH_RIGHTLEG}}

ENT.DropDeathLoot = false
ENT.HasDeathAnimation = true
ENT.AnimTbl_Death = {ACT_DIEBACKWARD, ACT_DIEFORWARD, ACT_DIESIMPLE}

-- Sounds
ENT.DisableFootStepSoundTimer = true

ENT.SoundTbl_FootStep = {"vj_parr/par1/shared/npc_step1.wav", "vj_parr/par1/shared/npc_step2.wav", "vj_parr/par1/shared/npc_step3.wav", "vj_parr/par1/shared/npc_step4.wav"}
ENT.SoundTbl_MeleeAttackExtra = {"vj_parr/par1/shared/cbar_hitbod1.wav", "vj_parr/par1/shared/cbar_hitbod2.wav", "vj_parr/par1/shared/cbar_hitbod3.wav"}
ENT.SoundTbl_MeleeAttackMiss = {"vj_parr/par1/weapons/melee_whoosh1.wav", "vj_parr/par1/weapons/melee_whoosh2.wav"}
ENT.SoundTbl_Impact = {"vj_parr/par1/shared/bullet_hit1.wav", "vj_parr/par1/shared/bullet_hit2.wav"}

ENT.MainSoundPitch = VJ.SET(95, 105)

-- Custom
ENT.Soldier_Type = 0 -- 0 = Spetsnaz & General, 1 = Soldier, 2 = Terrorist, 3 = Clone, 4 = Saboteur
ENT.Soldier_WepBG = 0
ENT.Soldier_WepBGRemove = 0
//ENT.Soldier_AmmoType = NULL
ENT.Soldier_PistolAnims = false
ENT.Soldier_CanHurtWalk = true
//ENT.Soldier_OpeningDoor = false
ENT.PKM_Gunner = false
ENT.Clone_Controlled = false
ENT.Soldier_NextMouthMove = 0
ENT.Soldier_NextMouthDistance = 0
ENT.Soldier_NextStrafeT = 0
ENT.Soldier_NextRunT = 0
ENT.Soldier_NextBlockedT = 0

local ACT_TWITCH;
local ACT_STUNNED;

local CurTime = CurTime
local math_approachangle = math.ApproachAngle
local math_random = math.random
local math_rand = math.Rand

function ENT:OnInput(key, activator, caller, data)
    //print(key)
    if key == "step" then
        self:PlayFootstepSound()
    elseif key == "melee" then
        self:ExecuteMeleeAttack()
    elseif key == "grenade" then
        timer.Adjust("attack_grenade_start" .. self:EntIndex(), 0)
    elseif key == "shoot" then
        local wep = self:GetActiveWeapon()
        if IsValid(wep) then
            wep:NPCShoot_Primary()
        end
    /*elseif key == "shoot_grenade" then -- Event-based secondary attack
        local wep = self:GetActiveWeapon()
        if IsValid(wep) then
            wep:NPC_SecondaryFire()
        end*/
    elseif key == "body_knee" then
        VJ.EmitSound(self, "vj_parr/par1/shared/body_knee.wav", 75, 100)
    elseif key == "body" then
        VJ.EmitSound(self, "vj_parr/par1/shared/bodydrop" .. math_random(1, 4) .. ".wav", 75, 100)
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
    if IsValid(self:GetActiveWeapon()) then
        local wep = self.WeaponEntity
        if key == "reload_start" then
            VJ.EmitSound(wep, wep.Reload_Start, 60)
        elseif key == "reload_middle" then
            VJ.EmitSound(wep, wep.Reload_Middle, 60)
        elseif key == "reload_finish" then
            VJ.EmitSound(wep, wep.Reload_Finish, 60)
        end
    end
    if key == "Use" and IsValid(activator) and self:Disposition(activator) == D_LI and (self.IsGuard or self.PKM_Gunner or !self.FollowPlayer) /*and self:GetNPCState() == NPC_STATE_IDLE*/ then
        if self.CanChatMessage and !self.PKM_Gunner then
            activator:PrintMessage(HUD_PRINTTALK, VJ.GetName(self) .. " is busy and won't follow you.")
        end
        if self.SoundTbl_Busy then
            self:PlaySoundSystem("Speech", self.SoundTbl_Busy)
        end
    end
end

function ENT:PreInit()
    if GetConVar("VJ_PARR_Hostile_Russians"):GetInt() == 1 and self.VJ_NPC_Class[1] == "CLASS_PLAYER_ALLY" and self.VJ_NPC_Class[2] == "CLASS_RUSSIAN_FRIENDLY" then
        self.VJ_NPC_Class = {"CLASS_RUSSIAN"}
        self.AlliedWithPlayerAllies = false
    end
end

function ENT:Soldier_Voice()
    local pickVoice = math_random(1, 2)
    if pickVoice == 1 then
        self.SoundTbl_Idle = {
            "vj_parr/par1/alpha/alpha_clear0.wav",
            "vj_parr/par1/alpha/alpha_clear1.wav",
            "vj_parr/par1/alpha/alpha_clear2.wav",
            "vj_parr/par1/alpha/alpha_clear3.wav",
            "vj_parr/par1/alpha/alpha_clear4.wav",
            "vj_parr/par1/npc/bunk/kulak_introlab2.wav",
            "vj_parr/par1/npc/indust/7shluz_vent1.wav",
            "vj_parr/par1/npc/indust/kamaz4.wav"
        }
        self.SoundTbl_IdleDialogue = {
            "vj_parr/par1/alpha/alpha_idle0.wav",
            "vj_parr/par1/alpha/alpha_idle1.wav",
            "vj_parr/par1/alpha/alpha_idle2.wav",
            "vj_parr/par1/alpha/alpha_idle3.wav",
            "vj_parr/par1/alpha/alpha_idle4.wav",
            "vj_parr/par1/alpha/alpha_idle5.wav",
            "vj_parr/par1/alpha/alpha_idle6.wav",
            "vj_parr/par1/alpha/alpha_idle7.wav",
            "vj_parr/par1/alpha/alpha_idle8.wav",
            "vj_parr/par1/alpha/alpha_idle9.wav",
            "vj_parr/par1/npc/indust/7shluz_info1.wav",
            "vj_parr/par1/npc/indust/kamaz2.wav"
        }
        self.SoundTbl_IdleDialogueAnswer = {
            "vj_parr/par1/alpha/alpha_ok0.wav",
            "vj_parr/par1/alpha/alpha_ok1.wav",
            "vj_parr/par1/alpha/alpha_ok3.wav",
            "vj_parr/par1/alpha/alpha_ok4.wav",
            "vj_parr/par1/alpha/alpha_ok5.wav",
            "vj_parr/par1/alpha/alpha_ok6.wav",
            "vj_parr/par1/alpha/alpha_yes0.wav",
            "vj_parr/par1/alpha/alpha_yes1.wav",
            "vj_parr/par1/alpha/alpha_yes2.wav",
            "vj_parr/par1/alpha/alpha_yes3.wav"
        }
        self.SoundTbl_Busy = {
            "vj_parr/par1/alpha/alpha_idle0.wav",
            "vj_parr/par1/alpha/alpha_idle1.wav",
            "vj_parr/par1/alpha/alpha_idle2.wav",
            "vj_parr/par1/alpha/alpha_idle3.wav",
            "vj_parr/par1/alpha/alpha_idle4.wav",
            "vj_parr/par1/alpha/alpha_idle5.wav",
            "vj_parr/par1/alpha/alpha_idle6.wav",
            "vj_parr/par1/alpha/alpha_idle7.wav",
            "vj_parr/par1/alpha/alpha_idle8.wav",
            "vj_parr/par1/alpha/alpha_idle9.wav"
        }
        self.SoundTbl_CombatIdle = {
            "vj_parr/par1/npc/bunk/kulak_atakuem.wav",
            "vj_parr/par1/npc/bunk/kulak_cover.wav",
            "vj_parr/par1/npc/bunk/kulak_gogogo.wav",
            "vj_parr/par1/npc/bunk/kulak_wtf1.wav",
            "vj_parr/par1/npc/indust/7shluz_cover_me.wav",
            "vj_parr/par1/npc/indust/7shluz_go.wav",
            "vj_parr/par1/npc/indust/7shluz_vent5.wav"
        }
        self.SoundTbl_ReceiveOrder = {
            "vj_parr/par1/alpha/alpha_ok0.wav",
            "vj_parr/par1/alpha/alpha_ok1.wav",
            "vj_parr/par1/alpha/alpha_ok3.wav",
            "vj_parr/par1/alpha/alpha_ok4.wav",
            "vj_parr/par1/alpha/alpha_ok5.wav",
            "vj_parr/par1/alpha/alpha_ok6.wav",
            "vj_parr/par1/alpha/alpha_yes0.wav",
            "vj_parr/par1/alpha/alpha_yes1.wav",
            "vj_parr/par1/alpha/alpha_yes2.wav",
            "vj_parr/par1/alpha/alpha_yes3.wav",
            "vj_parr/par1/npc/bunk/kulak_za_mnoy.wav",
            "vj_parr/par1/npc/indust/7shluz_meet4.wav"
        }
        self.SoundTbl_Investigate = {
            "vj_parr/par1/alpha/alpha_wait0.wav",
            "vj_parr/par1/npc/indust/7shluz_get_ready.wav",
            "vj_parr/par1/npc/bunk/kulak_mozg3.wav"
        }
        self.SoundTbl_Alert = {
            "vj_parr/par1/alpha/alpha_enemy1.wav",
            "vj_parr/par1/alpha/alpha_enemy2.wav",
            "vj_parr/par1/alpha/alpha_enemy3.wav",
            "vj_parr/par1/npc/indust/7shluz_info2.wav"
        }
        self.SoundTbl_AlertMonster = {
            "vj_parr/par1/npc/bunk/kulak_ih_mnogo.wav",
            "vj_parr/par1/npc/bunk/kulak_boss2.wav",
            "vj_parr/par1/npc/bunk/kulak_wtf2.wav"
        }
        self.SoundTbl_OnPlayerSight = {
            "vj_parr/par1/npc/bunk/kulak_introlab1.wav",
            "vj_parr/par1/npc/bunk/kulak_mayor!.wav",
            "vj_parr/par1/npc/indust/mayor!.wav"
        }
        self.SoundTbl_YieldToPlayer = {
            "vj_parr/par1/alpha/alpha_blocked0.wav",
            "vj_parr/par1/alpha/alpha_blocked1.wav",
            "vj_parr/par1/alpha/alpha_blocked2.wav",
            "vj_parr/par1/alpha/alpha_blocked3.wav",
            "vj_parr/par1/alpha/alpha_blocked4.wav"
        }
        self.SoundTbl_KilledEnemy = {
            "vj_parr/par1/alpha/alpha_enemydown0.wav",
            "vj_parr/par1/alpha/alpha_enemydown1.wav",
            "vj_parr/par1/alpha/alpha_enemydown2.wav",
            "vj_parr/par1/alpha/alpha_enemydown3.wav",
            "vj_parr/par1/alpha/alpha_enemydown4.wav"
        }
        self.SoundTbl_GrenadeAttack = {
            "vj_parr/par1/alpha/alpha_grenade0.wav",
            "vj_parr/par1/alpha/alpha_grenade1.wav",
            "vj_parr/par1/alpha/alpha_grenade2.wav",
            "vj_parr/par1/alpha/alpha_grenade3.wav",
            "vj_parr/par1/alpha/alpha_grenade4.wav",
            "vj_parr/par1/npc/indust/7shluz_underfire.wav"
        }
        self.SoundTbl_GrenadeSight = {
            "vj_parr/par1/alpha/alpha_grenade0.wav",
            "vj_parr/par1/alpha/alpha_grenade1.wav",
            "vj_parr/par1/alpha/alpha_grenade2.wav",
            "vj_parr/par1/alpha/alpha_grenade3.wav",
            "vj_parr/par1/alpha/alpha_grenade4.wav"
        }
        self.SoundTbl_AllyDeath = {
            "vj_parr/par1/alpha/alpha_teammatedown1.wav",
            "vj_parr/par1/alpha/alpha_teammatedown2.wav",
            "vj_parr/par1/alpha/alpha_teammatedown3.wav"
        }
        self.SoundTbl_Death = {
            "vj_parr/par1/alpha/alpha_die1.wav",
            "vj_parr/par1/alpha/alpha_die2.wav",
            "vj_parr/par1/alpha/alpha_die3.wav",
            "vj_parr/par1/alpha/alpha_die4.wav",
            "vj_parr/par1/alpha/alpha_die5.wav"
        }
        self.SoundTbl_Pain = {
            "vj_parr/par1/alpha/alpha_pain1.wav",
            "vj_parr/par1/alpha/alpha_pain2.wav",
            "vj_parr/par1/alpha/alpha_pain3.wav",
            "vj_parr/par1/alpha/alpha_pain4.wav",
            "vj_parr/par1/alpha/alpha_pain5.wav",
            "vj_parr/par1/alpha/alpha_pain6.wav",
            "vj_parr/par1/alpha/alpha_wounded1.wav",
            "vj_parr/par1/alpha/alpha_wounded2.wav",
            "vj_parr/par1/alpha/alpha_wounded3.wav"
        }
    elseif pickVoice == 2 then
        self.SoundTbl_Idle = {
            "vj_parr/par1/npc/army/afgan.wav",
            "vj_parr/par1/npc/army/camesklad2.wav",
            "vj_parr/par1/npc/army/camesklad3.wav",
            "vj_parr/par1/npc/army/fix.wav",
            "vj_parr/par1/npc/army/pentagon_hack.wav",
            "vj_parr/par1/npc/army/zaslon.wav",
            "vj_parr/par1/alpha/monologue7.wav"
        }
        self.SoundTbl_IdleDialogue = {
            "vj_parr/par1/alpha/monologue1.wav",
            "vj_parr/par1/alpha/monologue2.wav",
            "vj_parr/par1/alpha/monologue3.wav",
            "vj_parr/par1/alpha/monologue4.wav",
            "vj_parr/par1/alpha/monologue5.wav",
            "vj_parr/par1/alpha/monologue6.wav",
            "vj_parr/par1/alpha/monologue8.wav"
        }
        self.SoundTbl_IdleDialogueAnswer = {
            "vj_parr/par1/alpha/no1.wav",
            "vj_parr/par1/alpha/no2.wav",
            "vj_parr/par1/alpha/ok1.wav",
            "vj_parr/par1/alpha/ok2.wav",
            "vj_parr/par1/alpha/ok3.wav",
            "vj_parr/par1/alpha/ok4.wav",
            "vj_parr/par1/alpha/work1.wav",
            "vj_parr/par1/alpha/work2.wav",
            "vj_parr/par1/alpha/work3.wav",
            "vj_parr/par1/alpha/work4.wav",
            "vj_parr/par1/alpha/work5.wav"
        }
        self.SoundTbl_Busy = {
            "vj_parr/par1/alpha/work1.wav",
            "vj_parr/par1/alpha/work2.wav",
            "vj_parr/par1/alpha/work3.wav",
            "vj_parr/par1/alpha/work4.wav",
            "vj_parr/par1/alpha/work5.wav"
        }
        self.SoundTbl_CombatIdle = {
            "vj_parr/par1/npc/army/zapalil1.wav",
            "vj_parr/par1/npc/army/zapalil2.wav",
            "vj_parr/par1/npc/army/zapalil3.wav",
            "vj_parr/par1/npc/army/zapalil4.wav"
        }
        self.SoundTbl_ReceiveOrder = {
            "vj_parr/par1/alpha/ok1.wav",
            "vj_parr/par1/alpha/ok2.wav",
            "vj_parr/par1/alpha/ok3.wav",
            "vj_parr/par1/alpha/ok4.wav",
            "vj_parr/par1/npc/army/karaul4.wav"
        }
        self.SoundTbl_Alert = {
            "vj_parr/par1/npc/army/karaul1.wav",
            "vj_parr/par1/npc/army/karaul2.wav",
            "vj_parr/par1/npc/army/karaul3.wav"
        }
        self.SoundTbl_OnPlayerSight = {
            "vj_parr/par1/alpha/hello1.wav",
            "vj_parr/par1/alpha/hello2.wav",
            "vj_parr/par1/alpha/hello3.wav",
            "vj_parr/par1/alpha/hello4.wav",
            "vj_parr/par1/alpha/hello5.wav"
        }
        self.SoundTbl_YieldToPlayer = {
            "vj_parr/par1/soldier/cantgo1.wav",
            "vj_parr/par1/soldier/cantgo2.wav",
            "vj_parr/par1/soldier/cantgo3.wav"
        }
        self.SoundTbl_Death = {
            "vj_parr/par1/military/mil_die1.wav",
            "vj_parr/par1/military/mil_die2.wav",
            "vj_parr/par1/military/mil_die3.wav"
        }
        self.SoundTbl_Pain = {
            "vj_parr/par1/alpha/hit1.wav",
            "vj_parr/par1/alpha/hit2.wav",
            "vj_parr/par1/alpha/hit3.wav",
            "vj_parr/par1/alpha/hit4.wav",
            "vj_parr/par1/alpha/hit5.wav",
            "vj_parr/par1/military/mil_pain1.wav",
            "vj_parr/par1/military/mil_pain2.wav",
            "vj_parr/par1/military/mil_pain3.wav",
            "vj_parr/par1/military/mil_pain4.wav",
            "vj_parr/par1/military/mil_pain5.wav"
        }
    end
end

function ENT:Soldier_Init()
    local myMDL = self:GetModel()
    if myMDL == "models/vj_parr/par1/soldier_alpha_pistol.mdl" or myMDL == "models/vj_parr/par1/early/v2/soldier_alpha_pistol.mdl" then
        self:SetSkin(math_random(0, 2))
        self:SetBodygroup(1, math_random(0, 9))
    elseif myMDL == "models/vj_parr/par1/early/v1/soldier_alpha_pistol.mdl" then
        self:SetSkin(math_random(0, 2))
        self:SetBodygroup(0, math_random(0, 1))
        self:SetBodygroup(1, math_random(0, 7))
    elseif myMDL == "models/vj_parr/par1/early/v1/soldier_alpha.mdl" then
        self:SetBodygroup(0, math_random(0, 1))
        self:SetBodygroup(1, math_random(0, 9))
    elseif myMDL == "models/vj_parr/par1/savior/soldier_alpha.mdl" then
        self:SetBodygroup(1, math_random(0, 4))
    elseif myMDL == "models/vj_parr/par2/soldier_alpha.mdl" then
        self:SetBodygroup(1, math_random(0, 2))
    else
        self:SetBodygroup(1, math_random(0, 10))
    end
end

function ENT:Soldier_Setup()
    local myMDL = self:GetModel()
    if myMDL == "models/vj_parr/par1/soldier_alpha.mdl" or myMDL == "models/vj_parr/par1/early/v1/soldier_alpha.mdl" or myMDL == "models/vj_parr/par1/early/v2/soldier_alpha.mdl" or myMDL == "models/vj_parr/par1/savior/soldier_alpha.mdl" or myMDL == "models/vj_parr/par2/soldier_alpha.mdl" then
        self.Soldier_Type = 0
        self.Soldier_WepBG = 2
        self.Soldier_WepBGRemove = 3
        self:SetBodygroup(self.Soldier_WepBG, math_random(0, 2))
    elseif myMDL == "models/vj_parr/par2/early/v2/soldier_alpha.mdl" then
        self.Soldier_Type = 0
        self.Soldier_WepBG = 2
        self.Soldier_WepBGRemove = 5
        self:SetBodygroup(self.Soldier_WepBG, math_random(0, 4))
    elseif myMDL == "models/vj_parr/par1/soldier_alpha_pistol.mdl" or myMDL == "models/vj_parr/par1/early/v1/soldier_alpha_pistol.mdl" or myMDL == "models/vj_parr/par1/early/v2/soldier_alpha_pistol.mdl" then
        self.Soldier_Type = 0
        self.Soldier_WepBG = 2
        self.Soldier_WepBGRemove = 1
        self.Soldier_PistolAnims = true
        self:SetBodygroup(self.Soldier_WepBG, 0)
    elseif myMDL == "models/vj_parr/par2/early/v1/player2.mdl" then
        self.Soldier_Type = 0
        self.Soldier_WepBG = 2
        self.Soldier_WepBGRemove = 1
        self:SetBodygroup(self.Soldier_WepBG, 0)
    elseif myMDL == "models/vj_parr/par1/cut/general_pistol.mdl" then
        self.Soldier_Type = 0
        self.Soldier_WepBG = 1
        self.Soldier_WepBGRemove = 1
        self.Soldier_PistolAnims = true
        self:SetBodygroup(self.Soldier_WepBG, 0)
    elseif myMDL == "models/vj_parr/par1/soldier.mdl" or myMDL == "models/vj_parr/par1/early/v1/soldier.mdl" or myMDL == "models/vj_parr/par1/early/v2/soldier.mdl" or myMDL == "models/vj_parr/par1/cut/soldier_gru.mdl" or myMDL == "models/vj_parr/par2/soldier.mdl" or myMDL == "models/vj_parr/par2/early/v1/soldier.mdl" then
        self.Soldier_Type = 1
        self.Soldier_WepBG = 2
        self.Soldier_WepBGRemove = 1
        self:SetBodygroup(self.Soldier_WepBG, 0)
    elseif myMDL == "models/vj_parr/par1/cut/soldier_beret.mdl" then
        self.Soldier_Type = 1
        self.Soldier_WepBG = 1
        self.Soldier_WepBGRemove = 1
        self:SetBodygroup(self.Soldier_WepBG, 0)
    elseif myMDL == "models/vj_parr/par1/terror.mdl" or myMDL == "models/vj_parr/par1/early/v1/terror_old.mdl" then
        self.Soldier_Type = 2
        self.Soldier_WepBG = 2
        self.Soldier_WepBGRemove = 2
        if math_random(1, 2) == 1 then
            self:SetBodygroup(self.Soldier_WepBG, 1)
        else
            self:SetBodygroup(self.Soldier_WepBG, 0)
        end
    elseif myMDL == "models/vj_parr/par1/cut/terror_shahid.mdl" then
        self.Soldier_Type = 2
        self.Soldier_WepBG = 1
        self.Soldier_WepBGRemove = 2
        self:SetBodygroup(self.Soldier_WepBG, 0)
        if math_random(1, 2) == 1 then
            self:SetBodygroup(self.Soldier_WepBG, 1)
        else
            self:SetBodygroup(self.Soldier_WepBG, 0)
        end
    elseif myMDL == "models/vj_parr/par1/cut/vts_urban_terrorist.mdl" then
        self.Soldier_Type = 2
        self.Soldier_WepBG = 1
        self.Soldier_WepBGRemove = 1
        self:SetBodygroup(self.Soldier_WepBG, 0)
    elseif myMDL == "models/vj_parr/par1/soldier_clon.mdl" or myMDL == "models/vj_parr/par1/soldier_clon_bio.mdl" or myMDL == "models/vj_parr/par1/custom/soldier_clon2.mdl" or myMDL == "models/vj_parr/par1/custom/soldier_clon_bio2.mdl" or myMDL == "models/vj_parr/par1/soldier_clon_heavy.mdl" or myMDL == "models/vj_parr/par1/custom/soldier_clon_heavy2.mdl" or myMDL == "models/vj_parr/par1/early/v1/soldier_clon_heavy.mdl" or myMDL == "models/vj_parr/par2/monster_clonsoldier.mdl" or myMDL == "models/vj_parr/par2/1.0/monster_clonsoldier.mdl" then
        self.Soldier_Type = 3
        self.Soldier_WepBG = 2
        self.Soldier_WepBGRemove = 2
        self:SetBodygroup(self.Soldier_WepBG, 0)
        if math_random(1, 2) == 1 then
            self:SetBodygroup(self.Soldier_WepBG, 1)
        else
            self:SetBodygroup(self.Soldier_WepBG, 0)
        end
    elseif myMDL == "models/vj_parr/par1/early/v1/soldier_colba.mdl" then
        self.Soldier_Type = 3
        self.Soldier_WepBG = 1
        self.Soldier_WepBGRemove = 2
        self:SetBodygroup(self.Soldier_WepBG, 0)
        if math_random(1, 2) == 1 then
            self:SetBodygroup(self.Soldier_WepBG, 1)
        else
            self:SetBodygroup(self.Soldier_WepBG, 0)
        end
    elseif myMDL == "models/vj_parr/par1/diversant.mdl" then
        self.Soldier_Type = 4
        self.Soldier_WepBG = 3
        self.Soldier_WepBGRemove = 2
        self:SetBodygroup(self.Soldier_WepBG, math_random(0, 1))
    elseif myMDL == "models/vj_parr/par1/cut/blackop.mdl" then
        self.Soldier_Type = 4
        self.Soldier_WepBG = 2
        self.Soldier_WepBGRemove = 1
        self:SetBodygroup(self.Soldier_WepBG, 0)
    elseif myMDL == "models/vj_parr/par1/diversant_pistol.mdl" then
        self.Soldier_Type = 4
        self.Soldier_WepBG = 3
        self.Soldier_WepBGRemove = 1
        self.Soldier_PistolAnims = true
        self:SetBodygroup(self.Soldier_WepBG, 0)
    end
end

function ENT:Init()
    VJ.HLR_ApplyFactionOptions(self)

    ACT_STUNNED = util.GetActivityIDByName("ACT_STUNNED")
    ACT_TWITCH = util.GetActivityIDByName("ACT_TWITCH")

    hook.Add("PlayerButtonDown", self, function(self, ply, button)
        if ply.VJ_Controlling and IsValid(ply.VJ_Controller) then
            local contEnt = ply.VJ_Controller
            if contEnt:GetNPC() == self then
                contEnt:GetNPC():OnKeyPressed(ply, button)
            end
        end
    end)

    local curTime = CurTime()
    self.Soldier_NextStrafeT = curTime + 4
    self:SetSurroundingBounds(Vector(80, 80, 150), Vector(-80, -80, 0))
    if self.Soldier_Init then self:Soldier_Init() end
    if self.Soldier_Setup then self:Soldier_Setup() end
    if self.Soldier_Voice then self:Soldier_Voice() end
end

function ENT:Controller_Initialize(ply, controlEnt)
    ply:ChatPrint("E: Use")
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

function ENT:OnCreateSound(sdData, sdFile)
    if VJ.HasValue(self.SoundTbl_Breath, sdFile) then return end
    local curTime = CurTime()
    self.Soldier_NextMouthMove = curTime + SoundDuration(sdFile)
end

function ENT:OnIdleDialogue(ent, status, statusInfo)
    -- Don't talk to PKM Emplacements
    local entClass = ent:GetClass()
    if status == "CheckEnt" and (entClass == "npc_vj_hlrpar1_clo_pkm" or entClass == "npc_vj_hlrpar1_rus_pkm" or entClass == "npc_vj_hlrpar1_sab_pkm" or entClass == "npc_vj_hlrpar1_ter_pkm" or entClass == "npc_vj_hlrpar2_clo_pkm" or entClass == "npc_vj_hlrpar2_rus_pkm") then
        return true
    end
end

function ENT:TranslateActivity(act)
    -- Hurt Walking
    if self.Soldier_CanHurtWalk then
        local myHP = self:Health()
        local myMaxHP = self:GetMaxHealth()
        /*if act == ACT_IDLE then
            if myHP <= (myMaxHP / 2.2) then
                return ACT_IDLE_HURT
            end*/
        if act == ACT_WALK then
            if myHP <= (myMaxHP / 2.2) then
                return ACT_WALK_HURT
            end
        elseif act == ACT_RUN then
            if myHP <= (myMaxHP / 2.2) then
                return ACT_RUN_HURT
            end
        end
    end
    local curTime = CurTime()
    local npcState = self:GetNPCState()
    if act == ACT_IDLE and self.PKM_Gunner then
        return (self.VJ_PARR2_NPC and ((VJ.AnimExists(self, "hunkered") and ACT_TWITCH) or (VJ.AnimExists(self, "crouching_idle") and ACT_TWITCH) or ACT_CROUCHIDLE)) or ACT_IDLE_MANNEDGUN
    elseif act == ACT_IDLE and (npcState == NPC_STATE_ALERT or npcState == NPC_STATE_COMBAT) then
        return self.AnimationTranslations[ACT_IDLE_ANGRY] or ACT_IDLE_ANGRY
    elseif act == ACT_IDLE and self.IsGuard and npcState == NPC_STATE_IDLE and VJ.AnimExists(self, ACT_IDLE_RELAXED) then
        return ACT_IDLE_RELAXED
    elseif act == ACT_IDLE and timer.Exists("VJ_PARR_CrouchStand" .. self:EntIndex()) and VJ.AnimExists(self, ACT_GET_DOWN_CROUCH) and VJ.AnimExists(self, ACT_GET_UP_STAND) then
        return self:ResolveAnimation(self.AnimTbl_TakingCover)
    end
    return self.BaseClass.TranslateActivity(self, act)
end

function ENT:SetAnimationTranslations(wepHoldType)
    local bodyGroup = self.Soldier_LastBodyGroup
    local myMDL = self:GetModel()

    self.AnimationTranslations[ACT_IDLE] = ACT_IDLE
    self.AnimationTranslations[ACT_IDLE_ANGRY] = ACT_IDLE_ANGRY
    self.AnimationTranslations[ACT_WALK_AGITATED] = ACT_WALK_AGITATED
    self.AnimationTranslations[ACT_RUN_AGITATED] = VJ.PICK({ACT_RUN, ACT_RUN_AGITATED})

    self.PoseParameterLooking_Names = (self.PKM_Gunner and {pitch = {"aim_pitch_mg"}, yaw = {"head_yaw", "aim_yaw_mg"}, roll = {}}) or {pitch = {"aim_pitch"}, yaw = {"head_yaw", "aim_yaw"}, roll = {}}

    if self.Soldier_Type == 0 then -- Spetsnaz
        if !self.Soldier_PistolAnims then
            if bodyGroup == 0 then -- AKS
                self.AnimationTranslations[ACT_RANGE_ATTACK1] = ACT_RANGE_ATTACK_SMG1
                self.AnimationTranslations[ACT_RANGE_ATTACK1_LOW] = ACT_RANGE_ATTACK_SMG1_LOW
                self.AnimationTranslations[ACT_RELOAD] = ACT_RELOAD_SMG1
                self.AnimationTranslations[ACT_RELOAD_LOW] = ACT_RELOAD_SMG1_LOW
            elseif bodyGroup == 1 then -- VAL
                self.AnimationTranslations[ACT_RANGE_ATTACK1] = ACT_RANGE_ATTACK_SMG1
                self.AnimationTranslations[ACT_RANGE_ATTACK1_LOW] = ACT_RANGE_ATTACK_SMG1_LOW
                self.AnimationTranslations[ACT_RELOAD] = ACT_RELOAD_SMG1
                self.AnimationTranslations[ACT_RELOAD_LOW] = ACT_RELOAD_SMG1_LOW
            elseif bodyGroup == 2 then -- Groza
                self.AnimationTranslations[ACT_RANGE_ATTACK1] = ACT_RANGE_ATTACK_SMG1
                self.AnimationTranslations[ACT_RANGE_ATTACK1_LOW] = ACT_RANGE_ATTACK_SMG1_LOW
                self.AnimationTranslations[ACT_RELOAD] = ACT_RELOAD_SMG1
                self.AnimationTranslations[ACT_RELOAD_LOW] = ACT_RELOAD_SMG1_LOW
            elseif bodyGroup == 3 and myMDL == "models/vj_parr/par2/early/v2/soldier_alpha.mdl" then -- PKM
                self.AnimationTranslations[ACT_RANGE_ATTACK1] = ACT_RANGE_ATTACK_SMG1
                self.AnimationTranslations[ACT_RANGE_ATTACK1_LOW] = ACT_RANGE_ATTACK_SMG1_LOW
                self.AnimationTranslations[ACT_RELOAD] = ACT_RELOAD_SMG1
                self.AnimationTranslations[ACT_RELOAD_LOW] = ACT_RELOAD_SMG1_LOW
            elseif bodyGroup == 4 and myMDL == "models/vj_parr/par2/early/v2/soldier_alpha.mdl" then -- KS-23
                self.AnimationTranslations[ACT_RANGE_ATTACK1] = ACT_RANGE_ATTACK_SHOTGUN
                self.AnimationTranslations[ACT_RANGE_ATTACK1_LOW] = ACT_RANGE_ATTACK_SHOTGUN_LOW
                self.AnimationTranslations[ACT_RELOAD] = ACT_RELOAD_SHOTGUN
            end
        elseif self.Soldier_PistolAnims then
            if bodyGroup == 0 then -- APS
                self.AnimationTranslations[ACT_RANGE_ATTACK1] = ACT_RANGE_ATTACK_PISTOL
                self.AnimationTranslations[ACT_RANGE_ATTACK1_LOW] = ACT_RANGE_ATTACK_PISTOL_LOW
                self.AnimationTranslations[ACT_RELOAD] = ACT_RELOAD_PISTOL
                self.AnimationTranslations[ACT_RELOAD_LOW] = ACT_RELOAD_PISTOL_LOW
            end
        end
    elseif self.Soldier_Type == 1 then -- Soldier
        if bodyGroup == 0 then -- AK-74
            self.AnimationTranslations[ACT_RANGE_ATTACK1] = ACT_RANGE_ATTACK_SMG1
            self.AnimationTranslations[ACT_RANGE_ATTACK1_LOW] = ACT_RANGE_ATTACK_SMG1_LOW
            self.AnimationTranslations[ACT_RELOAD] = ACT_RELOAD_SMG1
            self.AnimationTranslations[ACT_RELOAD_LOW] = ACT_RELOAD_SMG1_LOW
        end
    elseif self.Soldier_Type == 2 or self.Soldier_Type == 3 then -- Terrorist and Clone
        if myMDL != "models/vj_parr/par1/cut/vts_urban_terrorist.mdl" then
            if bodyGroup == 0 then -- AK-74
                self.AnimationTranslations[ACT_RANGE_ATTACK1] = ACT_RANGE_ATTACK_SMG1
                self.AnimationTranslations[ACT_RANGE_ATTACK1_LOW] = ACT_RANGE_ATTACK_SMG1_LOW
                self.AnimationTranslations[ACT_RELOAD] = ACT_RELOAD_SMG1
                self.AnimationTranslations[ACT_RELOAD_LOW] = ACT_RELOAD_SMG1_LOW
            elseif bodyGroup == 1 then -- PKM
                self.AnimationTranslations[ACT_RANGE_ATTACK1] = ACT_RANGE_ATTACK_AR2 //VJ.PICK({ACT_RANGE_ATTACK_SMG1, ACT_RANGE_ATTACK_AR2})
                //self.AnimationTranslations[ACT_RANGE_ATTACK1_LOW] = ACT_RANGE_ATTACK_SMG1_LOW
                self.AnimationTranslations[ACT_RELOAD] = ACT_RELOAD_SMG1
                self.AnimationTranslations[ACT_RELOAD_LOW] = ACT_RELOAD_SMG1_LOW
            end
        elseif myMDL == "models/vj_parr/par1/cut/vts_urban_terrorist.mdl" then
            if bodyGroup == 0 then -- SPAS-12
                self.AnimationTranslations[ACT_RANGE_ATTACK1] = ACT_RANGE_ATTACK_SHOTGUN
                self.AnimationTranslations[ACT_RANGE_ATTACK1_LOW] = ACT_RANGE_ATTACK_SHOTGUN_LOW
                self.AnimationTranslations[ACT_RELOAD] = ACT_RELOAD_SHOTGUN
                self.AnimationTranslations[ACT_RELOAD_LOW] = ACT_RELOAD_SHOTGUN_LOW
            end
        end
    elseif self.Soldier_Type == 4 then -- Saboteur
        if !self.Soldier_PistolAnims then
            if bodyGroup == 0 then -- MP5
                self.AnimationTranslations[ACT_RANGE_ATTACK1] = ACT_RANGE_ATTACK_SMG1
                self.AnimationTranslations[ACT_RANGE_ATTACK1_LOW] = ACT_RANGE_ATTACK_SMG1_LOW
                self.AnimationTranslations[ACT_RELOAD] = ACT_RELOAD_SMG1
                self.AnimationTranslations[ACT_RELOAD_LOW] = ACT_RELOAD_SMG1_LOW
            elseif bodyGroup == 1 then -- SPAS-12
                self.AnimationTranslations[ACT_RANGE_ATTACK1] = ACT_RANGE_ATTACK_SHOTGUN
                self.AnimationTranslations[ACT_RANGE_ATTACK1_LOW] = ACT_RANGE_ATTACK_SHOTGUN_LOW
                self.AnimationTranslations[ACT_RELOAD] = ACT_RELOAD_SHOTGUN
                self.AnimationTranslations[ACT_RELOAD_LOW] = ACT_RELOAD_SHOTGUN_LOW
            end
        elseif self.Soldier_PistolAnims then
            if bodyGroup == 0 then -- Glock 17
                self.AnimationTranslations[ACT_RANGE_ATTACK1] = ACT_RANGE_ATTACK_PISTOL
                self.AnimationTranslations[ACT_RANGE_ATTACK1_LOW] = ACT_RANGE_ATTACK_PISTOL_LOW
                self.AnimationTranslations[ACT_RELOAD] = ACT_RELOAD_PISTOL
                self.AnimationTranslations[ACT_RELOAD_LOW] = ACT_RELOAD_PISTOL_LOW
            end
        end
    end
end

function ENT:OnThink()
    -- If we're guarding then don't follow player
    if !self.IsGuard and !self.FollowPlayer then
        self.FollowPlayer = true
    elseif self.IsGuard and self.FollowPlayer then
        self.FollowPlayer = false
        self:ResetFollowBehavior()
    end

    -- Adjust aiming if we're a gunner
    if self.PKM_Gunner and self.Alerted then
        if !IsValid(self.EnemyData.Target) then
            //self:UpdatePoseParamTracking()
        //else
            for i = 0, self:GetNumPoseParameters() -1 do
                self:SetPoseParameter(self:GetPoseParameterName(i), math_approachangle(self:GetPoseParameter(i), 0, self.PoseParameterLooking_TurningSpeed))
            end
        end
    end

    -- Play an animation when opening a door
    /*local openDoorValid = IsValid(self:GetInternalVariable("m_hOpeningDoor"))
    if openDoorValid and !self.Soldier_OpeningDoor then
        self.Soldier_OpeningDoor = true
        self:PlayAnim(ACT_OPEN_DOOR, true, false)
    elseif !openDoorValid and self.Soldier_OpeningDoor then
        self.Soldier_OpeningDoor = false
    end*/

    -- Mouth movement
    local curTime = CurTime()
    if curTime < self.Soldier_NextMouthMove then
        if self.Soldier_NextMouthDistance == 0 then
            self.Soldier_NextMouthDistance = math_random(10, 70)
        else
            self.Soldier_NextMouthDistance = 0
        end
        self:SetPoseParameter("mouth_move", self.Soldier_NextMouthDistance)
    else
        self:SetPoseParameter("mouth_move", 0)
    end

    -- Handle weapon body group changing
    local bodyGroup = self:GetBodygroup(self.Soldier_WepBG)
    local myMDL = self:GetModel()
    local wep = self:GetActiveWeapon()
    if self.Soldier_LastBodyGroup != bodyGroup then
        self.Soldier_LastBodyGroup = bodyGroup
        if self.Soldier_Type == 0 then -- Spetsnaz
            if !self.Soldier_PistolAnims then
                if bodyGroup == 0 then -- AKS
                    //self.Soldier_AmmoType = "SMG1"
                    if myMDL == "models/vj_parr/par2/soldier_alpha.mdl" or myMDL == "models/vj_parr/par2/early/v2/soldier_alpha.mdl" then
                        self:DoChangeWeapon("weapon_vj_hlrpar2_aks")
                    elseif myMDL == "models/vj_parr/par2/early/v1/player2.mdl" then
                        self:DoChangeWeapon("weapon_vj_hlrpar2_ak74")
                    else
                        self:DoChangeWeapon("weapon_vj_hlrpar1_aks")
                    end
                elseif bodyGroup == 1 then -- VAL
                    //self.Soldier_AmmoType = "SMG1"
                    if myMDL == "models/vj_parr/par2/soldier_alpha.mdl" or myMDL == "models/vj_parr/par2/early/v2/soldier_alpha.mdl" then
                        self:DoChangeWeapon("weapon_vj_hlrpar2_val")
                    else
                        self:DoChangeWeapon("weapon_vj_hlrpar1_val")
                    end
                elseif bodyGroup == 2 then -- Groza
                    //self.Soldier_AmmoType = "SMG1"
                    if myMDL == "models/vj_parr/par2/soldier_alpha.mdl" or myMDL == "models/vj_parr/par2/early/v2/soldier_alpha.mdl" then
                        self:DoChangeWeapon("weapon_vj_hlrpar2_groza")
                    else
                        self:DoChangeWeapon("weapon_vj_hlrpar1_groza")
                    end
                elseif bodyGroup == 3 and myMDL == "models/vj_parr/par2/early/v2/soldier_alpha.mdl" then -- PKM
                    //self.Soldier_AmmoType = "SMG1"
                    self:DoChangeWeapon("weapon_vj_hlrpar2_pkm")
                elseif bodyGroup == 4 and myMDL == "models/vj_parr/par2/early/v2/soldier_alpha.mdl" then -- KS-23
                    //self.Soldier_AmmoType = "Buckshot"
                    self:DoChangeWeapon("weapon_vj_hlrpar2_ks23")
                elseif IsValid(wep) then
                    //self.Soldier_AmmoType = NULL
                    wep:Remove()
                end
            elseif self.Soldier_PistolAnims then
                if bodyGroup == 0 then -- APS
                    //self.Soldier_AmmoType = "Pistol"
                    self:DoChangeWeapon("weapon_vj_hlrpar1_aps")
                elseif IsValid(wep) then
                    //self.Soldier_AmmoType = NULL
                    wep:Remove()
                end
            elseif self.Soldier_PistolAnims then
                if bodyGroup == 0 then -- APS
                    //self.Soldier_AmmoType = "Pistol"
                    self:DoChangeWeapon("weapon_vj_hlrpar1_aps")
                elseif IsValid(wep) then
                    //self.Soldier_AmmoType = NULL
                    wep:Remove()
                end
            end
        elseif self.Soldier_Type == 1 then -- Soldier
            if bodyGroup == 0 then -- AK-74
                //self.Soldier_AmmoType = "SMG1"
                if myMDL == "models/vj_parr/par2/soldier.mdl" or myMDL == "models/vj_parr/par2/early/v1/soldier.mdl" then
                    self:DoChangeWeapon("weapon_vj_hlrpar2_ak74")
                else
                    self:DoChangeWeapon("weapon_vj_hlrpar1_ak74")
                end
            elseif IsValid(wep) then
                //self.Soldier_AmmoType = NULL
                wep:Remove()
            end
        elseif self.Soldier_Type == 2 then -- Terrorist
            if myMDL != "models/vj_parr/par1/cut/vts_urban_terrorist.mdl" then
                if bodyGroup == 0 then -- AK-74
                    //self.Soldier_AmmoType = "SMG1"
                    self:DoChangeWeapon("weapon_vj_hlrpar1_ak74")
                elseif bodyGroup == 1 then -- PKM
                    //self.Soldier_AmmoType = "SMG1"
                    self:DoChangeWeapon("weapon_vj_hlrpar1_pkm")
                elseif IsValid(wep) then
                    //self.Soldier_AmmoType = NULL
                    wep:Remove()
                end
            elseif myMDL == "models/vj_parr/par1/cut/vts_urban_terrorist.mdl" then
                if bodyGroup == 0 then -- SPAS-12
                    //self.Soldier_AmmoType = "Buckshot"
                    self:DoChangeWeapon("weapon_vj_hlr1_spas12")
                elseif IsValid(wep) then
                    //self.Soldier_AmmoType = NULL
                    wep:Remove()
                end
            end
        elseif self.Soldier_Type == 3 then -- Clone
            if bodyGroup == 0 then -- AK-74/AKS
                //self.Soldier_AmmoType = "SMG1"
                if myMDL == "models/vj_parr/par2/monster_clonsoldier.mdl" or myMDL == "models/vj_parr/par2/1.0/monster_clonsoldier.mdl" then
                    self:DoChangeWeapon("weapon_vj_hlrpar2_aks")
                else
                    self:DoChangeWeapon("weapon_vj_hlrpar1_ak74")
                end
            elseif bodyGroup == 1 then -- PKM
                //self.Soldier_AmmoType = "SMG1"
                if myMDL == "models/vj_parr/par2/monster_clonsoldier.mdl" or myMDL == "models/vj_parr/par2/1.0/monster_clonsoldier.mdl" then
                    self:DoChangeWeapon("weapon_vj_hlrpar2_pkm")
                else
                    self:DoChangeWeapon("weapon_vj_hlrpar1_pkm")
                end
            elseif IsValid(wep) then
                //self.Soldier_AmmoType = NULL
                wep:Remove()
            end
        elseif self.Soldier_Type == 4 then -- Saboteur
            if !self.Soldier_PistolAnims then
                if bodyGroup == 0 then -- MP5
                    //self.Soldier_AmmoType = "SMG1"
                    self:DoChangeWeapon("weapon_vj_hlrpar1_mp5")
                elseif bodyGroup == 1 and myMDL != "models/vj_parr/par1/cut/blackop.mdl" then -- Shotgun
                    //self.Soldier_AmmoType = "Buckshot"
                    self:DoChangeWeapon("weapon_vj_hlrpar1_spas12")
                elseif IsValid(wep) then
                    //self.Soldier_AmmoType = NULL
                    wep:Remove()
                end
            elseif self.Soldier_PistolAnims then
                if bodyGroup == 0 then -- Glock 17
                    //self.Soldier_AmmoType = "Pistol"
                    self:DoChangeWeapon("weapon_vj_hlrpar1_glock17")
                elseif IsValid(wep) then
                    //self.Soldier_AmmoType = NULL
                    wep:Remove()
                end
            end
        end
    end
    if self.Soldier_OnThink then self:Soldier_OnThink() end
end

local animStrafing = {ACT_STRAFE_RIGHT, ACT_STRAFE_LEFT}
--
function ENT:Soldier_OnThink()
    if self.VJ_Controlled or self.IsGuard or self.Dead or self.Soldier_PistolAnims then return end
    local curTime = CurTime()
    local ene = self.EnemyData.Target
    if IsValid(ene) and self.WeaponAttackState == VJ.WEP_ATTACK_STATE_FIRE_STAND and !self.VJ_Controlled and curTime > self.Soldier_NextStrafeT and !self:IsMoving() and self:GetPos():Distance(ene:GetPos()) < 1400 then
        self:StopMoving()
        self:PlayAnim(animStrafing, true, false)
        self.Soldier_NextRunT = curTime + 2
        self.Soldier_NextStrafeT = curTime + 8
    end
end

function ENT:OnThinkActive()
    -- If we're blocked by an ally, say blocked lines
    local curTime = CurTime()
    if curTime > self.Soldier_NextBlockedT and self:GetCurGoalType() != 0 then
        timer.Create("VJ_PARR_Blocked" .. self:EntIndex(), 1, 1, function()
            if IsValid(self) then
                local myCenterPos = self:GetPos() + self:OBBCenter()
                local myForward = self:GetForward()
                local tr = util.TraceLine({
                    start = myCenterPos,
                    endpos = myCenterPos + myForward * 150,
                    mins = self:OBBMins(),
                    maxs = self:OBBMaxs(),
                    filter = self
                })
                if tr.Hit then
                    local ent = tr.Entity
                    local dotForward = myForward:Dot(ent:GetPos())
                    if IsValid(ent) and dotForward > 0.5 and ent.VJ_ID_Living and !ent.VJ_ID_Vehicle and !ent.VJ_ID_Aircraft and self.FollowData.Target != ent and self:IsInViewCone(ent:GetPos()) and ((ent:IsNPC() and !ent:IsMoving()) or (ent:IsPlayer() and ent:GetVelocity():Length() <= 0 and !VJ_CVAR_IGNOREPLAYERS) or (ent:IsNextBot() and ent.loco:GetVelocity():Length() <= 0)) and (self:Disposition(ent) == D_LI or self:Disposition(ent) == D_NU) then
                        if self.SoundTbl_YieldToPlayer then self:PlaySoundSystem("Speech", self.SoundTbl_YieldToPlayer) end
                        //PrintMessage(HUD_PRINTCENTER, VJ.GetName(ent) .. ", you're in my way.")
                        if ent.IsVJBaseSNPC then
                            local moveCheck = VJ.PICK(VJ.TraceDirections(ent, "Quick", 50, true, false, 4, true, true))
                            if moveCheck then
                                if ent.IsGuard then ent.GuardData.Position = moveCheck; ent.GuardData.Direction = moveCheck + ent:GetForward() * 51 end
                                ent:SetLastPosition(moveCheck)
                                ent.NextChaseTime = curTime + 1
                                ent:SCHEDULE_GOTO_POSITION("TASK_WALK_PATH", function(x) x:EngTask("TASK_FACE_ENEMY", 0) x.CanShootWhenMoving = true x.TurnData = {Type = VJ.FACE_ENEMY} end)
                            end
                        end
                    end
                end
            end
        end)
        self.Soldier_NextBlockedT = curTime + math_rand(2, 3)
    end
end

/*function ENT:OnMaintainRelationships(ent, calculatedDisp, entDist)
    if !self.SoundTbl_YieldToPlayer then return end
    -- Tell the ally that they are in our way
    local curTime = CurTime()
    if calculatedDisp == D_LI and curTime > self.Soldier_NextBlockedT and self:GetCurGoalType() != 0 then
        local aimVec = self:GetForward()
        local dotForward = aimVec:Dot(ent:GetPos())
        if dotForward < -0.5 and entDist <= 150 then
            timer.Create("VJ_PARR_Blocked" .. self:EntIndex(), 1, 1, function()
                if IsValid(self) and IsValid(ent) and !ent.IsGuard and self.FollowData.Target != ent and ((ent:IsNPC() and !ent:IsMoving()) or (ent:IsPlayer() and ent:GetVelocity():Length() <= 0) or (ent:IsNextBot() and ent.loco:GetVelocity():Length() <= 0)) then
                    self:PlaySoundSystem("YieldToPlayer", self.SoundTbl_YieldToPlayer)
                    //PrintMessage(HUD_PRINTCENTER, VJ.GetName(ent) .. ", you're in my way.")
                    if ent.IsVJBaseSNPC then
                        local moveCheck = VJ.PICK(VJ.TraceDirections(ent, "Quick", 50, true, false, 4, true, true))
                        if moveCheck then
                            ent:StopMoving()
                            if ent.IsGuard then ent.GuardData.Position = moveCheck; ent.GuardData.Direction = moveCheck + ent:GetForward() * 51 end
                            ent:SetLastPosition(moveCheck)
                            ent.NextChaseTime = curTime + 1
                            ent:SCHEDULE_GOTO_POSITION("TASK_WALK_PATH", function(x) x:EngTask("TASK_FACE_ENEMY", 0) x.CanShootWhenMoving = true x.TurnData = {Type = VJ.FACE_ENEMY} end)
                        end
                    end
                end
            end)
        end
        self.Soldier_NextBlockedT = curTime + math_rand(2, 3)
    end
end*/

/*function ENT:SelectSchedule()
    self.BaseClass.SelectSchedule(self)
    if !self.SoundTbl_YieldToPlayer or self.VJ_Controlled then return end
    -- Play blocked lines when friendly is in line of fire
    if self:CanFireWeapon(true, true) then
        local curTime = CurTime()
        local ene = self:GetEnemy()
        local wep = self:GetActiveWeapon()
        if IsValid(wep) and IsValid(ene) and curTime > self.Soldier_NextBlockedT then
            local myPos = self:GetPos()
            local myPosCentered = myPos + self:OBBCenter()
            local enePos_Eye = ene:EyePos()
            local inCover, inCoverTrace = self:DoCoverTrace(myPosCentered, enePos_Eye, false, {SetLastHiddenTime = true})
            local inCoverEnt = inCoverTrace.Entity
            local wepInCover, wepInCoverTrace = self:DoCoverTrace(wep:GetBulletPos(), enePos_Eye, false)
            local wepInCoverEnt = wepInCoverTrace.Entity
            local trBodyEnt = false
            if IsValid(inCoverEnt) and inCoverEnt.VJ_ID_Living then
                trBodyEnt = true
            end
            if trBodyEnt and self.WeaponAttackState == VJ.WEP_ATTACK_STATE_FIRE_STAND and curTime > self.TakingCoverT and IsValid(wepInCoverEnt) and wepInCoverEnt:IsNPC() and wepInCoverEnt != self and (self:Disposition(wepInCoverEnt) == D_LI or self:Disposition(wepInCoverEnt) == D_NU) and wepInCoverTrace.HitPos:Distance(wepInCoverTrace.StartPos) <= 3000 then
                self:PlaySoundSystem("Speech", self.SoundTbl_YieldToPlayer)
                self.Soldier_NextBlockedT = curTime + math_rand(2, 3)
            end
        end
    end
end*/

function ENT:OnAlert(ent)
    -- Monster callouts
    if math_random(1, 3) == 1 then
        if (ent.IsVJBaseSNPC_Creature or ent.VJ_ID_Undead) and !ent.VJ_ID_Vehicle and !ent.VJ_ID_Aircraft then
            if self.SoundTbl_AlertMonster then
                self:PlaySoundSystem("Alert", self.SoundTbl_AlertMonster)
            end
            if math_random(1, 2) == 1 and !self.PKM_Gunner and VJ.AnimExists(self, ACT_SIGNAL_GROUP) then self:PlayAnim(ACT_SIGNAL_GROUP, true, false, true) end
            return
        end
    end
end

function ENT:OnDangerDetected(dangerType, data)
    if self.PKM_Gunner then return end
    local ene = self.EnemyData.Target
    if math_random(1, 3) == 1 and IsValid(ene) and self:DoCoverTrace(self:GetPos() + self:OBBCenter(), ene:EyePos()) and VJ.AnimExists(self, ACT_COWER) then
        self:PlayAnim(ACT_COWER, true, false)
        self:SetState(VJ_STATE_ONLY_ANIMATION_NOATTACK)
        timer.Simple(VJ.AnimDuration(self, ACT_COWER), function() if IsValid(self) then self:SetState() end end)
    end
end

function ENT:MeleeAttackTraceDirection()
    return self:GetForward()
end

function ENT:OnGrenadeAttack(status, overrideEnt, landDir)
    if !VJ.AnimExists(self, ACT_SPECIAL_ATTACK2) or self:GetModel() == "models/vj_parr/par1/cut/vts_urban_terrorist.mdl" then return end
    if status == "Init" then
        -- Play a unique animation when throwing back grenades
        if IsValid(overrideEnt) then
            self.AnimTbl_GrenadeAttack = ACT_SPECIAL_ATTACK2
            self.GrenadeAttackAttachment = "lhand"
        else
            self.AnimTbl_GrenadeAttack = ACT_SPECIAL_ATTACK1
            self.GrenadeAttackAttachment = "rhand"
        end
    end
end

local victoryAnims = {"radio-nod", "victorydance"}
--
function ENT:OnKilledEnemy(ent, inflictor, wasLast)
    -- Play an animation upon killing a single known enemy
    if (!VJ.AnimExists(self, "radio-nod") and !VJ.AnimExists(self, "victorydance")) or self.PKM_Gunner then return end
    if wasLast and math_random(1, 3) == 1 then
        self:PlayAnim((self.Soldier_PistolAnims and "victorydance") or victoryAnims, "LetAttacks", false, false, 0)
    end
end

function ENT:Unmount()
    self.PKM_Gunner = false
    self.PoseParameterLooking_TurningSpeed = 10
    self.HasMeleeAttack = true
    self.Weapon_Disabled = false
    self.HasGrenadeAttack = true
    self.AnimTbl_DamageAllyResponse = ACT_SIGNAL3
    self.AnimTbl_CallForHelp = ACT_SIGNAL1
    self.AnimTbl_TakingCover = {ACT_CROUCHIDLE, ACT_TWITCH}
    self.Weapon_UnarmedBehavior = true
    self.PhysgunDisabled = false
    self:ClearPoseParameters()
    self:SetOwner(NULL)
    self:SetParent(NULL)
    if !self.Dead then self:Soldier_Setup() end -- Call it again so gunner has a weapon
    local pickAnim = (self.VJ_PARR2_NPC and VJ.AnimExists(self, ACT_SMALL_FLINCH) and ACT_SMALL_FLINCH) or (self.VJ_PARR2_NPC and VJ.AnimExists(self, ACT_COWER) and ACT_COWER) or ACT_GET_UP_STAND
    self:PlayAnim(pickAnim, true, false)
    self:SetState(VJ_STATE_ONLY_ANIMATION_NOATTACK)
    timer.Simple(VJ.AnimDuration(self, pickAnim), function() if IsValid(self) then self:SetState() end end)
    self:DoChangeMovementType(VJ_MOVETYPE_GROUND)
    self:SetPos(self:GetPos() + self:GetUp() * 1) -- So we don't sink into the ground
end

function ENT:OnBleed(dmginfo, hitgroup)
    -- Spawn a unique decal from headshots, based on source code
    if hitgroup == HITGROUP_HEAD or hitgroup == 8 then
        self.BloodDecal = "VJ_PARR1_Brains"
    else
        self.BloodDecal = (self.VJ_PARR2_NPC and "VJ_PARR2_Blood_Red") or "VJ_PARR1_Blood_Red"
    end
end

local vec = Vector()
--
function ENT:OnDamaged(dmginfo, hitgroup, status)
    if status == "Init" then
        -- Make NPCs immune to DMG_NERVEGAS if they're wearing a gasmask, based on source code
        local myMDL = self:GetModel()
        local myBG = self:GetBodygroup(1)
        local myBG2 = self:GetBodygroup(2)
        if (myMDL == "models/vj_parr/par1/soldier_alpha.mdl" and (myBG == 9 or myBG == 10))
            or (myMDL == "models/vj_parr/par1/soldier_alpha_pistol.mdl" and (myBG == 8 or myBG == 9))
            or ((myMDL == "models/vj_parr/par1/soldier.mdl" or myMDL == "models/vj_parr/par1/early/v1/soldier.mdl" or myMDL == "models/vj_parr/par1/early/v2/soldier.mdl") and myBG == 5)
            or ((myMDL == "models/vj_parr/par1/terror.mdl" or myMDL == "models/vj_parr/par1/early/v1/terror_old.mdl") and myBG == 3)
            or (myMDL == "models/vj_parr/par1/soldier_clon_heavy.mdl" or myMDL == "models/vj_parr/par1/custom/soldier_clon_heavy2.mdl" or myMDL == "models/vj_parr/par1/early/v1/soldier_clon_heavy.mdl")
            or ((myMDL == "models/vj_parr/par2/monster_clonsoldier.mdl" or myMDL == "models/vj_parr/par2/1.0/monster_clonsoldier.mdl") and myBG == 1) then
            if dmginfo:IsDamageType(DMG_NERVEGAS) then
                dmginfo:SetDamage(0)
            end
        end
        -- If we're wearing a helmet, create rico FX when hit
        if ((myMDL == "models/vj_parr/par1/soldier_alpha.mdl" or myMDL == "models/vj_parr/par1/early/v2/soldier_alpha.mdl") and myBG != 7)
            or ((myMDL == "models/vj_parr/par1/early/v1/soldier_alpha.mdl") and myBG != 1 and myBG != 9)
            or ((myMDL == "models/vj_parr/par1/early/v1/soldier_alpha_pistol.mdl") and myBG != 2 and myBG != 7)
            or (myMDL == "models/vj_parr/par1/savior/soldier_alpha.mdl")
            or ((myMDL == "models/vj_parr/par1/soldier_alpha_pistol.mdl" or myMDL == "models/vj_parr/par1/early/v2/soldier_alpha_pistol.mdl") and myBG != 6)
            or ((myMDL == "models/vj_parr/par1/soldier.mdl" or myMDL == "models/vj_parr/par1/early/v1/soldier.mdl" or myMDL == "models/vj_parr/par1/early/v2/soldier.mdl") and myBG != 4 and myBG != 5)
            or (myMDL == "models/vj_parr/par1/soldier_clon_heavy.mdl" or myMDL == "models/vj_parr/par1/early/v1/soldier_clon_heavy.mdl")
            or ((myMDL == "models/vj_parr/par1/custom/soldier_clon2.mdl" or myMDL == "models/vj_parr/par1/custom/soldier_clon.mdl") and self:GetBodygroup(3) != 0)
            or ((myMDL == "models/vj_parr/par1/diversant.mdl" or myMDL == "models/vj_parr/par1/diversant_pistol.mdl") and myBG2 != 0 and myBG2 != 3 and myBG2 != 5) then
            if hitgroup == 8 and dmginfo:GetDamagePosition() != vec then
                self.HasBloodParticle = false -- Disable blood particles temporarily when shot at the helmet
                local rico = EffectData()
                rico:SetOrigin(dmginfo:GetDamagePosition())
                rico:SetScale(4) -- Size
                rico:SetMagnitude(2) -- Effect type | 1 = Animated | 2 = Basic
                util.Effect("VJ_PARR_Rico", rico)
            else
                self.HasBloodParticle = true
            end
        else
            -- Make this custom hitgroup use same scale as head hitgroup if we're not wearing a helmet
            if hitgroup == 8 then
                dmginfo:SetDamage(dmginfo:GetBaseDamage())
                dmginfo:ScaleDamage(3)
            end
        end
        -- Modified cover mechanic to play transition anims
    elseif status == "PostDamage" and !self.PKM_Gunner and VJ.AnimExists(self, ACT_GET_DOWN_CROUCH) and VJ.AnimExists(self, ACT_GET_UP_STAND) then
        local curTime = CurTime()
        local eneData = self.EnemyData
        if self.CombatDamageResponse and IsValid(eneData.Target) and curTime > self.NextCombatDamageResponseT and !self.IsFollowing and !self.AttackType and !self:IsBusy() and curTime > self.TakingCoverT and eneData.Visible and self:GetWeaponState() != VJ.WEP_STATE_RELOADING and eneData.Distance < self.Weapon_MaxDistance then
            if self:DoCoverTrace(self:GetPos() + self:OBBCenter(), eneData.Target:EyePos()) then
                local hideTime = math_rand(self.CombatDamageResponse_CoverTime.a, self.CombatDamageResponse_CoverTime.b)
                self:PlayAnim(ACT_GET_DOWN_CROUCH, true, false, false, 0, {OnFinish = function(interrupted, anim)
                    local anim = self:PlayAnim(self.AnimTbl_TakingCover, false, hideTime)
                    timer.Create("VJ_PARR_CrouchStand" .. self:EntIndex(), hideTime - 0.5, 1, function()
                        if IsValid(self) and !self.Dead then
                            local curAct = self:GetSequenceActivity(self:GetIdealSequence())
                            if (curAct == ACT_CROUCHIDLE or curAct == ACT_TWITCH) then
                                self:PlayAnim(ACT_GET_UP_STAND, true, false)
                            end
                        end
                    end)
                    if anim != ACT_INVALID then
                        self.NextChaseTime = curTime + hideTime
                        self.TakingCoverT = curTime + hideTime
                        self.WeaponAttackState = VJ.WEP_ATTACK_STATE_NONE
                        self.NextCombatDamageResponseT = curTime + math_rand(self.CombatDamageResponse_Cooldown.a, self.CombatDamageResponse_Cooldown.b)
                    end
                end})
            end
        end
    end
end

function ENT:OnFlinch(dmginfo, hitgroup, status)
    if status == "Init" then
        if dmginfo:GetDamage() > 30 and VJ.AnimExists(self, ACT_BIG_FLINCH) then
            self.FlinchChance = 6
            self.AnimTbl_Flinch = ACT_BIG_FLINCH
        else
            self.FlinchChance = 14
            self.AnimTbl_Flinch = ACT_SMALL_FLINCH
        end
        -- Gunner shouldn't flinch
        return self.PKM_Gunner
    end
end

function ENT:OnDeath(dmginfo, hitgroup, status)
    if status == "Init" then
        if GetConVar("vj_hlr1_corpse_static"):GetInt() == 1 and VJ_CVAR_AI_ENABLED and self.HasDeathAnimation then
            if GetConVar("VJ_PARR_DropWeapon"):GetInt() == 0 then self.DropWeaponOnDeath = false end
            self.DeathAnimationDecreaseLengthAmount = -1
            self.DeathCorpseEntityClass = "prop_vj_animatable"
            VJ.HLR_StaticCorpseCheck(self)
        end
        if hitgroup == HITGROUP_HEAD or hitgroup == 8 then
            VJ.EmitSound(self, "vj_parr/par1/shared/headshot.wav", 75, 100)
        end
        if (hitgroup == HITGROUP_HEAD or hitgroup == 8) and VJ.AnimExists(self, ACT_DIE_HEADSHOT) then
            self.AnimTbl_Death = ACT_DIE_HEADSHOT
        elseif hitgroup == HITGROUP_STOMACH and VJ.AnimExists(self, ACT_DIE_GUTSHOT) then
            self.AnimTbl_Death = ACT_DIE_GUTSHOT
        end
        -- Unparent the gunner from PKM Emplacement if they died. Prevents Source from spawning them in a random location of the map
        local owner = self:GetOwner()
        if IsValid(owner) then
            local doDmg = DamageInfo()
            doDmg:SetDamage(owner:Health())
            doDmg:SetDamageType(dmginfo:GetDamageType())
            owner:TakeDamageInfo(doDmg)
            local gunner = owner.PKM_Gunners
            if IsValid(gunner) then
                gunner:SetParent(NULL)
                gunner:SetPos(owner:GetAttachment(owner:LookupAttachment("gunner")).Pos)
            end
        end
    elseif status == "DeathAnim" then
        self:DeathWeaponDrop(dmginfo, hitgroup)
        self:OnDeath(dmginfo, hitgroup, "Finish")
        local activeWep = self:GetActiveWeapon()
        if IsValid(activeWep) then activeWep:Remove() end
    elseif status == "Finish" then
        -- Remove the weapon body groups and other objects
        if self.DropWeaponOnDeath then self:SetBodygroup(self.Soldier_WepBG, self.Soldier_WepBGRemove) end
        -- Reset the blood decals to default if hit in head
        self.BloodDecal = (self.VJ_PARR2_NPC and "VJ_PARR2_Blood_Red") or "VJ_PARR1_Blood_Red"
        -- Fix for if blood particles were disabled from taking damage to armor
        self.HasBloodParticle = true
    end
end

local colorRed = VJ.Color2Byte(Color(130, 19, 10))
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
    self:CreateGibEntity("obj_vj_gib", "models/vj_parr/par1/gibs/hgib1.mdl", {CollisionDecal = (self.VJ_PARR2_NPC and "VJ_PARR2_Blood_Red") or "VJ_PARR1_Blood_Red", CollideSound = gibsCollideSd, Pos = self:LocalToWorld(Vector(0, 0, 40))})
    self:CreateGibEntity("obj_vj_gib", "models/vj_parr/par1/gibs/hgib2.mdl", {CollisionDecal = (self.VJ_PARR2_NPC and "VJ_PARR2_Blood_Red") or "VJ_PARR1_Blood_Red", CollideSound = gibsCollideSd, Pos = self:LocalToWorld(Vector(0, 1, 40))})
    self:CreateGibEntity("obj_vj_gib", "models/vj_parr/par1/gibs/hgib3.mdl", {CollisionDecal = (self.VJ_PARR2_NPC and "VJ_PARR2_Blood_Red") or "VJ_PARR1_Blood_Red", CollideSound = gibsCollideSd, Pos = self:LocalToWorld(Vector(1, 0, 40))})
    self:CreateGibEntity("obj_vj_gib", "models/vj_parr/par1/gibs/hgib4.mdl", {CollisionDecal = (self.VJ_PARR2_NPC and "VJ_PARR2_Blood_Red") or "VJ_PARR1_Blood_Red", CollideSound = gibsCollideSd, Pos = self:LocalToWorld(Vector(0, 2, 40))})
    self:CreateGibEntity("obj_vj_gib", "models/vj_parr/par1/gibs/hgib5.mdl", {CollisionDecal = (self.VJ_PARR2_NPC and "VJ_PARR2_Blood_Red") or "VJ_PARR1_Blood_Red", CollideSound = gibsCollideSd, Pos = self:LocalToWorld(Vector(2, 0, 40))})
    self:CreateGibEntity("obj_vj_gib", "models/vj_parr/par1/gibs/hgib6.mdl", {CollisionDecal = (self.VJ_PARR2_NPC and "VJ_PARR2_Blood_Red") or "VJ_PARR1_Blood_Red", CollideSound = gibsCollideSd, Pos = self:LocalToWorld(Vector(0, 3, 40))})
    self:PlaySoundSystem("Gib", "vj_parr/par1/shared/bodysplat.wav")
    return true, {AllowSound = false}
end

local gibs = {"models/vj_parr/par1/gibs/hgib1.mdl", "models/vj_parr/par1/gibs/hgib2.mdl", "models/vj_parr/par1/gibs/hgib3.mdl", "models/vj_parr/par1/gibs/hgib4.mdl", "models/vj_parr/par1/gibs/hgib5.mdl", "models/vj_parr/par1/gibs/hgib6.mdl"}
--
function ENT:OnCreateDeathCorpse(dmginfo, hitgroup, corpse)
    -- Allow player to pick up ammo
    /*corpse.Soldier_AmmoType = self.Soldier_AmmoType
    function corpse:AcceptInput(key, activator, caller, data)
        if self.Soldier_PickedUpAmmo then return end
        if key == "Use" and self.Soldier_AmmoType and !self.Soldier_PickedUpAmmo then
            self.Soldier_PickedUpAmmo = true
            self:EmitSound("vj_parr/par1/shared/ammopickup" .. math_random(1, 2) .. ".wav", 75, 100)
            activator:GiveAmmo(15, self.Soldier_AmmoType)
            //activator:PrintMessage(HUD_PRINTTALK, "Picked up ammo.")
        end
    end*/
    VJ.HLR_ApplyCorpseSystem(self, corpse, gibs, {CollisionSound = gibsCollideSd, ExpSound = "vj_parr/par1/shared/bodysplat.wav", SplatDecal = "VJ_PARR1_Blood_Red_Large"})
end

function ENT:OnFootstepSound(moveType, sdFile)
    if !self:OnGround() then return end
    local watLevel = self:WaterLevel()
    if watLevel > 0 and watLevel < 3 then
        VJ.EmitSound(self, "vj_parr/par1/shared/npc_slosh" .. math_random(1, 2) .. ".wav", self.FootstepSoundLevel, self:GetSoundPitch(self.FootstepSoundPitch))
    end
end

function ENT:CustomOnRemove()
    -- Remove the PKM Emplacement but NOT when the gunner is killed
    if !self.Dead then
        local owner = self:GetOwner()
        if IsValid(owner) then
            owner:Remove()
        end
    end
end