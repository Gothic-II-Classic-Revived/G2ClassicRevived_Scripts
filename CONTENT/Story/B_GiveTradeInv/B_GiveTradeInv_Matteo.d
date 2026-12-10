var int Matteo_ItemsGiven_Chapter_1;
var int Matteo_ItemsGiven_Chapter_2;
var int Matteo_ItemsGiven_Chapter_3;
var int Matteo_ItemsGiven_Chapter_4;
var int Matteo_ItemsGiven_Chapter_5;

FUNC VOID B_GiveTradeInv_Matteo (var C_NPC slf)
{
	if ((Kapitel >= 1)
	&& (Matteo_ItemsGiven_Chapter_1 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 100);
		CreateInvItems (slf, ItRw_Arrow, 60);
		CreateInvItems (slf, ItRw_Bolt, 60);
		CreateInvItems (slf, ItKE_Lockpick, 6);
		CreateInvItems (slf, ItLsTorch, 6);

		CreateInvItems (slf, ITFO_REVIVED_BREAD_01, 4);
		CreateInvItems (slf, ITFO_REVIVED_WATER, 4);

		CreateInvItems (slf, ItMiSwordraw, 1); 
		CreateInvItems (slf, ItMi_Lute, 1);
		CreateInvItems (slf, ItMi_Scoop, 1);
		CreateInvItems (slf, ITMW_REVIVED_2H_PICKAXE, 1);

		CreateInvItems (slf, ITPO_REVIVED_HEALTH_01, 1);
		CreateInvItems (slf, ITFO_REVIVED_CHEESE_01, 5);
		CreateInvItems (slf, ITFO_REVIVED_BEER, 4);
		CreateInvItems (slf, ITBE_REVIVED_LEATHER, 1);
		CreateInvItems (slf, ITMI_REVIVED_LEATHER, 3);

		Matteo_ItemsGiven_Chapter_1 = TRUE;
	};
	if ((Kapitel >= 2)
	&& (Matteo_ItemsGiven_Chapter_2 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 200);
		CreateInvItems (slf, ItRw_Arrow, 60);
		CreateInvItems (slf, ItRw_Bolt, 60);
		CreateInvItems (slf, ItKE_Lockpick, 8);
		CreateInvItems (slf, ItLsTorch, 6);

		CreateInvItems (slf, ITFO_REVIVED_BREAD_01, 4);
		CreateInvItems (slf, ITFO_REVIVED_BEER, 4);

		CreateInvItems (slf, ItMi_Broom, 2);
		CreateInvItems (slf, ItPl_Forestberry, 3);
		CreateInvItems (slf, ITFO_REVIVED_OLDSTEW, 5);
		CreateInvItems (slf, ITFO_REVIVED_WATER, 4);
		CreateInvItems (slf, ITFO_REVIVED_WINE, 4);
		CreateInvItems (slf, ITMI_REVIVED_LEATHER, 4);

		Matteo_ItemsGiven_Chapter_2 = TRUE;
	};
	if ((Kapitel >= 3)
	&& (Matteo_ItemsGiven_Chapter_3 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 300);
		CreateInvItems (slf, ItRw_Arrow, 80);
		CreateInvItems (slf, ItRw_Bolt, 80);
		CreateInvItems (slf, ItKE_Lockpick, 10);
		CreateInvItems (slf, ItLsTorch, 8);

		CreateInvItems (slf, ItFo_Sausage, 4);

		CreateInvItems (slf, ItPl_Forestberry, 3);
		CreateInvItems (slf, ITFO_REVIVED_BREAD_01, 2);
		CreateInvItems (slf, ITFO_REVIVED_WINE, 2);
		CreateInvItems (slf, ITFO_REVIVED_BEER, 4);
		CreateInvItems (slf, ITMI_REVIVED_LEATHER, 5);

		Matteo_ItemsGiven_Chapter_3 = TRUE;
	};
	if ((Kapitel >= 4)
	&& (Matteo_ItemsGiven_Chapter_4 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 400);
		CreateInvItems (slf, ItRw_Arrow, 80);
		CreateInvItems (slf, ItRw_Bolt, 80);
		CreateInvItems (slf, ItKE_Lockpick, 12);
		CreateInvItems (slf, ItLsTorch, 8);

		CreateInvItems (slf, ItFo_Bacon, 4);

		CreateInvItems (slf, ItPl_Mana_Herb_02, 2);
		CreateInvItems (slf, ItPl_Health_Herb_02, 3);
		CreateInvItems (slf, ItMi_Lute, 1);
		CreateInvItems (slf, ItFo_Sausage, 3);
		CreateInvItems (slf, ITFO_REVIVED_WINE, 2);
		CreateInvItems (slf, ITFO_REVIVED_BEER, 4);

		Matteo_ItemsGiven_Chapter_4 = TRUE;
	};
	if ((Kapitel >= 5)
	&& (Matteo_ItemsGiven_Chapter_5 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 500);
		CreateInvItems (slf, ItRw_Arrow, 100);
		CreateInvItems (slf, ItRw_Bolt, 100);
		CreateInvItems (slf, ItKE_Lockpick, 15);
		CreateInvItems (slf, ItLsTorch, 10);

		CreateInvItems (slf, ITFO_REVIVED_WINE, 3);

		CreateInvItems (slf, ItPl_Health_Herb_02, 2);
		CreateInvItems (slf, ItMi_Lute, 1);
		CreateInvItems (slf, ItFo_Bacon, 1);
		CreateInvItems (slf, ITFO_REVIVED_FISHSOUP, 1);

		Matteo_ItemsGiven_Chapter_5 = TRUE;
	};
};
