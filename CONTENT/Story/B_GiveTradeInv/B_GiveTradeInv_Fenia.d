var int Fenia_ItemsGiven_Chapter_1;
var int Fenia_ItemsGiven_Chapter_2;
var int Fenia_ItemsGiven_Chapter_3;
var int Fenia_ItemsGiven_Chapter_4;
var int Fenia_ItemsGiven_Chapter_5;

FUNC VOID B_GiveTradeInv_Fenia (var C_NPC slf)
{
	if ((Kapitel >= 1)
	&& (Fenia_ItemsGiven_Chapter_1 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 100);
		CreateInvItems (slf, ITFO_REVIVED_BREAD_01, 8);
		CreateInvItems (slf, ITFO_REVIVED_CHEESE_01, 6);
		CreateInvItems (slf, ITFO_REVIVED_WATER, 5);
		CreateInvItems (slf, ITFO_REVIVED_MEATSTEW, 2);
		CreateInvItems (slf, ITFO_REVIVED_FISHSOUP, 2);
		
		CreateInvItems (slf, ITWR_REVIVED_RECIPE_MEATSTEW, 1); 
		CreateInvItems (slf, ITWR_REVIVED_RECIPE_FISHSOUP, 1); 

		CreateInvItems (slf, ItFo_Fish, 5);
		CreateInvItems (slf, ITFO_REVIVED_RICE, 5);
		CreateInvItems (slf, ITFO_REVIVED_OLDSTEW, 3);

		Fenia_ItemsGiven_Chapter_1 = TRUE;
	};
	if ((Kapitel >= 2)
	&& (Fenia_ItemsGiven_Chapter_2 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 200);
		CreateInvItems (slf, ITFO_REVIVED_BREAD_01, 8);
		CreateInvItems (slf, ITFO_REVIVED_CHEESE_01, 7);
		CreateInvItems (slf, ITFO_REVIVED_APPLE_01, 5);

		CreateInvItems (slf, ITFO_REVIVED_FISHSOUP, 5);
		CreateInvItems (slf, ItFo_Fish, 3);
		CreateInvItems (slf, ITFO_REVIVED_MUSHROOMPIE, 3);

		Fenia_ItemsGiven_Chapter_2 = TRUE;
	};
	if ((Kapitel >= 3)
	&& (Fenia_ItemsGiven_Chapter_3 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 300);
		CreateInvItems (slf, ITFO_REVIVED_BREAD_01, 7);
		CreateInvItems (slf, ITFO_REVIVED_CHEESE_01, 8);
		CreateInvItems (slf, ITFO_REVIVED_APPLE_01, 6);

		CreateInvItems (slf, ItFoMutton, 2);
		CreateInvItems (slf, ITFO_REVIVED_OLDSTEW, 5);
		CreateInvItems (slf, ItFo_Fish, 2);
		CreateInvItems (slf, ItFo_Sausage, 5);
		CreateInvItems (slf, ItFo_Booze, 5);

		Fenia_ItemsGiven_Chapter_3 = TRUE;
	};
	if ((Kapitel >= 4)
	&& (Fenia_ItemsGiven_Chapter_4 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 400);
		CreateInvItems (slf, ITFO_REVIVED_BREAD_01, 7);
		CreateInvItems (slf, ITFO_REVIVED_CHEESE_01, 9);
		CreateInvItems (slf, ITFO_REVIVED_APPLE_01, 6);

		CreateInvItems (slf, ITFO_REVIVED_WINE, 5);
		CreateInvItems (slf, ItFoMutton, 5);
		CreateInvItems (slf, ITFO_REVIVED_OLDSTEW, 5);
		CreateInvItems (slf, ItFo_Bacon, 5);
		CreateInvItems (slf, ItFo_Fish, 5);
		CreateInvItems (slf, ITFO_REVIVED_HERBPIE, 3);

		Fenia_ItemsGiven_Chapter_4 = TRUE;
	};
	if ((Kapitel >= 5)
	&& (Fenia_ItemsGiven_Chapter_5 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 500);
		CreateInvItems (slf, ITFO_REVIVED_BREAD_01, 7);
		CreateInvItems (slf, ITFO_REVIVED_CHEESE_01, 10);
		CreateInvItems (slf, ITFO_REVIVED_APPLE_01, 7);

		CreateInvItems (slf, ITFO_REVIVED_WINE, 2);
		CreateInvItems (slf, ItFoMutton, 2);
		CreateInvItems (slf, ITFO_REVIVED_OLDSTEW, 2);
		CreateInvItems (slf, ItFo_Fish, 5);

		Fenia_ItemsGiven_Chapter_5 = TRUE;
	};
};
