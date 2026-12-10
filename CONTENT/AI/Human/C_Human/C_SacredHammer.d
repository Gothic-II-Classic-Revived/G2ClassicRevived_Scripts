func int C_IsSacredHammer (var C_ITEM weapon)
{
	if (!Hlp_IsValidItem (weapon))
	{
		return FALSE;
	};
	return (Hlp_IsItem (weapon, ITMW_REVIVED_1H_HAMMER_HOLY)
		|| Hlp_IsItem (weapon, ITMW_REVIVED_2H_HAMMER_HOLY));
};

func int C_GetSacredHammer (var C_NPC holder)
{
	if (Npc_HasItems (holder, ITMW_REVIVED_1H_HAMMER_HOLY) > 0)
	{
		return ITMW_REVIVED_1H_HAMMER_HOLY;
	};
	if (Npc_HasItems (holder, ITMW_REVIVED_2H_HAMMER_HOLY) > 0)
	{
		return ITMW_REVIVED_2H_HAMMER_HOLY;
	};
	return 0;
};

func void B_PlaceSacredHammer ()
{
	if (NOV_Aufnahme == TRUE)
	|| (MiltenNW_GivesMonasteryKey == TRUE)
	|| (MIS_Richter_BringHolyHammer == LOG_SUCCESS)
	|| (C_GetSacredHammer (hero) != 0)
	|| (C_GetSacredHammer (Garwig) != 0)
	{
		return;
	};

	if (hero.HitChance[NPC_TALENT_2H] > hero.HitChance[NPC_TALENT_1H])
	{
		Wld_InsertItem (ITMW_REVIVED_2H_HAMMER_HOLY, "FP_HAMMER");
	}
	else
	{
		Wld_InsertItem (ITMW_REVIVED_1H_HAMMER_HOLY, "FP_HAMMER");
	};
};
