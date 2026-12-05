var int Hero_AcrobaticsLevel; // Rank I is script-only. The native talent flag represents rank II

func int B_GetAcrobaticsLevel(var C_NPC slf)
{
	if (Npc_GetTalentSkill(slf, NPC_TALENT_ACROBAT) == 1)
	{
		return 2;
	};

	if (Npc_IsPlayer(slf))
	{
		return Hero_AcrobaticsLevel;
	};

	return 0;
};

func int B_GetNextAcrobaticsLevel(var C_NPC slf)
{
	var int level;
	level = B_GetAcrobaticsLevel(slf);

	if (Npc_IsPlayer(slf) && (level < 2))
	{
		return level + 1;
	};

	return 0;
};

func string B_GetAcrobaticsLearnText(var int level)
{
	if (level == 1)
	{
		return ConcatStrings(PRINT_LearnAcrobat, " I");
	};

	return ConcatStrings(PRINT_LearnAcrobat, " II");
};

func void B_UpdateAcrobaticsOverlay(var C_NPC slf)
{
	var int level;
	level = B_GetAcrobaticsLevel(slf);

	Mdl_RemoveOverlayMds(slf, "HUMANS_ACROBATIC.MDS");

	if (level == 2)
	{
		Mdl_RemoveOverlayMds(slf, "HUMANS_ACROBATICST1.MDS");
		Mdl_ApplyOverlayMds(slf, "HUMANS_ACROBATICST2.MDS");
	}
	else if (level == 1)
	{
		Mdl_RemoveOverlayMds(slf, "HUMANS_ACROBATICST2.MDS");
		Mdl_ApplyOverlayMds(slf, "HUMANS_ACROBATICST1.MDS");
	}
	else
	{
		Mdl_RemoveOverlayMds(slf, "HUMANS_ACROBATICST1.MDS");
		Mdl_RemoveOverlayMds(slf, "HUMANS_ACROBATICST2.MDS");
	};
};

func void B_SetAcrobaticsLevel(var C_NPC slf, var int level)
{
	if (!Npc_IsPlayer(slf) || (level < 0) || (level > 2))
	{
		return;
	};

	var int nativeLevel;
	nativeLevel = 0;
	Hero_AcrobaticsLevel = 0;

	if (level == 1)
	{
		Hero_AcrobaticsLevel = 1;
	}
	else if (level == 2)
	{
		Hero_AcrobaticsLevel = 2;
		nativeLevel = 1;
	};

	if (Npc_GetTalentSkill(slf, NPC_TALENT_ACROBAT) != nativeLevel)
	{
		Npc_SetTalentSkill(slf, NPC_TALENT_ACROBAT, nativeLevel);
	};

	B_UpdateAcrobaticsOverlay(slf);
};
