var int Milten_OW_StockGiven;

func void B_GiveTradeInv_Milten_OW (var C_NPC slf)
{
	if ((Kapitel >= 2)
	&& (Milten_OW_StockGiven == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 150);
		CreateInvItems (slf, ITPO_REVIVED_HEALTH_01, 10);
		CreateInvItems (slf, ITPO_REVIVED_HEALTH_02, 6);
		CreateInvItems (slf, ITPO_REVIVED_HEALTH_03, 3);
		CreateInvItems (slf, ITPO_REVIVED_MANA_01, 12);
		CreateInvItems (slf, ITPO_REVIVED_MANA_02, 6);
		CreateInvItems (slf, ITPO_REVIVED_MANA_03, 3);
		CreateInvItems (slf, ITPO_REVIVED_BOOST_HEALTH_01, 2);
		CreateInvItems (slf, ITPO_REVIVED_BOOST_MANA_01, 2);
		Milten_OW_StockGiven = TRUE;
	};
};
