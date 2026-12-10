// ***************
// B_MM_AssessBody
// ***************

func void B_MM_AssessBody()
{
	// EXIT IF...
	
	// ------ wenn ich ein ORC bin ------
	if (self.guild > GIL_SEPERATOR_ORC)
	{
		return;
	};
	
	if ((self.aivar[AIV_MM_PRIORITY] == PRIO_ATTACK) || !C_WantToEat(self, other))
	{
		return;
	};

	var int height;
	height = Npc_GetHeightToNpc(self, other);
	if ((height < -PERC_DIST_HEIGHT) || (height > PERC_DIST_HEIGHT))
	{
		return;
	};

	// Keep the perceived corpse in other while checking the last opponent.
	if (Npc_IsInState(self, ZS_MM_Attack))
	{
		var C_NPC opponent;
		opponent = Hlp_GetNpc(self.aivar[AIV_LASTTARGET]);
		if (Hlp_IsValidNpc(opponent))
		{
			if (!C_NpcIsDown(opponent))
			&& (Npc_GetDistToNpc(opponent, other) <= FIGHT_DIST_MONSTER_ATTACKRANGE)
			{
				return;
			};
		};
	};

	Npc_ClearAIQueue(self);
	B_ClearPerceptions(self);
	AI_StartState(self, ZS_MM_EatBody, 0, "");
};
