// A predator stalks its stored prey until it is close enough to attack.

func void ZS_MM_Hunt()
{
	Perception_Set_Monster_Rtn();
	if (!B_MM_ValidateTarget())
	{
		return;
	};
	if (!C_MM_CanHuntTarget(self, other))
	{
		return;
	};

	if (B_MM_HuntTryAttack(self, other))
	{
		return;
	};

	self.aivar[AIV_LASTTARGET] = Hlp_GetInstanceID(other);
	AI_StandUp(self);
	AI_TurnToNpc(self, other);
	AI_SetWalkmode(self, NPC_WALK);
	AI_GotoNpc(self, other);
};

func int ZS_MM_Hunt_Loop()
{
	// The enemy perception can hand off during movement. Also check when it ends.
	if (Npc_GetTarget(self))
	{
		if (C_MM_CanHuntTarget(self, other))
		&& (Npc_GetStateTime(self) <= self.aivar[AIV_MM_FollowTime])
		{
			B_MM_HuntTryAttack(self, other);
			return LOOP_END;
		};
	};

	Npc_ClearAIQueue(self);
	return LOOP_END;
};

func void ZS_MM_Hunt_End()
{
};
