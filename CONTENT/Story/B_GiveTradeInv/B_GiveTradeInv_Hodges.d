var int Hodges_ItemsGiven_Chapter_1;

func void B_GiveTradeInv_Hodges (var C_NPC slf)
{
	if ((Kapitel >= 1)
	&& (Hodges_ItemsGiven_Chapter_1 == FALSE))
	{
		// Older saves can still have weapons from the NPC's initial inventory.
		if ((Npc_HasItems (slf, ITMW_REVIVED_1H_SICKLE_01) == 0)
		&& (Npc_HasItems (slf, ITMW_REVIVED_1H_AXE_01) == 0)
		&& (Npc_HasItems (slf, ITMW_REVIVED_1H_SLEDGEHAMMER_01) == 0)
		&& (Npc_HasItems (slf, ITMW_REVIVED_1H_AXE_OLD_01) == 0)
		&& (Npc_HasItems (slf, ITMW_REVIVED_1H_SWORD_01) == 0)
		&& (Npc_HasItems (slf, ITMW_REVIVED_1H_SWORD_LONG_01) == 0))
		{
			CreateInvItems (slf, ITMW_REVIVED_1H_SICKLE_01, 1);
			CreateInvItems (slf, ITMW_REVIVED_1H_AXE_01, 1);
			CreateInvItems (slf, ITMW_REVIVED_1H_SLEDGEHAMMER_01, 1);
			CreateInvItems (slf, ITMW_REVIVED_1H_AXE_OLD_01, 1);
			CreateInvItems (slf, ITMW_REVIVED_1H_SWORD_01, 1);
			CreateInvItems (slf, ITMW_REVIVED_1H_SWORD_LONG_01, 1);
		};

		Hodges_ItemsGiven_Chapter_1 = TRUE;
	};
};
