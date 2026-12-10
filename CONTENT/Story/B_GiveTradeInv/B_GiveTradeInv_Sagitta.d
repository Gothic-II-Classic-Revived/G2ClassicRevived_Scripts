var int Sagitta_ItemsGiven_Chapter_1;
var int Sagitta_ItemsGiven_Chapter_2;
var int Sagitta_ItemsGiven_Chapter_3;
var int Sagitta_ItemsGiven_Chapter_4;
var int Sagitta_ItemsGiven_Chapter_5;

FUNC VOID B_GiveTradeInv_Sagitta (var C_NPC slf)
{
	if ((Kapitel >= 1)
	&& (Sagitta_ItemsGiven_Chapter_1 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 100);

		CreateInvItems (slf, ItPl_Health_Herb_01, 8);
		CreateInvItems (slf, ItPl_Mana_Herb_01, 8);
		CreateInvItems (slf, ItPl_SwampHerb, 9);

		CreateInvItems (slf, ITPO_REVIVED_HEALTH_01, 6);
		CreateInvItems (slf, ITPO_REVIVED_MANA_01, 6);

		CreateInvItems (slf, ITMI_REVIVED_JOINT_REGULAR, 3);
		CreateInvItems (slf, ItMi_Sulfur, 2);
		CreateInvItems (slf, ItMi_Quartz, 1);
		CreateInvItems (slf, ItMi_Flask, 5);
		CreateInvItems (slf, ItPo_Health_Addon_04, 3);
		CreateInvItems (slf, ItPo_Mana_Addon_04, 3);
		CreateInvItems (slf, ITPO_REVIVED_BOOST_HEALTH_01, 1);
		CreateInvItems (slf, ITPO_REVIVED_BOOST_MANA_01, 1);

		Sagitta_ItemsGiven_Chapter_1 = TRUE;
	};
	if ((Kapitel >= 2)
	&& (Sagitta_ItemsGiven_Chapter_2 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 200);

		CreateInvItems (slf, ItMi_Sulfur, 5);
		CreateInvItems (slf, ItMi_Quartz, 5);
		CreateInvItems (slf, ItMi_Rockcrystal, 5);
		CreateInvItems (slf, ItMi_Flask, 7);

		CreateInvItems (slf, ItPl_Health_Herb_02, 6);
		CreateInvItems (slf, ItPl_Mana_Herb_02, 6);
		CreateInvItems (slf, ItPl_SwampHerb, 7);

		CreateInvItems (slf, ItFo_Addon_Pfeffer_01, 6);

		CreateInvItems (slf, ITPO_REVIVED_HEALTH_02, 4);
		CreateInvItems (slf, ITPO_REVIVED_MANA_02, 4);

		CreateInvItems (slf, ITMI_REVIVED_JOINT_REGULAR, 2);
		CreateInvItems (slf, ItPl_Temp_Herb, 2);
		CreateInvItems (slf, ItPl_Perm_Herb, 1);
		CreateInvItems (slf, ItPl_Health_Herb_01, 7);
		CreateInvItems (slf, ItPl_Mana_Herb_01, 3);
		CreateInvItems (slf, ItPo_Health_Addon_04, 3);
		CreateInvItems (slf, ItPo_Mana_Addon_04, 3);
		CreateInvItems (slf, ITPO_REVIVED_HEALTH_01, 4);
		CreateInvItems (slf, ITPO_REVIVED_MANA_01, 5);
		CreateInvItems (slf, ITPL_REVIVED_BERRIES, 5);

		Sagitta_ItemsGiven_Chapter_2 = TRUE;
	};
	if ((Kapitel >= 3)
	&& (Sagitta_ItemsGiven_Chapter_3 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 300);

		CreateInvItems (slf, ItPl_Health_Herb_02, 8);
		CreateInvItems (slf, ItPl_Mana_Herb_02, 8);
		CreateInvItems (slf, ItPl_Speed_Herb_01, 3);
		CreateInvItems (slf, ItPl_SwampHerb, 7);

		CreateInvItems (slf, ITPO_REVIVED_HEALTH_02, 6);
		CreateInvItems (slf, ITPO_REVIVED_MANA_02, 6);

		CreateInvItems (slf, ITMI_REVIVED_JOINT_REGULAR, 2);
		CreateInvItems (slf, ItMi_Flask, 5);
		CreateInvItems (slf, ItPl_Temp_Herb, 3);
		CreateInvItems (slf, ItPl_Health_Herb_01, 4);
		CreateInvItems (slf, ItPl_Mana_Herb_01, 3);
		CreateInvItems (slf, ItPo_Health_Addon_04, 3);
		CreateInvItems (slf, ItPo_Mana_Addon_04, 3);
		CreateInvItems (slf, ItPl_Strength_Herb_01, 1);
		CreateInvItems (slf, ItMi_Sulfur, 2);
		CreateInvItems (slf, ItMi_Quartz, 3);
		CreateInvItems (slf, ItMi_Rockcrystal, 2);
		CreateInvItems (slf, ItMi_Coal, 1);
		CreateInvItems (slf, ITPO_REVIVED_HEALTH_03, 2);
		CreateInvItems (slf, ITPO_REVIVED_MANA_01, 6);

		Sagitta_ItemsGiven_Chapter_3 = TRUE;
	};
	if ((Kapitel >= 4)
	&& (Sagitta_ItemsGiven_Chapter_4 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 400);

		CreateInvItems (slf, ItMi_Sulfur, 5);
		CreateInvItems (slf, ItMi_Quartz, 5);
		CreateInvItems (slf, ItMi_Rockcrystal, 5);
		CreateInvItems (slf, ItMi_Flask, 10);

		CreateInvItems (slf, ItPl_Health_Herb_03, 5);
		CreateInvItems (slf, ItPl_Mana_Herb_03, 5);
		CreateInvItems (slf, ItPl_Temp_Herb, 5);
		CreateInvItems (slf, ItPl_Perm_Herb, 2);

		CreateInvItems (slf, ITPO_REVIVED_HEALTH_03, 4);
		CreateInvItems (slf, ITPO_REVIVED_MANA_03, 4);

		CreateInvItems (slf, ItPl_SwampHerb, 8);
		CreateInvItems (slf, ITMI_REVIVED_JOINT_REGULAR, 2);
		CreateInvItems (slf, ItMi_Coal, 4);
		CreateInvItems (slf, ItMi_Aquamarine, 1);
		CreateInvItems (slf, ItPl_Health_Herb_01, 8);
		CreateInvItems (slf, ItPl_Health_Herb_02, 6);
		CreateInvItems (slf, ItPl_Mana_Herb_01, 6);
		CreateInvItems (slf, ItPl_Mana_Herb_02, 2);
		CreateInvItems (slf, ItPl_Speed_Herb_01, 1);
		CreateInvItems (slf, ITPO_REVIVED_HEALTH_02, 6);
		CreateInvItems (slf, ITPO_REVIVED_MANA_01, 7);
		CreateInvItems (slf, ITPO_REVIVED_MANA_02, 3);
		CreateInvItems (slf, ItPo_Health_Addon_04, 3);
		CreateInvItems (slf, ItPo_Mana_Addon_04, 3);
		CreateInvItems (slf, ITPO_REVIVED_SPECIAL_HEALTH_01, 1);
		CreateInvItems (slf, ITPO_REVIVED_SPECIAL_MANA_01, 1);

		Sagitta_ItemsGiven_Chapter_4 = TRUE;
	};
	if ((Kapitel >= 5)
	&& (Sagitta_ItemsGiven_Chapter_5 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 500);

		CreateInvItems (slf, ItPl_Health_Herb_03, 7);
		CreateInvItems (slf, ItPl_Mana_Herb_03, 7);
		CreateInvItems (slf, ItPl_Strength_Herb_01, 2);
		CreateInvItems (slf, ItPl_Dex_Herb_01, 2);

		CreateInvItems (slf, ITPO_REVIVED_HEALTH_03, 7);
		CreateInvItems (slf, ITPO_REVIVED_MANA_03, 6);

		CreateInvItems (slf, ItPl_SwampHerb, 9);
		CreateInvItems (slf, ITMI_REVIVED_JOINT_REGULAR, 2);
		CreateInvItems (slf, ItMi_Flask, 5);
		CreateInvItems (slf, ItMi_Sulfur, 4);
		CreateInvItems (slf, ItMi_Quartz, 5);
		CreateInvItems (slf, ItMi_Rockcrystal, 2);
		CreateInvItems (slf, ItMi_Coal, 2);
		CreateInvItems (slf, ItMi_Aquamarine, 3);
		CreateInvItems (slf, ItPl_Temp_Herb, 9);
		CreateInvItems (slf, ItPl_Perm_Herb, 1);
		CreateInvItems (slf, ItPl_Health_Herb_01, 18);
		CreateInvItems (slf, ItPl_Health_Herb_02, 12);
		CreateInvItems (slf, ItPl_Mana_Herb_01, 7);
		CreateInvItems (slf, ItPl_Mana_Herb_02, 4);
		CreateInvItems (slf, ItPl_Speed_Herb_01, 1);
		CreateInvItems (slf, ITPO_REVIVED_HEALTH_02, 9);
		CreateInvItems (slf, ITPO_REVIVED_MANA_01, 9);
		CreateInvItems (slf, ITPO_REVIVED_MANA_02, 2);
		CreateInvItems (slf, ItPo_Health_Addon_04, 3);
		CreateInvItems (slf, ItPo_Mana_Addon_04, 3);
		CreateInvItems (slf, ITPL_REVIVED_GRAPES, 6);

		Sagitta_ItemsGiven_Chapter_5 = TRUE;
	};
};
