var int Zuris_ItemsGiven_Chapter_1;
var int Zuris_ItemsGiven_Chapter_2;
var int Zuris_ItemsGiven_Chapter_3;
var int Zuris_ItemsGiven_Chapter_4;
var int Zuris_ItemsGiven_Chapter_5;

FUNC VOID B_GiveTradeInv_Zuris (var C_NPC slf)
{
	if ((Kapitel >= 1)
	&& (Zuris_ItemsGiven_Chapter_1 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 100);

		CreateInvItems (slf, ITPO_REVIVED_HEALTH_01, 10);
		CreateInvItems (slf, ITPO_REVIVED_HEALTH_02, 2);
		CreateInvItems (slf, ITPO_REVIVED_MANA_01, 10);
		CreateInvItems (slf, ITPO_REVIVED_MANA_02, 2);

		CreateInvItems (slf, ItMi_ApfelTabak, 5);

		CreateInvItems (slf, ItPo_Health_Addon_04, 2);
		CreateInvItems (slf, ItPo_Mana_Addon_04, 2);
		CreateInvItems (slf, ItWr_Astronomy_Mis, 1);

		Zuris_ItemsGiven_Chapter_1 = TRUE;
	};
	if ((Kapitel >= 2)
	&& (Zuris_ItemsGiven_Chapter_2 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 200);

		CreateInvItems (slf, ITPO_REVIVED_HEALTH_01, 15);
		CreateInvItems (slf, ITPO_REVIVED_HEALTH_02, 3);
		CreateInvItems (slf, ITPO_REVIVED_MANA_01, 15);
		CreateInvItems (slf, ITPO_REVIVED_MANA_02, 3);

		CreateInvItems (slf, ITPO_REVIVED_SPEED_01, 2);

		CreateInvItems (slf, ItMi_ApfelTabak, 5);

		CreateInvItems (slf, ItPo_Health_Addon_04, 2);
		CreateInvItems (slf, ItPo_Mana_Addon_04, 2);

		Zuris_ItemsGiven_Chapter_2 = TRUE;
	};
	if ((Kapitel >= 3)
	&& (Zuris_ItemsGiven_Chapter_3 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 300);

		CreateInvItems (slf, ITPO_REVIVED_HEALTH_01, 25);
		CreateInvItems (slf, ITPO_REVIVED_HEALTH_02, 15);
		CreateInvItems (slf, ITPO_REVIVED_MANA_01, 25);
		CreateInvItems (slf, ITPO_REVIVED_MANA_02, 6);

		CreateInvItems (slf, ItPo_Health_Addon_04, 2);
		CreateInvItems (slf, ItPo_Mana_Addon_04, 2);
		CreateInvItems (slf, ITPO_REVIVED_BOOST_HEALTH_02, 1);
		CreateInvItems (slf, ITPO_REVIVED_BOOST_MANA_02, 1);
		CreateInvItems (slf, ITPO_REVIVED_SPEED_01, 2);

		CreateInvItems (slf, ItMi_ApfelTabak, 5);

		Zuris_ItemsGiven_Chapter_3 = TRUE;
	};
	if ((Kapitel >= 4)
	&& (Zuris_ItemsGiven_Chapter_4 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 400);

		CreateInvItems (slf, ITPO_REVIVED_HEALTH_02, 20);
		CreateInvItems (slf, ITPO_REVIVED_HEALTH_03, 10);
		CreateInvItems (slf, ITPO_REVIVED_MANA_02, 15);
		CreateInvItems (slf, ITPO_REVIVED_MANA_03, 4);
		
		CreateInvItems (slf, ItPo_Health_Addon_04, 3);
		CreateInvItems (slf, ItPo_Mana_Addon_04, 3);
		CreateInvItems (slf, ITPO_REVIVED_BOOST_MASTER_01, 1);
		CreateInvItems (slf, ITPO_REVIVED_SPEED_02, 3);

		CreateInvItems (slf, ItMi_ApfelTabak, 5);

		CreateInvItems (slf, ITPO_REVIVED_MANA_01, 35);
		CreateInvItems (slf, ITPO_REVIVED_HEALTH_01, 35);
		CreateInvItems (slf, ITPO_REVIVED_SPEED_01, 1);

		Zuris_ItemsGiven_Chapter_4 = TRUE;
	};
	if ((Kapitel >= 5)
	&& (Zuris_ItemsGiven_Chapter_5 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 500);

		CreateInvItems (slf, ITPO_REVIVED_HEALTH_02, 30);
		CreateInvItems (slf, ITPO_REVIVED_HEALTH_03, 20);
		CreateInvItems (slf, ITPO_REVIVED_MANA_02, 35);
		CreateInvItems (slf, ITPO_REVIVED_MANA_03, 15);
		
		CreateInvItems (slf, ItPo_Health_Addon_04, 5);
		CreateInvItems (slf, ItPo_Mana_Addon_04, 5);
		CreateInvItems (slf, ITPO_REVIVED_BOOST_MASTER_03, 1);
		CreateInvItems (slf, ITPO_REVIVED_SPEED_03, 3);
		
		CreateInvItems (slf, ItMi_ApfelTabak, 5);

		CreateInvItems (slf, ITPO_REVIVED_MANA_01, 55);
		CreateInvItems (slf, ITPO_REVIVED_HEALTH_01, 55);
		CreateInvItems (slf, ITPO_REVIVED_SPEED_01, 1);

		Zuris_ItemsGiven_Chapter_5 = TRUE;
	};
};
