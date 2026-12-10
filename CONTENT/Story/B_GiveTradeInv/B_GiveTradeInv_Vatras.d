var int Vatras_ItemsGiven_Chapter_1;
var int Vatras_ItemsGiven_Chapter_2;
var int Vatras_ItemsGiven_Chapter_3;

FUNC VOID B_GiveTradeInv_Vatras (var C_NPC slf)
{
	if ((Kapitel >= 1)
	&& (Vatras_ItemsGiven_Chapter_1 == FALSE))
	{
		// Clear the old personal scrolls when opening his shop in an existing save.
		Npc_RemoveInvItems (slf, ItSc_LightHeal, 2);
		Npc_RemoveInvItems (slf, ItSc_Zap, 2);
		Npc_RemoveInvItems (slf, ItSc_Light, 2);
		Npc_RemoveInvItems (slf, ItSc_TrfScavenger, 1);

		CreateInvItems (slf, ItMi_Gold, 100);
		CreateInvItems (slf, ItSc_Icebolt, 4);

		CreateInvItems (slf, ITWR_REVIVED_ELEMENTARYARCANUM, 1);

		Vatras_ItemsGiven_Chapter_1 = TRUE;
	};

	if ((Kapitel >= 2)
	&& (Vatras_ItemsGiven_Chapter_2 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 150);
		CreateInvItems (slf, ItSc_Icebolt, 4);
		CreateInvItems (slf, ItSc_Icelance, 1);

		CreateInvItems (slf, ITWR_REVIVED_CIRCLE_KDW_02, 1);

		Vatras_ItemsGiven_Chapter_2 = TRUE;
	};

	if ((Kapitel >= 3)
	&& (Vatras_ItemsGiven_Chapter_3 == FALSE))
	{
		CreateInvItems (slf, ItMi_Gold, 200);
		CreateInvItems (slf, ItSc_Icebolt, 4);
		CreateInvItems (slf, ItSc_Icelance, 2);
		CreateInvItems (slf, ItSc_Waterfist, 1);

		Vatras_ItemsGiven_Chapter_3 = TRUE;
	};
};
