var int Kardif_ItemsGiven_Chapter_1;
var int Kardif_ItemsGiven_Chapter_2;
var int Kardif_ItemsGiven_Chapter_3;
var int Kardif_ItemsGiven_Chapter_4;
var int Kardif_ItemsGiven_Chapter_5;

FUNC VOID B_GiveTradeInv_Kardif (var C_NPC slf)
{
	if ((Kapitel >= 1)
	&& (Kardif_ItemsGiven_Chapter_1 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 100);

		CreateInvItems (slf, ITFO_REVIVED_WATER, 5);
		CreateInvItems (slf, ITFO_REVIVED_BEER, 8);
		CreateInvItems (slf, ItFo_Booze, 3);

		CreateInvItems (slf, ITFO_REVIVED_FISHSOUP, 3);
		CreateInvItems (slf, ItFo_Fish, 4);
		CreateInvItems (slf, ITFO_REVIVED_WINE, 3);
		CreateInvItems (slf, ITFO_REVIVED_TURNIPBOOZE, 4);

		Kardif_ItemsGiven_Chapter_1 = TRUE;
	};
	if ((Kapitel >= 2)
	&& (Kardif_ItemsGiven_Chapter_2 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 200);
		
		CreateInvItems (slf, ITFO_REVIVED_WATER, 4);
		CreateInvItems (slf, ITFO_REVIVED_BEER, 9);
		CreateInvItems (slf, ItFo_Booze, 4);
		CreateInvItems (slf, ITFO_REVIVED_RICEBOOZE, 2);

		CreateInvItems (slf, ItFo_Fish, 4);
		CreateInvItems (slf, ITFO_REVIVED_WINE, 3);
		CreateInvItems (slf, ITFO_REVIVED_TURNIPBOOZE, 4);

		if (Knows_SecretSign == TRUE)
		{
			CreateInvItems (slf, ItKe_Lockpick, 20);
		};

		Kardif_ItemsGiven_Chapter_2 = TRUE;
	};
	if ((Kapitel >= 3)
	&& (Kardif_ItemsGiven_Chapter_3 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 300);

		CreateInvItems (slf, ITFO_REVIVED_WATER, 3);
		CreateInvItems (slf, ITFO_REVIVED_BEER, 8);
		CreateInvItems (slf, ItFo_Booze, 4);
		CreateInvItems (slf, ITFO_REVIVED_RICEBOOZE, 2);

		CreateInvItems (slf, ITFO_REVIVED_FISHSOUP, 3);
		CreateInvItems (slf, ITFO_REVIVED_WINE, 1);
		CreateInvItems (slf, ITFO_REVIVED_TURNIPBOOZE, 5);

		if (Knows_SecretSign == TRUE)
		{
			CreateInvItems (slf, ItKe_Lockpick, 20);
		};

		Kardif_ItemsGiven_Chapter_3 = TRUE;
	};
	if ((Kapitel >= 4)
	&& (Kardif_ItemsGiven_Chapter_4 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 400);

		CreateInvItems (slf, ITFO_REVIVED_WATER, 3);
		CreateInvItems (slf, ITFO_REVIVED_BEER, 11);
		CreateInvItems (slf, ItFo_Booze, 5);
		CreateInvItems (slf, ITFO_REVIVED_WINE, 1);
		CreateInvItems (slf, ITFO_REVIVED_MEAD, 2);

		CreateInvItems (slf, ITFO_REVIVED_FISHSOUP, 3);
		CreateInvItems (slf, ItFo_Fish, 4);
		CreateInvItems (slf, ITFO_REVIVED_RICEBOOZE, 4);

		if (Knows_SecretSign == TRUE)
		{
			CreateInvItems (slf, ItKe_Lockpick, 20);
		};

		Kardif_ItemsGiven_Chapter_4 = TRUE;
	};
	if ((Kapitel >= 5)
	&& (Kardif_ItemsGiven_Chapter_5 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 500);

		CreateInvItems (slf, ITFO_REVIVED_WATER, 3);
		CreateInvItems (slf, ITFO_REVIVED_BEER, 12);
		CreateInvItems (slf, ItFo_Booze, 6);
		CreateInvItems (slf, ITFO_REVIVED_WINE, 3);
		CreateInvItems (slf, ITFO_REVIVED_MEAD, 2);

		CreateInvItems (slf, ITFO_REVIVED_FISHSOUP, 5);
		CreateInvItems (slf, ItFo_Fish, 8);
		CreateInvItems (slf, ITFO_REVIVED_VINOBOOZE, 3);

		if (Knows_SecretSign == TRUE)
		{
			CreateInvItems (slf, ItKe_Lockpick, 20);
		};

		Kardif_ItemsGiven_Chapter_5 = TRUE;
	};
};
