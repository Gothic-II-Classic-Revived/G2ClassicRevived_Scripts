// ********************
// ZS_MM_Attack
// ------------
// für Monster und Orks
// ********************

// A small distance change can come from animation or integer rounding.
const int MM_PURSUIT_MIN_PROGRESS = 50; // centimeters per sample

const int MM_PURSUIT_ATTACK = 0;
const int MM_PURSUIT_WAIT = 1;
const int MM_PURSUIT_END = 2;

func int C_MM_UsesCombatEquipment(var C_NPC slf)
{
	return (C_NpcIsMonsterMage(slf)
		|| (slf.guild == GIL_SKELETON)
		|| (slf.guild == GIL_SUMMONED_SKELETON)
		|| (slf.guild > GIL_SEPERATOR_ORC)
		|| ((slf.guild == GIL_FANATIC) && (Hlp_GetInstanceID(slf) == Hlp_GetInstanceID(Skeleton_Templar))));
};

func void B_MM_AssessSurprise()
{
	// Recheck hostility when the player changes shape during combat.
	if (!C_MM_CanEngage(self, other))
	{
		return;
	};

	if (Npc_IsPlayer(other))
	&& (Wld_GetGuildAttitude(self.guild, other.guild) == ATT_HOSTILE)
	{
		Npc_ClearAIQueue(self);
		Npc_SetTarget(self, other);
		self.aivar[AIV_LASTTARGET] = Hlp_GetInstanceID(other);
		B_MM_ResetPursuit(self);
	};
};

func void ZS_MM_Attack ()
{												
	Npc_SetPercTime 	(self, 1); 
	
	Npc_PercEnable		(self, PERC_ASSESSBODY			, 	B_MM_AssessBody);	//wenn Monster in Attack leckeren Body wittert
		
	Npc_PercEnable		(self, PERC_ASSESSMAGIC			,  	B_AssessMagic); 			//selbe Rkt wie Humans
	Npc_PercEnable		(self, PERC_ASSESSDAMAGE		,	B_MM_AssessDamage);
	Npc_PercEnable		(self, PERC_ASSESSWARN			, 	B_MM_AssessWarn);
	
	// ------ lokale Wahrnehmung für verwandelten SC ------
	Npc_PercEnable (self, PERC_ASSESSSURPRISE , B_MM_AssessSurprise);

	var int hasTarget;
	hasTarget = B_MM_ValidateTarget();

	B_MM_ResetPursuit(self);
	self.aivar[AIV_SummonStateTime] = 1;
	self.aivar[AIV_HitByOtherNpc] = 0;
	self.aivar[AIV_SelectSpell] = 0;
	self.aivar[AIV_TAPOSITION] = 0;

	if (C_DragonFight_IsValleyDragon(self))
	{
		self.aivar[AIV_DragonSpecialLastSecond] = 0;
	};

	if ((!hasTarget) || (!Hlp_IsValidNpc(other)))
	{
		return;
	};

	if (C_NpcIsDown(other))
	{
		return;
	};

	self.aivar[AIV_LASTTARGET] = Hlp_GetInstanceID(other);

	// EXIT IF...
	
	// ------ Schafe fliehen immer ------
	if (self.guild == GIL_SHEEP)
	{
		Npc_ClearAIQueue 	(self);
		B_ClearPerceptions 	(self);
		Npc_SetTarget		(self, other);
		AI_StartState 		(self, ZS_MM_Flee, 0, "");
		return; 
	};
	
	// FUNC
		
	AI_StandUp		(self);
	AI_SetWalkmode 	(self, NPC_RUN);
	
	// ------ Hilfe anfordern ------
	Npc_SendPassivePerc	(self, PERC_ASSESSWARN,	other, self); //Opfer,Täter	
	
};

func int C_MM_RejectsPlayerForm()
{
	if (self.aivar[AIV_MM_PRIORITY] != PRIO_EAT)
	|| (Npc_WasInState(self, ZS_Berzerk))
	|| (!Npc_IsPlayer(other))
	|| (other.guild <= GIL_SEPERATOR_HUM)
	{
		return FALSE;
	};
	return (Wld_GetGuildAttitude(self.guild, other.guild) != ATT_HOSTILE);
};

func int C_MM_AcquireFightTarget()
{
	// Keep the actual engine target, including when several NPCs use the same template.
	var int hasTarget;
	hasTarget = Npc_GetTarget(self);
	if (hasTarget && Hlp_IsValidNpc(other))
	{
		if ((!C_NpcIsDown(other)) && (!C_MM_RejectsPlayerForm())
			&& ((!C_MM_IsPartyAlly(self, other)) || Npc_WasInState(self, ZS_Berzerk)))
		{
			return TRUE;
		};

		if (self.aivar[AIV_MM_PRIORITY] == PRIO_EAT)
		&& (C_WantToEat(self, other))
		{
			return FALSE; // The end handler can feed on this corpse.
		};
	};

	Npc_ClearAIQueue(self);
	Npc_PerceiveAll(self);
	if (!Npc_GetNextTarget(self))
	{
		return FALSE;
	};
	if (!C_MM_CanEngage(self, other))
	{
		return FALSE;
	};
	if ((Npc_GetDistToNpc(self, other) >= PERC_DIST_INTERMEDIAT) && (!Npc_IsPlayer(other)))
	|| (!Npc_CanSeeNpcFreeLOS(self, other))
	|| (C_MM_OrcToleratesUluMulu(self, other))
	{
		return FALSE;
	};

	B_MM_ResetPursuit(self);
	return TRUE;
};

