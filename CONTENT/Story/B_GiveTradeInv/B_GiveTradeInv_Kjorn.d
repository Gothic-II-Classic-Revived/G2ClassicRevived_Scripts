var int Kjorn_ItemsGiven_Chapter_4;
var int Kjorn_ItemsGiven_Chapter_5;

FUNC VOID B_GiveTradeInv_Kjorn (var C_NPC slf)
{
	if ((Kapitel >= 4)
	&& (Kjorn_ItemsGiven_Chapter_4 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 400);
		CreateInvItems (slf, ItRw_Arrow, 100);
		CreateInvItems (slf, ItRw_Bolt, 100);
		CreateInvItems (slf, ItKE_Lockpick, 10);

		CreateInvItems (slf, ITFO_REVIVED_WINE, 3);
		CreateInvItems (slf, ItFo_Bacon, 7);
		
		CreateInvItems (slf,ITPO_REVIVED_HEALTH_02,6);
		CreateInvItems (slf,ITPO_REVIVED_HEALTH_03,4);
		CreateInvItems (slf,ITRI_REVIVED_PROT_MAGIC_FIRE, 1); 

		CreateInvItems (slf, ITFO_REVIVED_APPLE_01, 2);
		CreateInvItems (slf, ITFO_REVIVED_WATER, 13);
		CreateInvItems (slf, ITFO_REVIVED_BEER, 10);
		CreateInvItems (slf, ITFO_REVIVED_CHEESE_01, 18);
		CreateInvItems (slf, ItFoMutton, 15);
		CreateInvItems (slf, ITFO_REVIVED_OLDSTEW, 10);
		CreateInvItems (slf, ItFo_Sausage, 10);
		CreateInvItems (slf, ItFo_Booze, 8);
		CreateInvItems (slf, ITFO_REVIVED_BREAD_01, 6);
		CreateInvItems (slf, ItLsTorch, 8);
		CreateInvItems (slf, ItMi_Hammer, 1);
		CreateInvItems (slf, ItMi_Pan, 1);
		CreateInvItems (slf, ItMiSwordraw, 5);

		Kjorn_ItemsGiven_Chapter_4 = TRUE;
	};
	if ((Kapitel >= 5)
	&& (Kjorn_ItemsGiven_Chapter_5 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 500);
		CreateInvItems (slf, ItRw_Arrow, 120);
		CreateInvItems (slf, ItRw_Bolt, 120);
		CreateInvItems (slf, ItKE_Lockpick, 12);

		CreateInvItems (slf, ITFO_REVIVED_WINE, 4);
		CreateInvItems (slf, ItFo_Bacon, 6);

		CreateInvItems (slf,ITPO_REVIVED_HEALTH_02,6);
		CreateInvItems (slf,ITPO_REVIVED_HEALTH_03,4);

		CreateInvItems (slf, ItFo_Booze, 3);
		CreateInvItems (slf, ITFO_REVIVED_WATER, 10);
		CreateInvItems (slf, ITFO_REVIVED_BREAD_01, 8);
		CreateInvItems (slf, ITFO_REVIVED_OLDSTEW, 6);
		CreateInvItems (slf, ITFO_REVIVED_APPLE_01, 6);
		CreateInvItems (slf, ItLsTorch, 10);
		CreateInvItems (slf, ItMiSwordraw, 6);

		Kjorn_ItemsGiven_Chapter_5 = TRUE;
	};
};
