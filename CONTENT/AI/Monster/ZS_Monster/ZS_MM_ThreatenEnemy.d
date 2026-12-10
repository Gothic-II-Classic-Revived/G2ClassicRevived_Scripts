// **************************************************************
// ZS_MM_ThreatenEnemy
// -------------------
// geht davon aus, daß Feind INNERHALB der DrohRange
// Monster bedrohen Feind n Sekunden (einstellbar)
// dann greifen sie an, es sei denn der Feind hat sich verkrümelt
// **************************************************************

func void ZS_MM_ThreatenEnemy ()
{
	var int hasTarget;
	hasTarget = Npc_GetTarget(self);
	if (!hasTarget || !C_MM_CanEngage(self, other))
	{
		return;
	};

	Npc_SetPercTime 	(self, 2);
	Npc_PercEnable 		(self, PERC_ASSESSBODY, 		B_MM_AssessBody);
		
	Npc_PercEnable		(self, PERC_ASSESSMAGIC,		B_AssessMagic); 			//selbe Rkt wie Humans
	Npc_PercEnable		(self, PERC_ASSESSDAMAGE,		B_MM_AssessDamage); 		
	Npc_PercEnable		(self, PERC_ASSESSOTHERSDAMAGE, B_MM_AssessOthersDamage);
	Npc_PercEnable		(self, PERC_ASSESSMURDER, 		B_MM_AssessOthersDamage); 

	AI_StandUp 		(self); 
	
	// ------ Warn senden ------
	Npc_SendPassivePerc	(self, PERC_ASSESSWARN, other, self); // Opfer, Täter - ruft PACKHUNTER der selben Gilde herbei --> drohen dann mit
};

func int ZS_MM_ThreatenEnemy_loop()
{
	// Refresh the pinned target because perceptions also write to other.
	var int hasTarget;
	hasTarget = Npc_GetTarget(self);
	if (!hasTarget || !C_MM_CanEngage(self, other))
	{
		Npc_ClearAIQueue(self);
		return LOOP_END;
	};

	var int distance;
	distance = Npc_GetDistToNpc(self, other);
	if (distance > PERC_DIST_MONSTER_ACTIVE_MAX)
	|| (!Npc_CanSeeNpcFreeLOS(self, other))
	{
		Npc_ClearAIQueue(self);
		return LOOP_END;
	};

	// Give cautious prey more time to warn and pack predators less.
	var int threatenTime;
	threatenTime = MONSTER_THREATEN_TIME;
	if (self.guild == GIL_SCAVENGER)
	{
		threatenTime = 5;
	}
	else if ((self.guild == GIL_WOLF) && (self.aivar[AIV_MM_REAL_ID] != ID_Keiler))
	|| (self.guild == GIL_SNAPPER)
	{
		threatenTime = 3;
	};

	// Attack immediately in close range or when the warning expires.
	if (distance <= FIGHT_DIST_MONSTER_ATTACKRANGE)
	|| (Npc_GetStateTime(self) >= threatenTime)
	{
		Npc_ClearAIQueue(self);
		Npc_SetTarget(self, other);
		AI_StartState(self, ZS_MM_Attack, 0, "");
		return LOOP_END;
	};

	// LOOP FUNC
	
	AI_TurnToNpc 	(self,other);			
	AI_PlayAni		(self, "T_WARN");
	
	return LOOP_CONTINUE;
};	

func void ZS_MM_ThreatenEnemy_end()
{ 
};