func int B_MM_UpdatePursuit(var int distance)
{
	var int stateTime;
	stateTime = Npc_GetStateTime(self);
	if (stateTime < self.aivar[AIV_StateTime])
	{
		B_MM_ResetPursuit(self);
	};

	// G2A's warning hold gives a fleeing target time to leave.
	if (stateTime <= self.aivar[AIV_StateTime])
	{
		if (self.aivar[AIV_PursuitEnd] == TRUE)
		{
			return MM_PURSUIT_WAIT;
		};
		return MM_PURSUIT_ATTACK;
	};

	var int closing;
	closing = (distance + MM_PURSUIT_MIN_PROGRESS <= self.aivar[AIV_Dist]);
	self.aivar[AIV_StateTime] = stateTime;
	self.aivar[AIV_Dist] = distance;

	var int visible;
	visible = Npc_CanSeeNpcFreeLOS(self, other);
	var int targetRunning;
	targetRunning = (C_BodyStateContains(other, BS_RUN) || C_BodyStateContains(other, BS_JUMP)
		|| C_BodyStateContains(other, BS_SWIM) || C_BodyStateContains(other, BS_DIVE));

	// Give a path around cover time to work. A target stalled behind a wall does not reset the clock.
	if (closing || (visible && ((distance <= FIGHT_DIST_MONSTER_ATTACKRANGE) || (!targetRunning))))
	{
		self.aivar[AIV_PursuitEnd] = FALSE;
		self.aivar[AIV_MM_PursuitSince] = stateTime;
		return MM_PURSUIT_ATTACK;
	};

	if (self.aivar[AIV_PursuitEnd] == TRUE)
	{
		if (!visible)
		{
			return MM_PURSUIT_END;
		};

		AI_TurnToNpc(self, other);
		return MM_PURSUIT_WAIT;
	};

	if ((stateTime - self.aivar[AIV_MM_PursuitSince]) > self.aivar[AIV_MM_FollowTime])
	{
		Npc_ClearAIQueue(self);
		AI_StandUp(self);
		AI_PlayAni(self, "T_WARN");
		self.aivar[AIV_PursuitEnd] = TRUE;
		return MM_PURSUIT_WAIT;
	};

	return MM_PURSUIT_ATTACK;
};

