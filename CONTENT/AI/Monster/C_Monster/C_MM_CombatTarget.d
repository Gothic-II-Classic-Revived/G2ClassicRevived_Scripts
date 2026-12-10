func int C_MM_CanReachTarget(var C_NPC slf, var C_NPC target)
{
	if (!Hlp_IsValidNpc(target))
	{
		return FALSE;
	};
	if (C_NpcIsDown(target))
	|| (target.aivar[AIV_INVINCIBLE] == TRUE)
	{
		return FALSE;
	};

	if (slf.aivar[AIV_MM_FollowInWater] == FALSE)
	&& (C_BodyStateContains(target, BS_SWIM) || C_BodyStateContains(target, BS_DIVE))
	{
		return FALSE;
	};

	var int height;
	height = Npc_GetHeightToNpc(slf, target);
	return ((height >= -PERC_DIST_HEIGHT) && (height <= PERC_DIST_HEIGHT));
};

func void B_MM_ResetPursuit(var C_NPC slf)
{
	var int stateTime;
	stateTime = Npc_GetStateTime(slf);
	slf.aivar[AIV_PursuitEnd] = FALSE;
	slf.aivar[AIV_MM_PursuitSince] = stateTime;
	slf.aivar[AIV_StateTime] = stateTime;
	slf.aivar[AIV_Dist] = 0;
};

func int B_MM_ValidateTarget()
{
	// Prefer the exact engine reference. The saved template ID is only a fallback.
	if (Npc_GetTarget(self))
	{
		return TRUE;
	};

	B_ValidateOther();
	return Npc_GetTarget(self);
};

func int C_MM_IsPartyAlly(var C_NPC slf, var C_NPC ally)
{
	return ((slf.aivar[AIV_PARTYMEMBER] == TRUE)
		&& (Npc_IsPlayer(ally) || (ally.npctype == NPCTYPE_FRIEND) || (ally.aivar[AIV_PARTYMEMBER] == TRUE)));
};

func int C_MM_CanAssistAlly(var C_NPC slf, var C_NPC ally)
{
	// Boars share the wolf guild but rally only to other boars.
	if ((slf.guild == GIL_WOLF) && (ally.guild == GIL_WOLF))
	&& ((slf.aivar[AIV_MM_REAL_ID] == ID_Keiler) != (ally.aivar[AIV_MM_REAL_ID] == ID_Keiler))
	{
		return FALSE;
	};
	return (Wld_GetGuildAttitude(slf.guild, ally.guild) == ATT_FRIENDLY);
};
