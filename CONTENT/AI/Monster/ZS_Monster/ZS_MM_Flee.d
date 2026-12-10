func void ZS_MM_Flee()
{
	Npc_PercEnable(self, PERC_ASSESSMAGIC, B_AssessMagic);
	var int hasTarget;
	hasTarget = B_MM_ValidateTarget();
	if ((!hasTarget) || (!Hlp_IsValidNpc(other)))
	{
		return;
	};
	if (C_NpcIsDown(other))
	{
		return;
	};

	self.aivar[AIV_LASTTARGET] = Hlp_GetInstanceID(other);
	self.aivar[AIV_StateTime] = Npc_GetStateTime(self);
	AI_StandUp(self);
	AI_SetWalkmode(self, NPC_RUN);
	Npc_SendPassivePerc(self, PERC_ASSESSWARN, other, self);
	B_MM_DeSynchronize();
};

func int ZS_MM_Flee_Loop()
{
	var int hasTarget;
	hasTarget = Npc_GetTarget(self);
	if ((!hasTarget) || (!Hlp_IsValidNpc(other)))
	{
		Npc_ClearAIQueue(self);
		return LOOP_END;
	};
	if (C_NpcIsDown(other) || (Npc_GetDistToNpc(self, other) >= 2000))
	{
		Npc_ClearAIQueue(self);
		return LOOP_END;
	};

	var int stateTime;
	stateTime = Npc_GetStateTime(self);
	if (stateTime != self.aivar[AIV_StateTime])
	{
		Npc_SendPassivePerc(self, PERC_ASSESSWARN, other, self);
		self.aivar[AIV_StateTime] = stateTime;
	};

	AI_Flee(self);
	return LOOP_CONTINUE;
};

func void ZS_MM_Flee_End()
{
};
