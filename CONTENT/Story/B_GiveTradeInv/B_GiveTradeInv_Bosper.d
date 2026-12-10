
var int Bosper_ItemsGiven_Chapter_1;
var int Bosper_ItemsGiven_Chapter_2;
var int Bosper_ItemsGiven_Chapter_3;
var int Bosper_ItemsGiven_Chapter_4;
var int Bosper_ItemsGiven_Chapter_5;

FUNC VOID B_GiveTradeInv_Bosper (var C_NPC slf)
{
	if ((Kapitel >= 1)
	&& (Bosper_ItemsGiven_Chapter_1 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 100); 
		CreateInvItems (slf, ItRw_Arrow, 30); 
		
		// ------ Waffen ------
		CreateInvItems (slf, ITRW_REVIVED_BOW_SMALL_01, 1); 
		CreateInvItems (slf, ITRW_REVIVED_BOW_SMALL_02, 1); 
		CreateInvItems (slf, ITRW_REVIVED_BOW_SMALL_03, 1); 
		CreateInvItems (slf, ITRW_REVIVED_BOW_SMALL_04, 1); 
		CreateInvItems (slf, ITRW_REVIVED_BOW_SMALL_05, 1); 
			
		// ------ Ringe / Amulette -------
		CreateInvItems (slf, ITBE_REVIVED_LEATHER, 1);
		CreateInvItems (slf, ITRI_REVIVED_DEX_02, 1); 
		
		// ------ Bestiaries ------

		CreateInvItems (slf, ITMI_REVIVED_WOOD_CUT, 8);
		CreateInvItems (slf, ITMI_REVIVED_WOOD_STICK, 20);
		CreateInvItems (slf, ITMI_REVIVED_LEATHER, 4);
		CreateInvItems (slf, ItMiSwordraw, 4);
		CreateInvItems (slf, ItAt_Teeth, 4);
		CreateInvItems (slf, ITWR_REVIVED_HUNTANDPREY, 1);

		Bosper_ItemsGiven_Chapter_1 = TRUE;
	};

	if ((Kapitel >= 2)
	&& (Bosper_ItemsGiven_Chapter_2 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 200); 
		CreateInvItems (slf, ItRw_Arrow, 50); 
		CreateInvItems (slf, ItRw_Bolt, 50); 
		CreateInvItems (slf, ITBE_REVIVED_DEX_01, 1);
		
		CreateInvItems (slf, ITRW_REVIVED_BOW_LONG_01, 1); 
		CreateInvItems (slf, ITRW_REVIVED_BOW_LONG_02, 1); 
		CreateInvItems (slf, ITRW_REVIVED_BOW_LONG_03, 1); 
		CreateInvItems (slf, ITRW_REVIVED_BOW_LONG_04, 1); 
		CreateInvItems (slf, ITRW_REVIVED_BOW_LONG_05, 1);

		CreateInvItems (slf, ITMI_REVIVED_WOOD_CUT, 10);
		CreateInvItems (slf, ITMI_REVIVED_WOOD_STICK, 30);
		CreateInvItems (slf, ITMI_REVIVED_LEATHER, 5);
		CreateInvItems (slf, ItMiSwordraw, 6);
		CreateInvItems (slf, ItAt_Claw, 4);

		Bosper_ItemsGiven_Chapter_2 = TRUE;
	};

	if ((Kapitel >= 3)
	&& (Bosper_ItemsGiven_Chapter_3 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 300); 
		CreateInvItems (slf, ItRw_Arrow, 100); 
		CreateInvItems (slf, ItRw_Bolt, 100); 
		CreateInvItems (slf, ITBE_REVIVED_DEX_02, 1);

		CreateInvItems (slf, ITRW_REVIVED_BOW_LONG_06, 1); 
		CreateInvItems (slf, ITRW_REVIVED_BOW_LONG_07, 1); 
		CreateInvItems (slf, ITRW_REVIVED_BOW_LONG_08, 1); 
		CreateInvItems (slf, ITRW_REVIVED_BOW_LONG_09, 1);

		CreateInvItems (slf, ITMI_REVIVED_WOOD_CUT, 12);
		CreateInvItems (slf, ITMI_REVIVED_WOOD_STICK, 40);
		CreateInvItems (slf, ITMI_REVIVED_LEATHER, 6);
		CreateInvItems (slf, ItMiSwordraw, 8);
		CreateInvItems (slf, ItAt_LurkerClaw, 2);
		CreateInvItems (slf, ITWR_REVIVED_BESTIARY_FIRELIZARD, 1);

		Bosper_ItemsGiven_Chapter_3 = TRUE;
	};

	if ((Kapitel >= 4)
	&& (Bosper_ItemsGiven_Chapter_4 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 400); 
		CreateInvItems (slf, ItRw_Arrow, 180); 
		CreateInvItems (slf, ItRw_Bolt, 160); 
		
		CreateInvItems (slf, ITRW_REVIVED_BOW_WAR_01, 1); 
		CreateInvItems (slf, ITRW_REVIVED_BOW_WAR_02, 1); 
		CreateInvItems (slf, ITRW_REVIVED_BOW_WAR_03, 1); 
		CreateInvItems (slf, ITRW_REVIVED_BOW_WAR_04, 1); 
		CreateInvItems (slf, ITRW_REVIVED_BOW_WAR_05, 1);

		CreateInvItems (slf, ITMI_REVIVED_WOOD_CUT, 15);
		CreateInvItems (slf, ITMI_REVIVED_WOOD_STICK, 50);
		CreateInvItems (slf, ITMI_REVIVED_LEATHER, 8);
		CreateInvItems (slf, ItMiSwordraw, 10);
		CreateInvItems (slf, ItMi_Nugget, 4);

		Bosper_ItemsGiven_Chapter_4 = TRUE;
	};

	if ((Kapitel >= 5)
	&& (Bosper_ItemsGiven_Chapter_5 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 500); 
		CreateInvItems (slf, ItRw_Arrow, 200); 
		CreateInvItems (slf, ItRw_Bolt, 170);

		CreateInvItems (slf, ITMI_REVIVED_WOOD_CUT, 20);
		CreateInvItems (slf, ITMI_REVIVED_WOOD_STICK, 60);
		CreateInvItems (slf, ITMI_REVIVED_LEATHER, 10);
		CreateInvItems (slf, ItMiSwordraw, 12);
		CreateInvItems (slf, ItMi_Sulfur, 5);
		CreateInvItems (slf, ItMi_Pitch, 5);

		Bosper_ItemsGiven_Chapter_5 = TRUE;
	};
};

