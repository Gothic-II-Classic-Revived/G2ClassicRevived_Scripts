// ******************************************************
// B_MM_AssessWarn
// ---------------
// Gründe, warum Monster warns senden/empfangen:
// a) Beute warnt Jäger, damit er in ZS_Attack das Opfer wechseln kann
// b) Rudeltiere (FRIENDLY zueinander) reagieren auf warn
// ******************************************************

func void B_MM_ConsiderPreyWarning(var C_NPC prey)
{
	// Predators already defending themselves keep their opponent.
	if (self.guild > GIL_SEPERATOR_ORC)
	|| (prey.guild < GIL_SEPERATOR_HUM)
	|| (self.aivar[AIV_MM_PRIORITY] != PRIO_EAT)
	|| (!C_MM_CanEngage(self, prey))
	{
		return;
	};
	if (!C_PredatorFoundPrey(self, prey))
	|| (Npc_GetDistToNpc(self, prey) > self.senses_range)
	|| (!Npc_CanSeeNpcFreeLOS(self, prey))
	{
		return;
	};

	// Repeated warnings from the same prey must not interrupt its pursuer.
	var int hasTarget;
	hasTarget = Npc_GetTarget(self);
	if (hasTarget && C_MM_CanReachTarget(self, other))
	{
		if (C_PredatorFoundPrey(self, other))
		&& (Npc_GetDistToNpc(self, prey) >= Npc_GetDistToNpc(self, other))
		{
			return;
		};
	};

	Npc_ClearAIQueue(self);
	Npc_SetTarget(self, prey);
	Npc_GetTarget(self);
	self.aivar[AIV_LASTTARGET] = Hlp_GetInstanceID(prey);
	self.aivar[AIV_HitByOtherNpc] = 0;
	B_MM_ResetPursuit(self);
};

func void B_MM_AssessWarn ()
{
	if (!Hlp_IsValidNpc(other))
	{
		return;
	};
	var int height;
	height = Npc_GetHeightToNpc(self, other);
	if (C_NpcIsDown(other) || (height > PERC_DIST_HEIGHT) || (height < -PERC_DIST_HEIGHT))
	{
		return;
	};

	if (Npc_IsInState(self, ZS_MM_Attack))
	{
		B_MM_ConsiderPreyWarning(other);
		return;
	};

	if (!C_MM_CanEngage(self, victim))
	{
		return;
	};

	if (Wld_GetGuildAttitude(self.guild, victim.guild) == ATT_FRIENDLY)
	{
		return;
	};

	if (self.guild > GIL_SEPERATOR_ORC)
	{
		if (Wld_GetGuildAttitude(self.guild, other.guild) != ATT_FRIENDLY)
		|| (C_MM_OrcToleratesUluMulu(self, victim))
		{
			return;
		};
	}
	else
	{
		if (self.guild != other.guild)
		|| (self.aivar[AIV_MM_Packhunter] != TRUE)
		|| (!C_MM_CanAssistAlly(self, other))
		{
			return;
		};

		if (Npc_IsInState(other, ZS_MM_ThreatenEnemy))
		{
			// Rally on the packmate before ordinary enemy perception takes over.
			if (Npc_CanSeeNpcFreeLOS(self, other))
			{
				AI_SetWalkmode(self, NPC_RUN);
				AI_GotoNpc(self, other);
			};
			return;
		};

		if (!Npc_IsInState(other, ZS_MM_Attack))
		{
			return;
		};
	};

	if (Npc_GetDistToNpc(self, victim) > self.senses_range)
	|| (!Npc_CanSeeNpcFreeLOS(self, victim))
	{
		return;
	};

	Npc_ClearAIQueue(self);
	Npc_SetTarget(self, victim);
	B_ClearPerceptions(self);
	AI_StartState(self, ZS_MM_Attack, 0, "");
};
