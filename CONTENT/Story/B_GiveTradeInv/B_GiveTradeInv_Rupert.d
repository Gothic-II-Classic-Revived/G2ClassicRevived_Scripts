var int Rupert_ItemsGiven_Chapter_1;
var int Rupert_ItemsGiven_Chapter_2;
var int Rupert_ItemsGiven_Chapter_3;
var int Rupert_ItemsGiven_Chapter_4;
var int Rupert_ItemsGiven_Chapter_5;

FUNC VOID B_GiveTradeInv_Rupert (var C_NPC slf)
{
	if ((Kapitel >= 1)
	&& (Rupert_ItemsGiven_Chapter_1 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 100); 
		CreateInvItems (slf, ITFO_REVIVED_WATER, 4);
		CreateInvItems (slf, ITFO_REVIVED_BREAD_01, 3);
		CreateInvItems (slf, ItMi_Flask, 3);

		CreateInvItems (slf, ItMi_Hammer, 1);
		CreateInvItems (slf, ItMi_Saw, 1);
		CreateInvItems (slf, ItMi_Pan, 1);
		CreateInvItems (slf, ItLsTorch, 6);
		CreateInvItems (slf, ItKe_Lockpick, 4);
		CreateInvItems (slf, ITFO_REVIVED_RICE, 4);
		CreateInvItems (slf, ITMI_REVIVED_WOOD_STICK, 8);

		Rupert_ItemsGiven_Chapter_1 = TRUE;
	};
	
	if ((Kapitel >= 2)
	&& (Rupert_ItemsGiven_Chapter_2 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 200); 
		CreateInvItems (slf, ITPL_REVIVED_BERRIES, 2);
		CreateInvItems (slf, ITFO_REVIVED_BEER, 4);
		CreateInvItems (slf, ItFo_Fish, 2);
		CreateInvItems (slf, ItKE_Lockpick, 3);

		CreateInvItems (slf, ITFO_REVIVED_BREAD_01, 5);
		CreateInvItems (slf, ItMiSwordraw, 2);

		Rupert_ItemsGiven_Chapter_2 = TRUE;
	};

	if ((Kapitel >= 3)
	&& (Rupert_ItemsGiven_Chapter_3 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 300); 
		CreateInvItems (slf, ITPL_REVIVED_GRAPES, 2);
		CreateInvItems (slf, ITFO_REVIVED_OLDSTEW, 2);
		CreateInvItems (slf, ItMi_Pitch, 1);

		CreateInvItems (slf, ItMi_Flask, 6);
		CreateInvItems (slf, ItKe_Lockpick, 4);

		Rupert_ItemsGiven_Chapter_3 = TRUE;
	};

	if ((Kapitel >= 4)
	&& (Rupert_ItemsGiven_Chapter_4 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 400); 
		CreateInvItems (slf, ItFo_Bacon, 3);
		CreateInvItems (slf, ItPl_Health_Herb_02, 2);
		CreateInvItems (slf, ItMi_Coal, 1);

		CreateInvItems (slf, ItLsTorch, 8);
		CreateInvItems (slf, ItMi_Sulfur, 3);

		Rupert_ItemsGiven_Chapter_4 = TRUE;
	};

	if ((Kapitel >= 5)
	&& (Rupert_ItemsGiven_Chapter_5 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 500); 
		CreateInvItems (slf, ItFo_Sausage, 4);
		CreateInvItems (slf, ItPl_Mana_Herb_02, 2);
		CreateInvItems (slf, ItMi_Quartz, 1);

		CreateInvItems (slf, ItMi_HolyWater, 1);
		CreateInvItems (slf, ItMi_Rockcrystal, 2);

		Rupert_ItemsGiven_Chapter_5 = TRUE;
	};
};
