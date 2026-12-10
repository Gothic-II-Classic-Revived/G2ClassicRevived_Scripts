var int Xardas_ItemsGiven_Chapter_1;
var int Xardas_ItemsGiven_Chapter_2;
var int Xardas_ItemsGiven_Chapter_3;

FUNC VOID B_GiveTradeInv_Xardas (var C_NPC slf)
{
	if ((Kapitel >= 1)
	&& (Xardas_ItemsGiven_Chapter_1 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 100);
		CreateInvItems (slf, ItMi_RuneBlank, 3);
		CreateInvItems (slf, ItMi_Flask, 4);
		CreateInvItems (slf, ItMi_Sulfur, 2);
		CreateInvItems (slf, ItMi_Quartz, 2);
		CreateInvItems (slf, ItMi_Pitch, 4);
		CreateInvItems (slf, ItMi_Coal, 4);
		CreateInvItems (slf, ItMi_Aquamarine, 2);
		CreateInvItems (slf, ItAt_SkeletonBone, 2);

		CreateInvItems (slf, ITWR_REVIVED_CIRCLE_KDF_01, 1);
		CreateInvItems (slf, ITWR_REVIVED_BESTIARY_GOLEM, 1);

		Xardas_ItemsGiven_Chapter_1 = TRUE;
	};

	if ((Kapitel >= 2)
	&& (Xardas_ItemsGiven_Chapter_2 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 200);

		CreateInvItems (slf, ItMi_RuneBlank, 6);
		CreateInvItems (slf, ItMi_Flask, 6);
		CreateInvItems (slf, ItMi_Sulfur, 6);
		CreateInvItems (slf, ItMi_Quartz, 6);
		CreateInvItems (slf, ItMi_Rockcrystal, 3);

		CreateInvItems (slf, ITSC_REVIVED_TELEPORT_XARDAS, 5);

		CreateInvItems (slf, ItMi_Aquamarine, 3);
		CreateInvItems (slf, ItAt_SkeletonBone, 3);
		CreateInvItems (slf, ItMi_Pitch, 6);
		CreateInvItems (slf, ItMi_Coal, 6);

		CreateInvItems (slf, ITWR_REVIVED_CIRCLE_PSI_01, 1);
		CreateInvItems (slf, ITWR_REVIVED_ALCHEMY_03, 1);

		Xardas_ItemsGiven_Chapter_2 = TRUE;
	};

	if ((Kapitel >= 3)
	&& (Xardas_ItemsGiven_Chapter_3 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 300);

		CreateInvItems (slf, ItMi_RuneBlank, 13);
		CreateInvItems (slf, ItMi_Flask, 16);
		CreateInvItems (slf, ItMi_Sulfur, 14);
		CreateInvItems (slf, ItMi_Quartz, 13);
		CreateInvItems (slf, ItMi_Rockcrystal, 10);
		CreateInvItems (slf, ItMi_DarkPearl, 5);

		CreateInvItems (slf, ITWR_REVIVED_TRUEPOWER, 1);
		CreateInvItems (slf, ITWR_REVIVED_CIRCLE_KDW_03, 1);

		Xardas_ItemsGiven_Chapter_3 = TRUE;
	};
};
