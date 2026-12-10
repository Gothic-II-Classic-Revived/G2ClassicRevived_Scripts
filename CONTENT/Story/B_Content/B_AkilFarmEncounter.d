func int C_AkilMercenariesRemain ()
{
	if (!Npc_IsDead (Alvares))
	|| (!Npc_IsDead (Engardo))
	{
		return TRUE;
	};
	return FALSE;
};

func void B_StartAkilFarmQuest ()
{
	if (TOPIC_END_AkilsSLDStillthere == TRUE)
	{
		return;
	};

	Log_CreateTopic (TOPIC_AkilsSLDStillthere, LOG_MISSION);
	Log_SetTopicStatus (TOPIC_AkilsSLDStillthere, LOG_RUNNING);
	if (Akils_SLDStillthere == FALSE)
	{
		Akils_SLDStillthere = TRUE;
		B_LogEntry (TOPIC_AkilsSLDStillthere, "Akil's farm is threatened by mercenaries.");
	};
};

func void B_AttackAtAkilsFarm (var C_NPC attacker, var C_NPC ally)
{
	AI_StopProcessInfos (attacker);
	B_Attack (attacker, hero, AR_SuddenEnemyInferno, 1);

	if (Hlp_IsValidNpc (ally))
	{
		if (!C_NpcIsDown (ally))
		&& (!Npc_IsInState (ally, ZS_Attack))
		{
			B_Attack (ally, hero, AR_SuddenEnemyInferno, 1);
		};
	};
};
