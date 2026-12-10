
var int Coragon_ItemsGiven_Chapter_1;
var int Coragon_ItemsGiven_Chapter_2;
var int Coragon_ItemsGiven_Chapter_3;
var int Coragon_ItemsGiven_Chapter_4;
var int Coragon_ItemsGiven_Chapter_5;

FUNC VOID B_GiveTradeInv_Coragon (var C_NPC slf)
{
	if ((Kapitel >= 1)
	&& (Coragon_ItemsGiven_Chapter_1 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 100); 
		
		CreateInvItems (slf, ITFO_REVIVED_WINE, 6);
		CreateInvItems (slf, ItFo_Booze, 3); 
		CreateInvItems (slf, ITFO_REVIVED_BEER, 5);
		CreateInvItems (slf, ITFO_REVIVED_APPLE_01, 5);
		CreateInvItems (slf, ITFO_REVIVED_OLDSTEW, 5);
			
		CreateInvItems (slf, ITWR_REVIVED_RECIPE_MEAD, 1); 

		CreateInvItems (slf, ITFO_REVIVED_MEAD, 4);
		CreateInvItems (slf, ITFO_REVIVED_SOUTHWINE, 2);

		Coragon_ItemsGiven_Chapter_1 = TRUE;
	};
	if ((Kapitel >= 2)
	&& (Coragon_ItemsGiven_Chapter_2 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 200); 

		CreateInvItems (slf, ITFO_REVIVED_WINE, 4);
		CreateInvItems (slf, ItFo_Booze, 3); 
		CreateInvItems (slf, ITFO_REVIVED_BEER, 5);
		CreateInvItems (slf, ITFO_REVIVED_CHEESE_01, 5);
		CreateInvItems (slf, ItFo_Bacon, 5); 
		CreateInvItems (slf, ItFo_Sausage, 5); 
		CreateInvItems (slf, ITFO_REVIVED_HONEY, 5);
		

		CreateInvItems (slf, ITFO_REVIVED_MEAD, 5);
		CreateInvItems (slf, ITFO_REVIVED_VINOBOOZE, 4);

		Coragon_ItemsGiven_Chapter_2 = TRUE;
	};

	if ((Kapitel >= 3)
	&& (Coragon_ItemsGiven_Chapter_3 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 300); 

		CreateInvItems (slf, ITFO_REVIVED_WINE, 4);
		CreateInvItems (slf, ItFo_Booze, 5); 
		CreateInvItems (slf, ITFO_REVIVED_BEER, 6);
		CreateInvItems (slf, ItFo_Bacon, 5); 
		CreateInvItems (slf, ItFo_Sausage, 5); 
		CreateInvItems (slf, ITFO_REVIVED_HONEY, 5);

		CreateInvItems (slf, ITFO_REVIVED_MEAD, 5);
		CreateInvItems (slf, ITFO_REVIVED_SOUTHWINE, 3);

		Coragon_ItemsGiven_Chapter_3 = TRUE;
	};

	if ((Kapitel >= 4)
	&& (Coragon_ItemsGiven_Chapter_4 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 400); 

		CreateInvItems (slf, ITFO_REVIVED_WINE, 7);
		CreateInvItems (slf, ItFo_Booze, 4); 
		CreateInvItems (slf, ITFO_REVIVED_BEER, 6);
		CreateInvItems (slf, ITFO_REVIVED_APPLE_01, 5);
		CreateInvItems (slf, ITFO_REVIVED_OLDSTEW, 5);
		

		CreateInvItems (slf, ITFO_REVIVED_MEAD, 6);
		CreateInvItems (slf, ITFO_REVIVED_RICEBOOZE, 4);

		Coragon_ItemsGiven_Chapter_4 = TRUE;
	};

	if ((Kapitel >= 5)
	&& (Coragon_ItemsGiven_Chapter_5 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 500); 

		CreateInvItems (slf, ITFO_REVIVED_WINE, 5);
		CreateInvItems (slf, ItFo_Booze, 4); 
		CreateInvItems (slf, ITFO_REVIVED_BEER, 5);
		CreateInvItems (slf, ITFO_REVIVED_APPLE_01, 5);
		CreateInvItems (slf, ITFO_REVIVED_OLDSTEW, 5);
		CreateInvItems (slf, ItFo_Bacon, 5); 
		CreateInvItems (slf, ItFo_Sausage, 5); 
		CreateInvItems (slf, ITFO_REVIVED_HONEY, 5);

		CreateInvItems (slf, ITFO_REVIVED_MEAD, 7);
		CreateInvItems (slf, ITFO_REVIVED_SOUTHWINE, 4);

		Coragon_ItemsGiven_Chapter_5 = TRUE;
	};
};
