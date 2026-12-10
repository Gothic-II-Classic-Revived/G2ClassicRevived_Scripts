var int Baltram_ItemsGiven_Chapter_1;
var int Baltram_ItemsGiven_Chapter_2;
var int Baltram_ItemsGiven_Chapter_3;
var int Baltram_ItemsGiven_Chapter_4;
var int Baltram_ItemsGiven_Chapter_5;

FUNC VOID B_GiveTradeInv_Baltram (var C_NPC slf)
{
	if ((Kapitel >= 1)
	&& (Baltram_ItemsGiven_Chapter_1 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 100);
		CreateInvItems (slf, ITFO_REVIVED_WATER, 8);
		CreateInvItems (slf, ITFO_REVIVED_BEER, 4);
		CreateInvItems (slf, ITFO_REVIVED_BREAD_01, 5);
		CreateInvItems (slf, ITFO_REVIVED_CHEESE_01, 3);

		CreateInvItems (slf, ITFO_REVIVED_RICE, 5);
		CreateInvItems (slf, ITFO_REVIVED_PEAR, 5);

		Baltram_ItemsGiven_Chapter_1 = TRUE;
	};

	if ((Kapitel >= 2)
	&& (Baltram_ItemsGiven_Chapter_2 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 200);
		CreateInvItems (slf, ITFO_REVIVED_WATER, 8);
		CreateInvItems (slf, ITFO_REVIVED_BEER, 5);
		CreateInvItems (slf, ItFo_Booze, 2);
		CreateInvItems (slf, ITFO_REVIVED_BREAD_01, 5);
		CreateInvItems (slf, ITFO_REVIVED_CHEESE_01, 5);

		CreateInvItems (slf, ItFoMutton, 5);
		CreateInvItems (slf, ITFO_REVIVED_OLDSTEW, 5);
		CreateInvItems (slf, ITFO_REVIVED_FISHSOUP, 5);

		Baltram_ItemsGiven_Chapter_2 = TRUE;
	};

	if ((Kapitel >= 3)
	&& (Baltram_ItemsGiven_Chapter_3 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 300);
		CreateInvItems (slf, ITFO_REVIVED_WATER, 6);
		CreateInvItems (slf, ITFO_REVIVED_BEER, 6);
		CreateInvItems (slf, ItFo_Booze, 5);
		CreateInvItems (slf, ITFO_REVIVED_BREAD_01, 4);
		CreateInvItems (slf, ITFO_REVIVED_CHEESE_01, 4);

		CreateInvItems (slf, ItFo_Bacon, 2);
		CreateInvItems (slf, ItFoMutton, 10);
		CreateInvItems (slf, ITFO_REVIVED_OLDSTEW, 5);
		CreateInvItems (slf, ItFo_Sausage, 5);
		CreateInvItems (slf, ITFO_REVIVED_HERBPIE, 4);

		Baltram_ItemsGiven_Chapter_3 = TRUE;
	};

	if ((Kapitel >= 4)
	&& (Baltram_ItemsGiven_Chapter_4 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 400);
		CreateInvItems (slf, ITFO_REVIVED_WATER, 6);
		CreateInvItems (slf, ITFO_REVIVED_BEER, 7);
		CreateInvItems (slf, ItFo_Booze, 4);
		CreateInvItems (slf, ITFO_REVIVED_WINE, 5);
		CreateInvItems (slf, ITFO_REVIVED_BREAD_01, 4);

		CreateInvItems (slf, ItFo_Milk, 10);
		CreateInvItems (slf, ItFoMutton, 5);
		CreateInvItems (slf, ITFO_REVIVED_OLDSTEW, 5);
		CreateInvItems (slf, ItFo_Sausage, 5);
		CreateInvItems (slf, ItFo_Bacon, 5);

		Baltram_ItemsGiven_Chapter_4 = TRUE;
	};

	if ((Kapitel >= 5)
	&& (Baltram_ItemsGiven_Chapter_5 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 500);
		CreateInvItems (slf, ITFO_REVIVED_WATER, 6);
		CreateInvItems (slf, ITFO_REVIVED_BEER, 8);
		CreateInvItems (slf, ItFo_Booze, 4);
		CreateInvItems (slf, ITFO_REVIVED_WINE, 3);
		CreateInvItems (slf, ITFO_REVIVED_BREAD_01, 3);

		CreateInvItems (slf, ItFo_Milk, 5);
		CreateInvItems (slf, ItFoMutton, 5);
		CreateInvItems (slf, ITFO_REVIVED_OLDSTEW, 5);
		CreateInvItems (slf, ItFo_Sausage, 5);
		CreateInvItems (slf, ItFo_Bacon, 5);

		Baltram_ItemsGiven_Chapter_5 = TRUE;
	};
};
