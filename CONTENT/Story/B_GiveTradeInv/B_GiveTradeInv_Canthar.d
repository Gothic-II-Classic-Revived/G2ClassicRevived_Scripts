var int Canthar_ItemsGiven_Chapter_1;
var int Canthar_ItemsGiven_Chapter_2;
var int Canthar_ItemsGiven_Chapter_3;
var int Canthar_ItemsGiven_Chapter_4;
var int Canthar_ItemsGiven_Chapter_5;
var int Canthar_StallStockGiven;

FUNC VOID B_GiveTradeInv_Canthar (var C_NPC slf)
{
	if ((Kapitel >= 0)
	&& (Canthar_ItemsGiven_Chapter_1 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 100); 
		CreateInvItems (slf, ItPl_Beet, 10);
		CreateInvItems (slf, ITFO_REVIVED_BREAD_01, 2);
		CreateInvItems (slf, ITFO_REVIVED_WINE, 5);
		CreateInvItems (slf, ITFO_REVIVED_TURNIPBOOZE, 2);
		CreateInvItems (slf, ItMi_Pan, 1);
		CreateInvItems (slf, ItMi_Flask, 5);
		CreateInvItems (slf, ItMi_Saw, 1);
		CreateInvItems (slf, ItKE_Lockpick, 1);

		CreateInvItems (slf, ITMW_REVIVED_1H_SICKLE_01, 1); 
		CreateInvItems (slf, ITMW_REVIVED_1H_SCYTHE_01, 1); 
		CreateInvItems (slf, ITMW_REVIVED_1H_HATCHET_01, 1); 
		CreateInvItems (slf, ITMW_REVIVED_1H_KNIFE_01, 1); 

		CreateInvItems (slf, ITMW_REVIVED_1H_NAILMACE_01, 1);
		CreateInvItems (slf, ITMW_REVIVED_1H_SWORD_SHORT_02, 1);
		CreateInvItems (slf, ITMW_REVIVED_1H_SWORD_01, 1);
		CreateInvItems (slf, ITMW_REVIVED_1H_AXE_01, 1);
		CreateInvItems (slf, ITAM_REVIVED_PROT_MAGIC_01, 1);

		Canthar_ItemsGiven_Chapter_1 = TRUE;
	};
	if ((Kapitel >= 2)
	&& (Canthar_ItemsGiven_Chapter_2 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 200); 
		CreateInvItems (slf, ItPl_Beet, 10);
		CreateInvItems (slf, ITFO_REVIVED_WINE, 4);
		Canthar_ItemsGiven_Chapter_2 = TRUE;
	};

	if ((Kapitel >= 3)
	&& (Canthar_ItemsGiven_Chapter_3 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 300); 
		CreateInvItems (slf, ITFO_REVIVED_BREAD_01, 4);
		CreateInvItems (slf, ITMW_REVIVED_1H_CLUB_02, 1); 
		CreateInvItems (slf, ITMW_REVIVED_1H_NAILMACE_01, 1); 
		CreateInvItems (slf, ITMW_REVIVED_1H_SWORD_LONG_02, 1);
		CreateInvItems (slf, ITMW_REVIVED_2H_SWORD_LIGHT_02, 1);
		CreateInvItems (slf, ITMW_REVIVED_1H_WARHAMMER_02, 1);

		Canthar_ItemsGiven_Chapter_3 = TRUE;
	};

	if ((Kapitel >= 4)
	&& (Canthar_ItemsGiven_Chapter_4 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 400); 
		CreateInvItems (slf, ITFO_REVIVED_WINE, 5);
		CreateInvItems (slf, ItMi_Flask, 6);
		Canthar_ItemsGiven_Chapter_4 = TRUE;
	};

	if ((Kapitel >= 5)
	&& (Canthar_ItemsGiven_Chapter_5 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 500); 
		CreateInvItems (slf, ItFo_Booze, 4);
		CreateInvItems (slf, ItMi_Pan, 1);
		CreateInvItems (slf, ITMW_REVIVED_1H_AXE_04, 1);

		Canthar_ItemsGiven_Chapter_5 = TRUE;
	};

	// Taking over Sarah's stall can happen between chapter restocks.
	if (Canthar_StallStockGiven == FALSE)
	&& ((Sarah_KickedOut == TRUE) || (Canthar_KilledSarah == TRUE)
	|| ((MIS_Canthars_KomproBrief == LOG_SUCCESS) && ((Sarah_Ausgeliefert == TRUE) || Npc_IsDead(Sarah))))
	{
		CreateInvItems (slf, ITMW_REVIVED_1H_SWORD_SHORT_01, 1);
		CreateInvItems (slf, ITMW_REVIVED_1H_SWORD_07, 1);
		CreateInvItems (slf, ITMW_REVIVED_1H_SWORD_LONG_01, 1);
		CreateInvItems (slf, ITMW_REVIVED_1H_SWORD_PIRATE_01, 1);
		CreateInvItems (slf, ITMW_REVIVED_1H_WARHAMMER_02, 1);
		CreateInvItems (slf, ITMW_REVIVED_1H_AXE_02, 1);
		CreateInvItems (slf, ITMW_REVIVED_2H_SWORD_LIGHT_01, 1);
		CreateInvItems (slf, ITRW_REVIVED_BOW_SMALL_03, 1);
		CreateInvItems (slf, ItRw_Arrow, 40);
		Canthar_StallStockGiven = TRUE;
	};
};
