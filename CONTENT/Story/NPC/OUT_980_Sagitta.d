instance OUT_890_SAGITTA (Npc_Default)
{
	// ------ NSC ------
	name 		= "Sagitta";
	guild 		= GIL_OUT;
	id 			= 980;
	voice 		= 17;
	flags       = 0;																	//NPC_FLAG_IMMORTAL oder 0
	npctype		= NPCTYPE_MAIN;
	
	// ------ Attribute ------
	B_SetAttributesForLevel(self, 5);																	//setzt Attribute und LEVEL entsprechend dem angegebenen Kapitel (1-6)
		
	// ------ Kampf-Taktik ------
	fight_tactic		= FAI_HUMAN_NORMAL;	// MASTER / STRONG / COWARD
	
	// ------ Equippte Waffen ------																	//Munition wird automatisch generiert, darf aber angegeben werden
	EquipItem			(self, ITMW_REVIVED_1H_SICKLE_01);
	
	// ------ Inventory ------
	B_CreateAmbientInv 	(self);
		
	// ------ visuals ------																			//Muss NACH Attributen kommen, weil in B_SetNpcVisual die Breite abh. v. STR skaliert wird
	B_SetNpcFullVisual (self, FEMALE, "Hum_Head_Babe", Face_W_Sagitta, Body_W_Babe_Naked, Body_White, Teeth_Gold, ITAR_BauBabe_L);		
	Mdl_SetModelFatness	(self, 0);
	Mdl_ApplyOverlayMds	(self, "Humans_Babe.mds"); // Tired / Militia / Mage / Arrogance / Relaxed

	// ------ TA anmelden ------
	daily_routine 		= Rtn_Start_980;
};

FUNC VOID Rtn_Start_980 ()
{	
	TA_Sit_Throne		(08,00,12,00,"NW_SAGITTA_CAVE_IN_02");
    TA_Read_Bookstand	(12,00,18,00,"NW_SAGITTA_CAVE_IN_01B");
    TA_Potion_Alchemy	(18,00,22,00,"NW_SAGITTA_CAVE_IN_03");
	TA_Sit_Throne		(22,00,08,00,"NW_SAGITTA_CAVE_IN_02");
};