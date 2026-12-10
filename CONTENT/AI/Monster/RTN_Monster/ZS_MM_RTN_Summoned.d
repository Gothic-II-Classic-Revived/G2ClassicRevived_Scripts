// ******************
// ZS_MM_Rtn_Summoned
// ******************

func int B_MM_UpdateSummonTime(var C_NPC slf)
{
	// Zero means the save has no previous sample.
	var int stateTime;
	stateTime = Npc_GetStateTime(slf) + 1;
	if (slf.aivar[AIV_SummonStateTime] > 0)
	&& (stateTime >= slf.aivar[AIV_SummonStateTime])
	{
		slf.aivar[AIV_SummonTime] += stateTime - slf.aivar[AIV_SummonStateTime];
	};
	slf.aivar[AIV_SummonStateTime] = stateTime;
	if (slf.aivar[AIV_SummonTime] < MONSTER_SUMMON_TIME)
	{
		return FALSE;
	};

	Npc_ClearAIQueue(slf);
	Npc_ChangeAttribute(slf, ATR_HITPOINTS, -slf.attribute[ATR_HITPOINTS_MAX]);
	return TRUE;
};

func void B_SummonedAssessTalk()
{
	Npc_ChangeAttribute (self, ATR_HITPOINTS, -self.attribute[ATR_HITPOINTS_MAX]);
};

func void ZS_MM_Rtn_Summoned ()
{
	Npc_SetPercTime	(self,	1);
	Npc_PercEnable	(self,	PERC_ASSESSPLAYER,		B_MM_AssessPlayer);
	Npc_PercEnable	(self,	PERC_ASSESSENEMY,		B_MM_AssessEnemy);
	
	Npc_PercEnable	(self,	PERC_ASSESSMAGIC,  		B_AssessMagic);
	Npc_PercEnable	(self,	PERC_ASSESSDAMAGE,		B_MM_AssessDamage);
	Npc_PercEnable	(self,  PERC_ASSESSFIGHTSOUND, 	B_MM_AssessOthersDamage);
	
	if (Hlp_GetInstanceID(self) == Hlp_GetInstanceID(Wisp_Detector))
	{
		Npc_PercEnable 	(self,	PERC_ASSESSTALK, 	B_AssessTalk);
	}
	else
	{
		Npc_PercEnable 	(self,	PERC_ASSESSTALK, 	B_SummonedAssessTalk);
	};

	// FUNC
	
	B_SetAttitude (self, ATT_FRIENDLY);
	self.aivar[AIV_PARTYMEMBER] = TRUE;
	self.aivar[AIV_SummonStateTime] = 1;

	AI_StandUp (self);
	AI_SetWalkmode	(self, NPC_RUN);
};

func int ZS_MM_Rtn_Summoned_Loop()
{
	// ------ beim Spieler bleiben ------
	B_MM_WispDetect ();
	if (B_MM_UpdateSummonTime(self))
	{
		return LOOP_END;
	};

	if (Npc_GetDistToNpc (self, hero) > 500)
	{
		AI_GotoNpc (self, hero);
	}
	else //<= 500
	{
		if (Npc_GetStateTime(self) >= 1)
		{
			// ------ zum Spieler drehen ------
			if (!Npc_CanSeeNpc(self, hero))
			{
				AI_TurnToNpc (self, hero);
			};
			
			Npc_SetStateTime (self, 0);
			self.aivar[AIV_SummonStateTime] = 1;
		};
	};
	
	self.wp = Npc_GetNearestWP (self);
	return LOOP_CONTINUE;
};

func void ZS_MM_Rtn_Summoned_End()
{

};

			/*// ------ MANA - Entzug ------			
			if (self.aivar[AIV_MM_REAL_ID] == ID_SUMMONED_GOBBO_SKELETON)
			{					
				Npc_ChangeAttribute (hero, ATR_MANA, -1);
			};
			
			if (self.aivar[AIV_MM_REAL_ID] == ID_SUMMONED_WOLF)
			{					
				Npc_ChangeAttribute (hero, ATR_MANA, -2);
			};
			
			if (self.aivar[AIV_MM_REAL_ID] == ID_SUMMONED_SKELETON)
			{					
				Npc_ChangeAttribute (hero, ATR_MANA, -3);
			};
			
			if (self.aivar[AIV_MM_REAL_ID] == ID_SUMMONED_GOLEM)
			{					
				Npc_ChangeAttribute (hero, ATR_MANA, -4);
			};
			
			if (self.aivar[AIV_MM_REAL_ID] == ID_SUMMONED_DEMON)
			{					
				Npc_ChangeAttribute (hero, ATR_MANA, -5);
			};
			
			if (hero.attribute[ATR_MANA] <= 0)
			{
				if (self.aivar[AIV_MM_REAL_ID] == ID_SUMMONED_DEMON)
				{
					B_SetAttitude (self, ATT_HOSTILE);
				}
				else
				{
					Npc_ChangeAttribute (self, ATR_HITPOINTS, -self.attribute[ATR_HITPOINTS_MAX]);
				};
			};*/