func int ZS_MM_Attack_Loop ()
{
	if (self.level == 0)
	{
		if (B_MM_UpdateSummonTime(self))
		{
			return LOOP_END;
		};
	};

	if (C_BerzerkAttackExpired(self))
	{
		return LOOP_END;
	};
	// ------ Regeneration ------
	if (self.guild == GIL_DRAGON)
	&& (!C_DragonFight_IsValleyDragon(self))
	{
		self.aivar[AIV_TAPOSITION] += 1;
		if (self.attribute[ATR_HITPOINTS] < self.attribute[ATR_HITPOINTS_MAX])
		&& (self.aivar[AIV_TAPOSITION] >= 2)
		{
			self.attribute[ATR_HITPOINTS] += 1;
			self.aivar[AIV_TAPOSITION] = 0;
		};
	};
		
	//ADDON>
	if (RavenIsDead == TRUE)
	&& (self.guild == GIL_STONEGUARDIAN)
	{	
		B_KillNpc (self);
	};
	//ADDON<
		
	// EXIT LOOP IF...
	
	// ------ HACK: Orks nicht in die Burg ------
	if (C_MM_OrcAtCastleEntrance(self))
	{
		Npc_ClearAIQueue(self);
		AI_StandUp		(self);
		AI_PlayAni		(self, "T_WARN");
		self.aivar[AIV_PursuitEnd] = TRUE;
		return LOOP_END;
	};
	if (self.guild == GIL_SHEEP)
	{
		return LOOP_END;
	};

	if (!C_MM_AcquireFightTarget())
	{
		Npc_ClearAIQueue(self);
		AI_StandUp(self);
		return LOOP_END;
	};

	if (Hlp_GetInstanceID(other) != self.aivar[AIV_LASTTARGET])
	{
		Npc_ClearAIQueue(self);
		B_MM_ResetPursuit(self);
	};
	self.aivar[AIV_LASTTARGET] = Hlp_GetInstanceID(other);

	var int distance;
	distance = Npc_GetDistToNpc(self, other);
	if (distance > FIGHT_DIST_CANCEL)
	{
		Npc_ClearAIQueue(self);
		AI_StandUp(self);
		self.aivar[AIV_PursuitEnd] = TRUE;
		return LOOP_END;
	};

	// A dialogue can end while the original combat target is still present.
	if (other.aivar[AIV_INVINCIBLE] == TRUE)
	{
		Npc_ClearAIQueue(self);
		B_MM_ResetPursuit(self);
		return LOOP_CONTINUE;
	};

	if (!C_MM_CanReachTarget(self, other))
	{
		Npc_ClearAIQueue(self);
		AI_StandUp(self);
		return LOOP_END;
	};

	if (!C_DragonFight_IsValleyDragon(self))
	{
		if (self.aivar[AIV_PursuitEnd] == TRUE) && (distance > self.senses_range)
		{
			return LOOP_END;
		};

		var int pursuit;
		pursuit = B_MM_UpdatePursuit(distance);
		if (pursuit == MM_PURSUIT_END)
		{
			Npc_ClearAIQueue(self);
			AI_StandUp(self);
			return LOOP_END;
		};
		if (pursuit == MM_PURSUIT_WAIT)
		{
			return LOOP_CONTINUE;
		};
	};

	// LOOP FUNC
	
	// ------ Vor Attacke kurz warten (bei Angriff aus Dialog) ------
	if (self.aivar[AIV_WaitBeforeAttack] == 1) //nur einmal
	{
		AI_Wait (self, 0.8);
		self.aivar[AIV_WaitBeforeAttack] = 0;
	};

	// ------ Dragon special attack ------
	if (B_DragonFight_TryScream(self))
	{
		return LOOP_CONTINUE;
	};
	
	// ------ Wenn Max-Entfernung zum WP angegeben ------
	if (self.aivar[AIV_MaxDistToWp] > 0)
	{
		// Pre-existing swarms can have an unset original tactic in saved games.
		if (self.aivar[AIV_OriginalFightTactic] == 0)
		&& ((Hlp_GetInstanceID(self) == Hlp_GetInstanceID(Swarm))
		|| (Hlp_GetInstanceID(self) == Hlp_GetInstanceID(Swarm_Detector)))
		{
			self.aivar[AIV_OriginalFightTactic] = FAI_BLOODFLY;
		};

		if (Npc_GetDistToWP(self, self.wp) > self.aivar[AIV_MaxDistToWp])
		&& (Npc_GetDistToWP(other, self.wp) > self.aivar[AIV_MaxDistToWp])
		{
			self.fight_tactic = FAI_NAILED;
		}
		else //einer von beiden nah genug am self.wp
		{
			self.fight_tactic = self.aivar[AIV_OriginalFightTactic];
		};
	};
	
	// ------ MonsterMage zieht Spruch / Orc zieht Waffe ------
	if (C_MM_UsesCombatEquipment(self))
	{
		B_CreateAmmo	(self);	//ggf. Muni generieren
		Npc_ChangeAttribute	(self, ATR_MANA, ATR_MANA_MAX); //immer volles MANA
		B_SelectWeapon 	(self, other);
	};
	
	// Existing Draconians can still carry the shared Orc tactic from a save.
	if (self.guild == GIL_DRACONIAN)
	&& (self.fight_tactic == FAI_ORC)
	{
		self.fight_tactic = FAI_DRACONIAN;
	};

	// Old saves may still assign the unarmed novices the armed templar's tactic.
	if (self.guild == GIL_FANATIC)
	&& (self.fight_tactic == FAI_HUMAN_STRONG)
	&& ((Hlp_GetInstanceID(self) == Hlp_GetInstanceID(Zombie_Novice01))
	|| (Hlp_GetInstanceID(self) == Hlp_GetInstanceID(Zombie_Novice02))
	|| (Hlp_GetInstanceID(self) == Hlp_GetInstanceID(Zombie_Novice03)))
	{
		self.fight_tactic = FAI_ZOMBIE;
	};

	AI_Attack(self);
	return LOOP_CONTINUE;
};

func void ZS_MM_Attack_End ()
{
	if (Npc_IsDead(self))
	{
		return;
	};

	if (Npc_WasInState(self, ZS_Berzerk))
	{
		if (!Npc_GetTarget(self))
		{
			other = Hlp_GetNpc(self.aivar[AIV_LASTTARGET]);
		};
		B_BerzerkIgnoreIfDown(self, other);
		self.aivar[AIV_BerzerkStateTime] += Npc_GetStateTime(self);
		AI_StartState(self, ZS_Berzerk, 0, "");
		return;
	};

	// ------ MonsterMage steckt Spruch weg / Orc steckt Waffe weg ------
	if (C_MM_UsesCombatEquipment(self))
	{
		AI_RemoveWeapon (self);
	};
			
	// Keep the precise corpse reference; a template ID can refer to any pack member.
	if (!Npc_GetTarget(self))
	{
		return;
	};
	if (self.aivar[AIV_MM_PRIORITY] == PRIO_EAT)
	&& (C_WantToEat(self, other))
	{
		Npc_ClearAIQueue(self);
		AI_StartState 	(self, ZS_MM_EatBody, 0, "");
		return;
	};
};






	
