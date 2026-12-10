var int Rosi_ItemsGiven_Chapter_1;
var int Rosi_ItemsGiven_Chapter_2;
var int Rosi_ItemsGiven_Chapter_3;
var int Rosi_ItemsGiven_Chapter_4;
var int Rosi_ItemsGiven_Chapter_5;

FUNC VOID B_GiveTradeInv_Rosi (var C_NPC slf)
{
	if ((Kapitel >= 1)
	&& (Rosi_ItemsGiven_Chapter_1 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 100);
		CreateInvItems (slf, ItRw_Arrow, 60);
		CreateInvItems (slf, ItRw_Bolt, 60);
		CreateInvItems (slf, ItLsTorch, 5);

		CreateInvItems (slf, ITFO_REVIVED_BREAD_01, 6);
		CreateInvItems (slf, ITFO_REVIVED_CHEESE_01, 5);

		CreateInvItems (slf, ItMi_Scoop, 1);
		CreateInvItems (slf, ITWR_REVIVED_RECIPE_OLDSTEW, 1);

		CreateInvItems (slf, ITFO_REVIVED_WATER, 5);
		CreateInvItems (slf, ITWR_REVIVED_RECIPE_ROOTSOUP, 1);

		Rosi_ItemsGiven_Chapter_1 = TRUE;
	};
	if ((Kapitel >= 2)
	&& (Rosi_ItemsGiven_Chapter_2 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 200);
		CreateInvItems (slf, ItRw_Arrow, 60);
		CreateInvItems (slf, ItRw_Bolt, 60);
		CreateInvItems (slf, ItLsTorch, 5);

		CreateInvItems (slf, ITFO_REVIVED_BREAD_01, 6);
		CreateInvItems (slf, ItFoMutton, 5);

		CreateInvItems (slf, ITWR_REVIVED_RECIPE_FISHSOUP, 1);
		CreateInvItems (slf, ITWR_REVIVED_RECIPE_MEATSTEW, 1);

		CreateInvItems (slf, ITFO_REVIVED_CHEESE_01, 5);
		CreateInvItems (slf, ITFO_REVIVED_OLDSTEW, 5);
		CreateInvItems (slf, ITFO_REVIVED_FISHSOUP, 5);
		CreateInvItems (slf, ITWR_REVIVED_RECIPE_BUGSOUP, 1);
		CreateInvItems (slf, ITWR_REVIVED_RECIPE_RICEBOWL, 1);

		Rosi_ItemsGiven_Chapter_2 = TRUE;
	};
	if ((Kapitel >= 3)
	&& (Rosi_ItemsGiven_Chapter_3 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 300);
		CreateInvItems (slf, ItRw_Arrow, 60);
		CreateInvItems (slf, ItRw_Bolt, 60);
		CreateInvItems (slf, ItLsTorch, 5);

		CreateInvItems (slf, ItFo_Bacon, 5);
		CreateInvItems (slf, ItPl_Beet, 6);

		CreateInvItems (slf, ITWR_REVIVED_RECIPE_FRUITSALAD, 1);
		CreateInvItems (slf, ITWR_REVIVED_RECIPE_MARMALADE, 1);

		CreateInvItems (slf, ITFO_REVIVED_CHEESE_01, 2);
		CreateInvItems (slf, ITFO_REVIVED_OLDSTEW, 5);
		CreateInvItems (slf, ItFo_Sausage, 5);
		CreateInvItems (slf, ItFo_Booze, 5);
		CreateInvItems (slf, ITWR_REVIVED_RECIPE_CRAWLERSOUP, 1);

		Rosi_ItemsGiven_Chapter_3 = TRUE;
	};
	if ((Kapitel >= 4)
	&& (Rosi_ItemsGiven_Chapter_4 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 400);
		CreateInvItems (slf, ItRw_Arrow, 60);
		CreateInvItems (slf, ItRw_Bolt, 60);
		CreateInvItems (slf, ItLsTorch, 5);

		CreateInvItems (slf, ITFO_REVIVED_OLDSTEW, 6);
		CreateInvItems (slf, ITFO_REVIVED_FISHSOUP, 6);
		
		CreateInvItems (slf, ITWR_REVIVED_RECIPE_TURNIPBOOZE, 1);
		CreateInvItems (slf, ITWR_REVIVED_RECIPE_MEAD, 1);

		CreateInvItems (slf, ITFO_REVIVED_WINE, 5);
		CreateInvItems (slf, ItFoMutton, 5);
		CreateInvItems (slf, ItFo_Bacon, 5);
		CreateInvItems (slf, ITWR_REVIVED_RECIPE_RICESCHNAPPS, 1);
		CreateInvItems (slf, ITWR_REVIVED_RECIPE_VINOSPECIAL, 1);

		Rosi_ItemsGiven_Chapter_4 = TRUE;
	};
	if ((Kapitel >= 5)
	&& (Rosi_ItemsGiven_Chapter_5 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 500);
		CreateInvItems (slf, ItRw_Arrow, 60);
		CreateInvItems (slf, ItRw_Bolt, 60);
		CreateInvItems (slf, ItLsTorch, 5);

		CreateInvItems (slf, ITFO_REVIVED_OLDSTEW, 8);
		CreateInvItems (slf, ITFO_REVIVED_FISHSOUP, 8);
		
		CreateInvItems (slf, ITWR_REVIVED_RECIPE_MONSTERDRINK, 1);

		CreateInvItems (slf, ITFO_REVIVED_WINE, 3);
		CreateInvItems (slf, ItFo_Milk, 2);
		CreateInvItems (slf, ItFoMutton, 5);
		CreateInvItems (slf, ItFo_Bacon, 5);
		CreateInvItems (slf, ITWR_REVIVED_RECIPE_MAGEWINE, 1);

		Rosi_ItemsGiven_Chapter_5 = TRUE;
	};
};
