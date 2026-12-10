// *****************
// B_MM_AssessDamage
// *****************

func void B_MM_ReactToHitInFight(var C_NPC attacker)
{
	var int hasTarget;
	hasTarget = Npc_GetTarget(self);
	if (hasTarget && C_MM_CanReachTarget(self, other))
	{
		// Preserve G2A's grace hit before switching away from a live target.
		if (Hlp_GetInstanceID(attacker) == Hlp_GetInstanceID(other))
		{
			return;
		};
		if (self.aivar[AIV_HitByOtherNpc] != Hlp_GetInstanceID(attacker))
		{
			self.aivar[AIV_HitByOtherNpc] = Hlp_GetInstanceID(attacker);
			return;
		};
	};

	Npc_ClearAIQueue(self);
	Npc_SetTarget(self, attacker);
	Npc_GetTarget(self);
	self.aivar[AIV_HitByOtherNpc] = 0;
	self.aivar[AIV_LASTTARGET] = Hlp_GetInstanceID(attacker);
	B_MM_ResetPursuit(self);
};

func void B_MM_AssessDamage ()
{
	var int validAttacker;
	validAttacker = Hlp_IsValidNpc(other);
	if (validAttacker)
	{
		B_BeliarsWeaponSpecialDamage(other, self);
		REV_PalWeaponUndeadDamage(other, self);
		REV_OrcWeaponCreatureDamage(other, self);
	};

	if (B_DragonFight_AssessDamage(self))
	{
		return;
	};
	if (!validAttacker || Npc_IsDead(self))
	{
		return;
	};

	// EXIT IF
	
	// The trial checks the hammer that actually struck the Magic Golem.
	if (Hlp_GetInstanceID(self) == Hlp_GetInstanceID(MagicGolem))
	{
		var C_ITEM weapon;
		weapon = Npc_GetReadiedWeapon(other);
		if (C_IsSacredHammer(weapon))
		{
			Npc_ChangeAttribute(self, ATR_HITPOINTS, -1000);
			return;
		};
	};

	if (self.guild == GIL_STONEGUARDIAN)
	&& (self.aivar[AIV_EnemyOverride] == TRUE)
	{
		B_AWAKE_STONEGUARDIAN (self);
	};	
	
	// Friendly fire still deals damage, but it does not change a summon's allegiance.
	if (C_MM_IsPartyAlly(self, other))
	{
		return;
	};

	// Skeletons ignore accidental hits from skeleton mages.
	if (self.aivar[AIV_MM_REAL_ID] == ID_SKELETON)
	&& (other.aivar[AIV_MM_REAL_ID] == ID_SKELETON_MAGE)
	{
		return;
	};

	if ((self.aivar[AIV_NoFightParker] == TRUE) || (other.aivar[AIV_NoFightParker] == TRUE)
		|| C_NpcIsDown(other))
	{
		return;
	};

	self.aivar[AIV_MM_PRIORITY] = PRIO_ATTACK;

	// Prey still flees from its attacker.
	if (C_PredatorFoundPrey(other, self))
	{
		Npc_ClearAIQueue(self);
		Npc_SetTarget(self, other);
		B_ClearPerceptions(self);
		AI_StartState(self, ZS_MM_Flee, 0, "");
		return;
	};

	if (!C_MM_CanReachTarget(self, other))
	{
		return;
	};

	if (Npc_IsInState(self, ZS_MM_Attack))
	{
		B_MM_ReactToHitInFight(other);
		return;
	};

	// FUNC
	
	Npc_ClearAIQueue	(self);
	Npc_SetTarget		(self, other);
	B_ClearPerceptions	(self);
	AI_StartState		(self, ZS_MM_Attack, 0, "");
	return;
};

