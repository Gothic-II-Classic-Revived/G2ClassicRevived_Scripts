var int Elena_ItemsGiven_Chapter_1;
var int Elena_ItemsGiven_Chapter_2;
var int Elena_ItemsGiven_Chapter_3;
var int Elena_ItemsGiven_Chapter_4;
var int Elena_ItemsGiven_Chapter_5;

FUNC VOID B_GiveTradeInv_Elena (var C_NPC slf)
{
	if ((Kapitel >= 1)
	&& (Elena_ItemsGiven_Chapter_1 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 100);

		CreateInvItems (slf, ITFO_REVIVED_APPLE_01, 8);
		CreateInvItems (slf, ITFO_REVIVED_CHEESE_01, 6);
		CreateInvItems (slf, ItFo_Milk, 6);
		CreateInvItems (slf, ItPl_Beet, 6);
		CreateInvItems (slf, ITFO_REVIVED_HONEY, 2);
		CreateInvItems (slf, ITPL_REVIVED_RICEPLANT, 4);

		CreateInvItems (slf, ITSC_REVIVED_TELEPORT_BIGFARM, 5);
		CreateInvItems (slf, ITWR_REVIVED_RECIPE_TURNIPBOOZE, 1); 
		

		CreateInvItems (slf, ITFO_REVIVED_WATER, 3);
		CreateInvItems (slf, ItFo_Bacon, 3);
		CreateInvItems (slf, ITFO_REVIVED_PEAR, 5);
		CreateInvItems (slf, ITPL_REVIVED_BERRIES, 5);

		Elena_ItemsGiven_Chapter_1 = TRUE;
	};
	if ((Kapitel >= 2)
	&& (Elena_ItemsGiven_Chapter_2 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 200);

		CreateInvItems (slf, ITFO_REVIVED_APPLE_01, 10);
		CreateInvItems (slf, ITFO_REVIVED_CHEESE_01, 6);
		CreateInvItems (slf, ItFo_Milk, 7);
		CreateInvItems (slf, ItPl_Beet, 6);
		CreateInvItems (slf, ITFO_REVIVED_HONEY, 2);
		CreateInvItems (slf, ITPL_REVIVED_RICEPLANT, 4);

		CreateInvItems (slf, ItFoMutton, 3);
		CreateInvItems (slf, ITFO_REVIVED_OLDSTEW, 5);
		CreateInvItems (slf, ITFO_REVIVED_FISHSOUP, 5);
		CreateInvItems (slf, ITPL_REVIVED_GRAPES, 6);
		CreateInvItems (slf, ITFO_REVIVED_PEAR, 6);

		Elena_ItemsGiven_Chapter_2 = TRUE;
	};
	if ((Kapitel >= 3)
	&& (Elena_ItemsGiven_Chapter_3 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 300);

		CreateInvItems (slf, ITFO_REVIVED_APPLE_01, 10);
		CreateInvItems (slf, ITFO_REVIVED_CHEESE_01, 6);
		CreateInvItems (slf, ItFo_Milk, 8);
		CreateInvItems (slf, ItPl_Beet, 8);
		CreateInvItems (slf, ITFO_REVIVED_HONEY, 4);
		CreateInvItems (slf, ITPL_REVIVED_RICEPLANT, 6);

		CreateInvItems (slf, ItFo_Bacon, 2);
		CreateInvItems (slf, ItFoMutton, 3);
		CreateInvItems (slf, ITFO_REVIVED_OLDSTEW, 5);
		CreateInvItems (slf, ItFo_Sausage, 3);
		CreateInvItems (slf, ITPL_REVIVED_BERRIES, 8);
		CreateInvItems (slf, ITFO_REVIVED_APPLE_02, 5);

		Elena_ItemsGiven_Chapter_3 = TRUE;
	};
	if ((Kapitel >= 4)
	&& (Elena_ItemsGiven_Chapter_4 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 400);

		CreateInvItems (slf, ITFO_REVIVED_APPLE_01, 12);
		CreateInvItems (slf, ITFO_REVIVED_CHEESE_01, 8);
		CreateInvItems (slf, ItFo_Milk, 10);
		CreateInvItems (slf, ItPl_Beet, 10);
		CreateInvItems (slf, ITFO_REVIVED_HONEY, 6);
		CreateInvItems (slf, ITPL_REVIVED_RICEPLANT, 8);

		CreateInvItems (slf, ITFO_REVIVED_WINE, 5);
		CreateInvItems (slf, ItFoMutton, 5);
		CreateInvItems (slf, ITFO_REVIVED_OLDSTEW, 1);
		CreateInvItems (slf, ItFo_Sausage, 5);
		CreateInvItems (slf, ItFo_Bacon, 5);
		CreateInvItems (slf, ITPL_REVIVED_GRAPES, 8);
		CreateInvItems (slf, ITFO_REVIVED_PEAR, 8);

		Elena_ItemsGiven_Chapter_4 = TRUE;
	};
	if ((Kapitel >= 5)
	&& (Elena_ItemsGiven_Chapter_5 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 500);

		CreateInvItems (slf, ITFO_REVIVED_APPLE_01, 14);
		CreateInvItems (slf, ITFO_REVIVED_CHEESE_01, 10);
		CreateInvItems (slf, ItFo_Milk, 10);
		CreateInvItems (slf, ItPl_Beet, 12);
		CreateInvItems (slf, ITFO_REVIVED_HONEY, 8);
		CreateInvItems (slf, ITPL_REVIVED_RICEPLANT, 10);

		CreateInvItems (slf, ITFO_REVIVED_WINE, 2);
		CreateInvItems (slf, ItFoMutton, 5);
		CreateInvItems (slf, ITFO_REVIVED_OLDSTEW, 3);
		CreateInvItems (slf, ItFo_Sausage, 5);
		CreateInvItems (slf, ItFo_Bacon, 3);
		CreateInvItems (slf, ITPL_REVIVED_BERRIES, 10);
		CreateInvItems (slf, ITFO_REVIVED_APPLE_02, 8);

		Elena_ItemsGiven_Chapter_5 = TRUE;
	};
};
