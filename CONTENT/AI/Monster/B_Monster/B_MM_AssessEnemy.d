// **************************************************
// B_MM_AssessEnemy
// ----------------
// Monster nehmen andere Monster und Humans NUR wahr, 
// wenn sie ATT_HOSTILE gesetzt haben
// (oder wenn sie oder ein Freund getroffen werden)
// Beutetiere nehmen Jäger über PERC_ASSESSWARN wahr
// --------------------------------------------------
// Orcs greifen direkt an
// **************************************************

func int C_MM_OrcAtCastleEntrance(var C_NPC slf)
{
	if (CurrentLevel != OLDWORLD_ZEN)
	|| (slf.guild != GIL_ORC)
	{
		return FALSE;
	};

	var int distance;
	distance = Npc_GetDistToWP(slf, "OC_ORCTARAN_FREE");
	return ((distance >= 0) && (distance <= 500));
};

func int C_MM_CanEngage(var C_NPC slf, var C_NPC target)
{
	if (!C_MM_CanReachTarget(slf, target))
	{
		return FALSE;
	};

	if (C_MM_IsPartyAlly(slf, target))
	|| (slf.aivar[AIV_NoFightParker] == TRUE)
	|| (target.aivar[AIV_NoFightParker] == TRUE)
	|| ((slf.aivar[AIV_EnemyOverride] == TRUE) && (target.guild < GIL_SEPERATOR_HUM))
	|| (C_MM_OrcAtCastleEntrance(slf))
	|| (Hlp_GetInstanceID(target) == Hlp_GetInstanceID(PC_Levelinspektor))
	{
		return FALSE;
	};

	// Passive perceptions use guild attitude while the hero is transformed.
	if (Npc_IsPlayer(target))
	&& (target.guild > GIL_SEPERATOR_HUM)
	&& (Wld_GetGuildAttitude(slf.guild, target.guild) != ATT_HOSTILE)
	{
		return FALSE;
	};

	// Keep the Magic Golem out of Lares' escort fight.
	if (Hlp_GetInstanceID(target) == Hlp_GetInstanceID(SLD_449_Lares))
	&& (Hlp_GetInstanceID(slf) == Hlp_GetInstanceID(MagicGolem))
	{
		return FALSE;
	};

	return TRUE;
};

func int C_MM_OrcToleratesUluMulu(var C_NPC slf, var C_NPC target)
{
	if (slf.guild != GIL_ORC)
	|| (!Npc_IsPlayer(target))
	{
		return FALSE;
	};

	var C_ITEM weapon;
	weapon = Npc_GetReadiedWeapon(target);
	if (Hlp_IsValidItem(weapon))
	&& (Hlp_IsItem(weapon, ITMW_REVIVED_ORC_ULUMULU))
	{
		return TRUE;
	};

	weapon = Npc_GetEquippedMeleeWeapon(target);
	return (Hlp_IsValidItem(weapon) && Hlp_IsItem(weapon, ITMW_REVIVED_ORC_ULUMULU));
};

func int C_MM_CanHuntTarget(var C_NPC slf, var C_NPC target)
{
	if (!C_MM_CanEngage(slf, target))
	{
		return FALSE;
	};

	return (C_PredatorFoundPrey(slf, target) && (Npc_GetDistToNpc(slf, target) <= slf.senses_range));
};

func int B_MM_HuntTryAttack(var C_NPC slf, var C_NPC target)
{
	// The caller has validated the stored prey.
	if (Npc_GetDistToNpc(slf, target) > FIGHT_DIST_MONSTER_ATTACKRANGE)
	|| (!Npc_CanSeeNpcFreeLOS(slf, target))
	{
		return FALSE;
	};

	Npc_ClearAIQueue(slf);
	Npc_SetTarget(slf, target);
	B_ClearPerceptions(slf);
	AI_StartState(slf, ZS_MM_Attack, 0, "");
	return TRUE;
};

