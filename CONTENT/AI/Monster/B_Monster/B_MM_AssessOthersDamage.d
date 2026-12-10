// ****************************************************
// B_MM_AssessOthersDamage
// -----------------------
// wird auch von beschworenen Monstern benutzt,
// die die Atitüde zum SC auf FRIENDLY gesetzt bekommen
// ****************************************************

func void B_MM_JoinObservedFight(var C_NPC target)
{
	if (!C_MM_CanEngage(self, target))
	{
		return;
	};
	if (Npc_GetDistToNpc(self, target) > self.senses_range)
	|| (!Npc_CanSeeNpcFreeLOS(self, target))
	{
		return;
	};

	Npc_ClearAIQueue(self);
	B_ClearPerceptions(self);
	Npc_SetTarget(self, target);
	AI_StartState(self, ZS_MM_Attack, 0, "");
};

func void B_MM_AssessOthersDamage ()
{
	if (!Hlp_IsValidNpc(other)) || (!Hlp_IsValidNpc(victim))
	{
		return;
	};
	if (Npc_GetDistToNpc(self, victim) > PERC_DIST_INTERMEDIAT)
	&& (Npc_GetDistToNpc(self, other) > PERC_DIST_INTERMEDIAT)
	{
		return;
	};
	if (!Npc_CanSeeNpcFreeLOS(self, victim))
	{
		return;
	};

	// A wolf-form player can still tame a wolf by killing another wolf.
	if (self.guild == GIL_WOLF)
	&& (victim.guild == GIL_WOLF)
	&& (other.guild == GIL_WOLF)
	&& (self.aivar[AIV_MM_REAL_ID] != ID_Keiler)
	&& (victim.aivar[AIV_MM_REAL_ID] != ID_Keiler)
	&& (Npc_IsPlayer(other))
	&& (Npc_IsDead(victim))
	{
		Npc_ClearAIQueue(self);
		B_ClearPerceptions(self);
		self.start_aistate = ZS_MM_Rtn_Summoned;
		AI_StartState(self, ZS_MM_Rtn_Summoned, 0, "");
		return;
	};

	if (self.guild == GIL_STONEGUARDIAN)
	&& (victim.guild == GIL_STONEGUARDIAN)
	&& (self.aivar[AIV_EnemyOverride] == TRUE)
	{
		B_AWAKE_STONEGUARDIAN(self);
	};

	if ((self.aivar[AIV_PARTYMEMBER] == TRUE) && (Npc_IsPlayer(victim)))
	{
		B_MM_JoinObservedFight(other);
	}
	else if ((self.aivar[AIV_PARTYMEMBER] == TRUE) && (Npc_IsPlayer(other)))
	{
		B_MM_JoinObservedFight(victim);
	}
	else if (C_MM_CanAssistAlly(self, victim))
	&& (Wld_GetGuildAttitude(self.guild, other.guild) != ATT_FRIENDLY)
	{
		B_MM_JoinObservedFight(other);
	}
	else if (C_MM_CanAssistAlly(self, other))
	&& (Wld_GetGuildAttitude(self.guild, victim.guild) != ATT_FRIENDLY)
	{
		B_MM_JoinObservedFight(victim);
	};
};
