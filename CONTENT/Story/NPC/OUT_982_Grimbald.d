INSTANCE OUT_982_GRIMBALD (Npc_Default)
{
	// ------ NSC ------
	name 		= "Grimbald";
	guild 		= GIL_OUT;
	id 			= 982;
	voice 		= 7;
	flags       = 0;																	
	npctype		= NPCTYPE_MAIN;
	
	// ------ Attribute ------
	B_SetAttributesForLevel(self, 30);	
		
	// ------ Kampf-Taktik ------
	fight_tactic		= FAI_HUMAN_STRONG;
	
	// ------ Equippte Waffen ------																	
	EquipItem	(self, ITMW_REVIVED_1H_SWORD_01); 
	EquipItem	(self, ITRW_REVIVED_BOW_LONG_01);
	
	// ------ Inventory ------
	B_CreateAmbientInv 	(self);
		
	// ------ visuals ------																			
	B_SetNpcFullVisual (self, MALE, "Hum_Head_Psionic", Face_B_Grimbald, Body_B_Hum_Naked, Body_Black, Teeth_Normal, ITAR_REVIVED_LEATHER_M);
	Mdl_SetModelFatness	(self, 2);
	Mdl_ApplyOverlayMds	(self, "Humans_Relaxed.mds"); 

	// ------ TA anmelden ------
	daily_routine 		= Rtn_Start_982;
};

FUNC VOID Rtn_Start_982 ()
{	
	TA_Stand_Guarding 	(08,00,23,00,"NW_TROLLAREA_PATH_79"); 
    TA_Stand_Guarding	(23,00,08,00,"NW_TROLLAREA_PATH_79");
};
FUNC VOID Rtn_Jagd_982 ()
{	
	TA_RunToWP 	(08,00,23,00,"NW_TROLLAREA_PATH_81"); 
    TA_RunToWP	(23,00,08,00,"NW_TROLLAREA_PATH_81");
};
FUNC VOID Rtn_JagdOver_982 ()
{	
	TA_Stand_Guarding 	(08,00,23,00,"NW_TROLLAREA_PATH_79"); 
    TA_Stand_Guarding	(23,00,08,00,"NW_TROLLAREA_PATH_79");
};