func void B_MM_AssessEnemy ()
{
	// EXIT IF...

	// ------- Drache greift nicht an, wenn SC LaberAmulett hat ------
	if (self.guild == GIL_DRAGON)
	&& (Npc_HasItems (hero, ITAM_REVIVED_INNOSEYE) >= 1)
	{
		return;
	};

	// Perception can end a queued approach, but it must use the prey already being hunted.
	if (Npc_IsInState(self, ZS_MM_Hunt))
	{
		var int hasPrey;
		hasPrey = Npc_GetTarget(self);
		if (!hasPrey)
		|| (!C_MM_CanHuntTarget(self, other))
		|| (Npc_GetStateTime(self) > self.aivar[AIV_MM_FollowTime])
		{
			Npc_ClearAIQueue(self);
			return;
		};

		B_MM_HuntTryAttack(self, other);
		return;
	};

	if (!C_MM_CanEngage(self, other))
	{
		return;
	};

	// ------ Monster können nach HINTEN nicht so weit riechen ------
	// --------------------------------------------------------------
	// ------ wenn ich weit riechen kann ------
	if (self.senses_range > PERC_DIST_MONSTER_ACTIVE_MAX)
	{
		// ------ und Feind weit weg ist ------
		if (Npc_GetDistToNpc (self, other) > PERC_DIST_MONSTER_ACTIVE_MAX)
		{
			// ------ und Feind hinter mir ist ------
			if (!Npc_CanSeeNpc(self, other))
			{
				return;
			};
		};
	};
			
	// ------ wenn man sich an mich anschleichen kann ------
	if (self.guild == GIL_ORC)
	|| (self.guild == GIL_FRIENDLY_ORC)
	{
		// ------ und Feind schleicht ------
		if (C_BodyStateContains (other, BS_SNEAK))
		|| (C_BodyStateContains (other, BS_STAND))
		{
			// ------ und Feind hinter mir ist ------
			if (!Npc_CanSeeNpc(self, other))
			{
				return;
			};
		};
	};

	// ------ other hinter Wand ------
	if (!Npc_CanSeeNpcFreeLOS(self,other))
	{
		return;
	};

	if (C_MM_OrcToleratesUluMulu(self, other))
	{
		AI_TurnToNpc(self, other);
		AI_LookAtNpc(self, other);
		return;
	};

	// ------ Ich bin ein SUMMONED Monster ------
	if (self.aivar[AIV_PARTYMEMBER] == TRUE)
	{
		// ------ sonst Enemy IMMER angreifen ------
		Npc_ClearAIQueue	(self);
		Npc_SetTarget		(self, other);
		B_ClearPerceptions	(self);
		AI_StartState 		(self, ZS_MM_Attack, 0, "");
		return;
	};
	
	// A feeding monster drives off nearby intruders, even if it normally attacks on sight.
	var int isFeeding;
	isFeeding = Npc_IsInState(self, ZS_MM_EatBody);
	if (isFeeding)
	&& (Npc_GetDistToNpc(self, other) > FIGHT_DIST_MONSTER_ATTACKRANGE)
	{
		return;
	};

	if (isFeeding || (self.aivar[AIV_MM_ThreatenBeforeAttack] == FALSE))
	{
		Npc_ClearAIQueue(self);
		Npc_SetTarget(self, other);
		B_ClearPerceptions(self);
		AI_StartState(self, ZS_MM_Attack, 0, "");
		return;
	};

	// ------ Jäger greift Beute immer direkt an ------
	if (C_PredatorFoundPrey(self, other)) 	
	{
		Npc_ClearAIQueue	(self);
		Npc_SetTarget 		(self,other);
		B_ClearPerceptions	(self);
		AI_StartState 		(self, ZS_MM_Hunt, 0, "");
		return;
	};
	
	// ------ Beute flieht vor Jäger (wenn in Droh-Reichweite (Abfrage s.o.) ------
	if (C_PredatorFoundPrey(other, self))
	{
		if (!Npc_IsInState (other, ZS_MM_Hunt))
		&& (Npc_GetDistToNpc (self, other) <= FIGHT_DIST_MONSTER_FLEE)
		{
			Npc_ClearAIQueue	(self);
			Npc_SetTarget 		(self,other);
			B_ClearPerceptions	(self);
			AI_StartState 		(self, ZS_MM_Flee, 0, "");
			return;
		}
		else
		{
			return;
		};
	};
	

	// FUNC

	// ------ Feind bedrohen & wenn zu nah: angeifen ------
	Npc_ClearAIQueue	(self);
	Npc_SetTarget		(self, other);
	B_ClearPerceptions	(self);
	AI_StartState 		(self, ZS_MM_ThreatenEnemy, 0, "");
	return;
};
