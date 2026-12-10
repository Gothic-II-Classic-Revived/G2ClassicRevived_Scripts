var int Martin_ItemsGiven_Chapter_1;
var int Martin_ItemsGiven_Chapter_2;
var int Martin_ItemsGiven_Chapter_3;
var int Martin_ItemsGiven_Chapter_4;
var int Martin_ItemsGiven_Chapter_5;

FUNC VOID B_GiveTradeInv_Martin (var C_NPC slf)
{
	if ((Kapitel >= 1)
	&& (Martin_ItemsGiven_Chapter_1 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 100);
		CreateInvItems (slf, ItSc_PalHolyBolt, 2); 
		CreateInvItems (slf, ItSc_PalMediumHeal, 1);
		CreateInvItems (slf, ItSc_PalLight, 10); 

		CreateInvItems (slf, ITMW_REVIVED_1H_SWORD_04, 1);
		CreateInvItems (slf, ITMW_REVIVED_1H_SWORD_05, 1);

		CreateInvItems (slf, ItMi_Moleratlubric_MIS, 1); 
		CreateInvItems (slf, ITRI_REVIVED_MP_01, 1); 

		CreateInvItems (slf, ITMW_REVIVED_1H_SWORD_SHORT_01, 2);
		CreateInvItems (slf, ITMW_REVIVED_1H_SWORD_SHORT_03, 1);
		CreateInvItems (slf, ITMW_REVIVED_1H_SWORD_SHORT_05, 1);
		CreateInvItems (slf, ITMW_REVIVED_1H_SWORD_06, 1);
		CreateInvItems (slf, ITMW_REVIVED_1H_SWORD_LONG_01, 1);
		CreateInvItems (slf, ITMW_REVIVED_1H_SWORD_03, 1);

		Martin_ItemsGiven_Chapter_1 = TRUE;
	};
	
	if ((Kapitel >= 2)
	&& (Martin_ItemsGiven_Chapter_2 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 200);
		CreateInvItems (slf, ItSc_PalHolyBolt, 2); 
		CreateInvItems (slf, ItSc_PalMediumHeal, 1);
		CreateInvItems (slf, ItSc_PalRepelEvil, 1);
		CreateInvItems (slf, ItSc_PalFullHeal, 1);

		CreateInvItems (slf, ITMW_REVIVED_1H_SWORD_PALADIN_01, 1);
	
		Martin_ItemsGiven_Chapter_2 = TRUE;
	};

	if ((Kapitel >= 3)
	&& (Martin_ItemsGiven_Chapter_3 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 300);
		CreateInvItems (slf, ItSc_PalHolyBolt, 2); 
		CreateInvItems (slf, ItSc_PalMediumHeal, 1);
		CreateInvItems (slf, ItSc_PalRepelEvil, 1);
		CreateInvItems (slf, ItSc_PalFullHeal, 2);

		CreateInvItems (slf, ITMW_REVIVED_1H_SWORD_BROAD_01, 1);
		CreateInvItems (slf, ITMW_REVIVED_1H_SWORD_BASTARD_02, 1);

		Martin_ItemsGiven_Chapter_3 = TRUE;
	};

	if ((Kapitel >= 4)
	&& (Martin_ItemsGiven_Chapter_4 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 400);
		CreateInvItems (slf, ItSc_PalHolyBolt, 2); 
		CreateInvItems (slf, ItSc_PalMediumHeal, 1);
		CreateInvItems (slf, ItSc_PalDestroyEvil, 1);
		CreateInvItems (slf, ItSc_PalRepelEvil, 2);
		CreateInvItems (slf, ItSc_PalFullHeal, 3);

		CreateInvItems (slf, ItMi_Nugget, 1);
		CreateInvItems (slf, ITMW_REVIVED_1H_SWORD_LONG_04, 1);
		CreateInvItems (slf, ITMW_REVIVED_1H_SWORD_BROAD_03, 1);

		Martin_ItemsGiven_Chapter_4 = TRUE;
	};

	if ((Kapitel >= 5)
	&& (Martin_ItemsGiven_Chapter_5 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 500);
		CreateInvItems (slf, ItSc_PalHolyBolt, 2); 
		CreateInvItems (slf, ItSc_PalMediumHeal, 1);
		CreateInvItems (slf, ItSc_PalDestroyEvil, 2);
		CreateInvItems (slf, ItSc_PalRepelEvil, 3);
		CreateInvItems (slf, ItSc_PalFullHeal, 2);
	

		CreateInvItems (slf, ITMW_REVIVED_1H_SWORD_ORE_01, 1);

		Martin_ItemsGiven_Chapter_5 = TRUE;
	};
};
