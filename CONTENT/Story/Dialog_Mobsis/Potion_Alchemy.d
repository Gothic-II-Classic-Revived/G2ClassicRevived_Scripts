
// ****************************************************
// POTIONALCHEMY_S1
// --------------
// Funktion wird durch Labortisch-Mobsi-Benutzung aufgerufen!
// benötigtes Item dafür: ItMi_Flask
// *****************************************************
FUNC VOID POTIONALCHEMY_S1 ()
{
	var C_NPC her; 	her = Hlp_GetNpc(PC_Hero); 
	
	if  (Hlp_GetInstanceID(self)==Hlp_GetInstanceID(her))
	{	
		HealthStart = FALSE;
		ManaStart = FALSE;
		SpecialStart = FALSE;
		SpecialHealth = FALSE;
		SpecialMana = FALSE;
		SpecialStr = FALSE;
		SpecialDex = FALSE;
		SpecialSpeed = FALSE;
		MixingStart = FALSE;
		BoozeStart = FALSE;
		TabakStart = FALSE;
		PotionMixMultiple = FALSE;
		PotionMakeMultiple = FALSE;
		self.aivar[AIV_INVINCIBLE]=TRUE;
		PLAYER_MOBSI_PRODUCTION	=	MOBSI_POTIONALCHEMY;
		Ai_ProcessInfos (her);
	};
}; 

//*******************************************************
//	PotionAlchemy Dialog abbrechen
//*******************************************************
INSTANCE PC_PotionAlchemy_End (C_Info)
{
	npc				= PC_Hero;
	nr				= 999;
	condition		= PC_PotionAlchemy_End_Condition;
	information		= PC_PotionAlchemy_End_Info;
	permanent		= TRUE;
	description		= DIALOG_ENDE; 
};

FUNC INT PC_PotionAlchemy_End_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (SpecialStart == FALSE)
	&& (MixingStart == FALSE)
	&& (SpecialHealth == FALSE)
	&& (SpecialMana == FALSE)
	&& (SpecialStr == FALSE)
	&& (SpecialDex == FALSE)
	&& (SpecialSpeed == FALSE)
	&& (BoozeStart == FALSE)
	&& (TabakStart == FALSE)
	&& (HealthStart == FALSE)
	&& (ManaStart == FALSE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_PotionAlchemy_End_Info()
{
	B_ENDPRODUCTIONDIALOG ();
};

//*******************************************************

INSTANCE PC_PotionAlchemy_Stop (C_Info)
{
	npc				= PC_Hero;
	nr				= 999;
	condition		= PC_PotionAlchemy_Stop_Condition;
	information		= PC_PotionAlchemy_Stop_Info;
	permanent		= TRUE;
	description		= DIALOG_BACK; 
};

FUNC INT PC_PotionAlchemy_Stop_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	== MOBSI_POTIONALCHEMY)
	&& ((PotionMakeMultiple == TRUE) || (PotionMixMultiple == TRUE))
	{	
		return TRUE;
	};
};
FUNC VOID PC_PotionAlchemy_Stop_Info()
{
	PotionMakeMultiple = FALSE;
	PotionMixMultiple = FALSE;
	Info_ClearChoices (PotionDialogue);
};


//*******************************************************
//*******************************************************

func void AlchemyCraft_NoIngredients()
{
	Print (PRINT_ProdItemsMissing);
	PC_PotionAlchemy_Stop_Info();
	//B_ENDPRODUCTIONDIALOG ();	
};

//*******************************************************
//	PotionAlchemy MIX POTIONS
//*******************************************************

func void AlchemyMixMultiple_Input(var int dialogue, var int item_instance)
{
	PotionInstance = item_instance;
	PotionDialogue = dialogue;
	PotionMixMultiple = TRUE;

	Info_ClearChoices (PotionDialogue);

	Info_AddChoice	(PotionDialogue, DIALOG_BACK, 		PC_PotionAlchemy_Stop_Info);
	Info_AddChoice	(PotionDialogue,"Make 10",			AlchemyMixMultiple_Make10);
	Info_AddChoice	(PotionDialogue,"Make 5",			AlchemyMixMultiple_Make5);
	Info_AddChoice	(PotionDialogue,"Make 2",			AlchemyMixMultiple_Make2);
	Info_AddChoice	(PotionDialogue,"Make 1",			AlchemyMixMultiple_Make1);
};

func void AlchemyMixMultiple_Logic(var int amount)
{
	if(PotionInstance == POTION_Health_02)
	{
		if (Npc_HasItems (hero, ITPO_REVIVED_HEALTH_01) 		>= amount * 2) 
		{
			Npc_RemoveInvItems (hero,ITPO_REVIVED_HEALTH_01, 	amount * 2);
			
			CreateInvItems	   (hero,ITPO_REVIVED_HEALTH_02,amount);  
			Print (PRINT_PotionMixSuccess);
		}
			else 
		{
			AlchemyCraft_NoIngredients();
		};	
	}
	else if(PotionInstance == POTION_Health_03)
	{
		if (Npc_HasItems (hero, ITPO_REVIVED_HEALTH_02) 	  	>= amount * 2) 
		{
			Npc_RemoveInvItems (hero,ITPO_REVIVED_HEALTH_02, 	amount * 2);
			
			CreateInvItems	   (hero,ITPO_REVIVED_HEALTH_03,amount);  
			Print (PRINT_PotionMixSuccess);
		}
			else 
		{
			AlchemyCraft_NoIngredients();
		};	
	}

	else if(PotionInstance == POTION_Mana_02)
	{
		if (Npc_HasItems (hero, ITPO_REVIVED_MANA_01) 	  		>= amount * 2) 
		{
			Npc_RemoveInvItems (hero,ITPO_REVIVED_MANA_01, 		amount * 2);
			
			CreateInvItems	   (hero,ITPO_REVIVED_MANA_02,amount);  
			Print (PRINT_PotionMixSuccess);
		}
			else 
		{
			AlchemyCraft_NoIngredients();
		};	
	}
	else if(PotionInstance == POTION_Mana_03)
	{
		if (Npc_HasItems (hero, ITPO_REVIVED_MANA_02) 	  		>= amount * 2) 
		{
			Npc_RemoveInvItems (hero,ITPO_REVIVED_MANA_02, 		amount * 2);
			
			CreateInvItems	   (hero,ITPO_REVIVED_MANA_03,amount);  
			Print (PRINT_PotionMixSuccess);
		}
			else 
		{
			AlchemyCraft_NoIngredients();
		};	
	}

	else if(PotionInstance == POTION_Speed_02)
	{
		if (Npc_HasItems (hero, ITPO_REVIVED_SPEED_01) 	  		>= amount * 2) 
		{
			Npc_RemoveInvItems (hero,ITPO_REVIVED_SPEED_01, 		amount * 2);
			
			CreateInvItems	   (hero,ITPO_REVIVED_SPEED_02,amount);  
			Print (PRINT_PotionMixSuccess);
		}
			else 
		{
			AlchemyCraft_NoIngredients();
		};	
	}
	else if(PotionInstance == POTION_Speed_03)
	{
		if (Npc_HasItems (hero, ITPO_REVIVED_SPEED_02) 	  		>= amount * 2) 
		{
			Npc_RemoveInvItems (hero,ITPO_REVIVED_SPEED_02, 		amount * 2);
			
			CreateInvItems	   (hero,ITPO_REVIVED_SPEED_03,amount);  
			Print (PRINT_PotionMixSuccess);
		}
			else 
		{
			AlchemyCraft_NoIngredients();
		};	
	};
	B_ENDPRODUCTIONDIALOG ();	
};

func void AlchemyMixMultiple_Make1()
{
	AlchemyMixMultiple_Logic(1);
};
func void AlchemyMixMultiple_Make2()
{
	AlchemyMixMultiple_Logic(2);
};
func void AlchemyMixMultiple_Make5()
{
	AlchemyMixMultiple_Logic(5);
};
func void AlchemyMixMultiple_Make10()
{
	AlchemyMixMultiple_Logic(10);
};

//*******************************************************
//	PotionAlchemy MAKE MULTIPLE
//*******************************************************

func void AlchemyCraftMultiple_Input(var int dialogue, var int item_instance)
{
	PotionInstance = item_instance;
	PotionDialogue = dialogue;
	PotionMakeMultiple = TRUE;
	Info_ClearChoices (PotionDialogue);

	Info_AddChoice	(PotionDialogue, DIALOG_BACK, 		PC_PotionAlchemy_Stop_Info);
	Info_AddChoice	(PotionDialogue,"Make 10",			AlchemyCraftMultiple_Make10);
	Info_AddChoice	(PotionDialogue,"Make 5",			AlchemyCraftMultiple_Make5);
	Info_AddChoice	(PotionDialogue,"Make 2",			AlchemyCraftMultiple_Make2);
	Info_AddChoice	(PotionDialogue,"Make 1",			AlchemyCraftMultiple_Make1);
};

func void LearnTobaccoBlend_AppleDouble()
{
	if (PLAYER_TALENT_TOBACCO[TOBACCO_AppleDouble] == FALSE)
	{
		PLAYER_TALENT_TOBACCO[TOBACCO_AppleDouble] = TRUE;

		PLAYER_TALENT_TOBACCO[TOBACCO_Weed_AppleDouble] = TRUE;
		Log_CreateTopic (TOPIC_Tobacco, LOG_NOTE);
		Npc_SetTalentSkill (hero, NPC_TALENT_TOBACCO, 1);
		Log_AddEntry(TOPIC_Tobacco,"Double apple tobacco, which can be used to roll stronger apple-taste reefers.\nRecipes:\n\n'Stronger apple Joint': 1 Swampweed and 1 Double apple tobacco.");
	};
};

func void LearnTobaccoBlend_Honey()
{
	if (PLAYER_TALENT_TOBACCO[TOBACCO_Honey] == FALSE)
	{
		PLAYER_TALENT_TOBACCO[TOBACCO_Honey] = TRUE;

		PLAYER_TALENT_TOBACCO[TOBACCO_Weed_Honey] = TRUE;
		Log_CreateTopic (TOPIC_Tobacco, LOG_NOTE);
		Npc_SetTalentSkill (hero, NPC_TALENT_TOBACCO, 1);
		Log_AddEntry(TOPIC_Tobacco,"Honey tobacco, which can be used to roll honey-taste reefers.\nRecipes:\n\n'Honey Joint': 1 Swampweed and 1 Honey tobacco.");
	};
};

func void LearnTobaccoBlend_Swampherb()
{
	if (PLAYER_TALENT_TOBACCO[TOBACCO_Swampweed] == FALSE)
	{
		PLAYER_TALENT_TOBACCO[TOBACCO_Swampweed] = TRUE;

		PLAYER_TALENT_TOBACCO[TOBACCO_Weed_Regular] = TRUE;
		PLAYER_TALENT_TOBACCO[TOBACCO_Weed_GreenNovice] = TRUE;
		PLAYER_TALENT_TOBACCO[TOBACCO_Weed_NorthernDark] = TRUE;
		PLAYER_TALENT_TOBACCO[TOBACCO_Weed_Dreamcall] = TRUE;
		PLAYER_TALENT_TOBACCO[TOBACCO_Weed_DreamcallStrong] = TRUE;
		Log_CreateTopic (TOPIC_Tobacco, LOG_NOTE);
		Npc_SetTalentSkill (hero, NPC_TALENT_TOBACCO, 1);
		Log_AddEntry(TOPIC_Tobacco,"Swampweed tobacco, which can be used to roll swampweed reefers.\nRecipes:\n\n'Joint': 1 Swampweed and 1 Swampweed tobacco.\n\n'Green Novice': 2 Swampweed, 1 Meadow Knotweed and 1 Swampweed tobacco.\n\n'Northern Dark': 1 Swampweed, 1 Swampweed tobacco and 1 Dark Mushroom.\n\n'Dreamcall': 1 Swampweed, 1 Swampweed tobacco and 1 Dark Mushroom.\n\n'Prepared Dreamcall': 1 Swampweed, 1 Swampweed tobacco and 1 Dark Mushroom.");
	};
};

func void LearnTobaccoBlend_Mushroom_01()
{
	if (PLAYER_TALENT_TOBACCO[TOBACCO_Mushroom] == FALSE)
	{
		PLAYER_TALENT_TOBACCO[TOBACCO_Mushroom] = TRUE;

		PLAYER_TALENT_TOBACCO[TOBACCO_Weed_Mushroom] = TRUE;
		Log_CreateTopic (TOPIC_Tobacco, LOG_NOTE);
		Npc_SetTalentSkill (hero, NPC_TALENT_TOBACCO, 1);
		Log_AddEntry(TOPIC_Tobacco,"Mushroom tobacco, which can be used to roll mushroom-taste reefers.\nRecipes:\n\n'Mushroom Joint': 1 Swampweed and 1 Mushroom tobacco.");
	};
};

func void AlchemyCraftMultiple_Logic(var int amount)
{
	if (HealthStart == TRUE)
	{
		if(PotionInstance == POTION_Health_01)
		{
			if (Npc_HasItems (hero, ItPl_Health_Herb_01) 		>= amount * 2) 
			&& (Npc_HasItems (hero, ItPl_Temp_Herb) 	  		>= amount) 
			{
				Npc_RemoveInvItems (hero,ItPl_Health_Herb_01,	amount * 2);
				Npc_RemoveInvItems (hero,ItPl_Temp_Herb, 		amount);
				
				CreateInvItems	   (hero,ITPO_REVIVED_HEALTH_01,amount);  
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == POTION_Health_02)
		{
			if (Npc_HasItems (hero, ItPl_Health_Herb_02) 		>= amount * 2) 
			&& (Npc_HasItems (hero, ItPl_Temp_Herb) 	  		>= amount) 
			{
				Npc_RemoveInvItems (hero,ItPl_Health_Herb_02,	amount * 2);
				Npc_RemoveInvItems (hero,ItPl_Temp_Herb, 		amount);
				
				CreateInvItems	   (hero,ITPO_REVIVED_HEALTH_02,amount);  
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == POTION_Health_03)
		{
			if (Npc_HasItems (hero, ItPl_Health_Herb_03) 		>= amount * 2) 
			&& (Npc_HasItems (hero, ItPl_Temp_Herb) 	  		>= amount) 
			{
				Npc_RemoveInvItems (hero,ItPl_Health_Herb_03,	amount * 2);
				Npc_RemoveInvItems (hero,ItPl_Temp_Herb, 		amount);
				
				CreateInvItems	   (hero,ITPO_REVIVED_HEALTH_03,amount);
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		};
	}
//****************************************************************************
	else if (ManaStart == TRUE)
	{
		if(PotionInstance == POTION_Mana_01)
		{
			if (Npc_HasItems (hero, ItPl_Mana_Herb_01) 			>= amount * 2) 
			&& (Npc_HasItems (hero, ItPl_Temp_Herb) 	  		>= amount) 
			{
				Npc_RemoveInvItems (hero,ItPl_Mana_Herb_01,		amount * 2);
				Npc_RemoveInvItems (hero,ItPl_Temp_Herb, 		amount);
				
				CreateInvItems	   (hero,ITPO_REVIVED_MANA_01,amount);  
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == POTION_Mana_02)
		{
			if (Npc_HasItems (hero, ItPl_Mana_Herb_02) 			>= amount * 2) 
			&& (Npc_HasItems (hero, ItPl_Temp_Herb) 	  		>= amount) 
			{
				Npc_RemoveInvItems (hero,ItPl_Mana_Herb_02,		amount * 2);
				Npc_RemoveInvItems (hero,ItPl_Temp_Herb, 		amount);
				
				CreateInvItems	   (hero,ITPO_REVIVED_MANA_02,amount);  
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == POTION_Mana_03)
		{
			if (Npc_HasItems (hero, ItPl_Mana_Herb_03) 			>= amount * 2) 
			&& (Npc_HasItems (hero, ItPl_Temp_Herb) 	  		>= amount) 
			{
				Npc_RemoveInvItems (hero,ItPl_Mana_Herb_03,		amount * 2);
				Npc_RemoveInvItems (hero,ItPl_Temp_Herb, 		amount);
				
				CreateInvItems	   (hero,ITPO_REVIVED_MANA_03,amount);  
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		};
	}
//****************************************************************************
	else if (SpecialStart == TRUE)
	{
		if(PotionInstance == POTION_Special_Experience)
		{
			if (Npc_HasItems (hero, ItAt_Sting) 		   				>= amount * 2) 
			&& (Npc_HasItems (hero, ITPO_REVIVED_BOOST_MASTER_01) 	   	>= amount) 
			&& (Npc_HasItems (hero, ItFo_Addon_Pfeffer_01) 				>= amount) 
			{
				Npc_RemoveInvItems (hero,ItAt_Sting,					amount * 2);
				Npc_RemoveInvItems (hero,ITPO_REVIVED_BOOST_MASTER_01,	amount);
				Npc_RemoveInvItems (hero,ItFo_Addon_Pfeffer_01,			amount);
				
				if (Knows_Bloodfly == TRUE)
				{
					CreateInvItems	   (hero,ItPo_Addon_Geist_02,amount);  
				}
				else
				{
					CreateInvItems	   (hero,ItPo_Addon_Geist_01,amount);  
				};
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == POTION_MegaDrink)
		{
			if (Npc_HasItems (hero, ItAt_DragonEgg_MIS) 		>= amount * 10) 
			&& (Npc_HasItems (hero, ItMi_DarkPearl)    			>= amount) 
			&& (Npc_HasItems (hero, ItMi_Sulfur)    			>= amount) 
			{
				Npc_RemoveInvItems (hero,ItAt_DragonEgg_MIS,	amount * 10);
				Npc_RemoveInvItems (hero,ItMi_DarkPearl,		amount);
				Npc_RemoveInvItems (hero,ItMi_Sulfur,			amount);
				
				CreateInvItems	   (hero,ItPo_MegaDrink,amount);  
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == POTION_Special_DragonDrink)
		{
			if (Npc_HasItems (hero, ItAt_DragonEgg_MIS) 		>= amount) 
			&& (Npc_HasItems (hero, ItMi_DarkPearl)    			>= amount) 
			&& (Npc_HasItems (hero, ItMi_Sulfur)    			>= amount) 
			{
				Npc_RemoveInvItems (hero,ItAt_DragonEgg_MIS,	amount);
				Npc_RemoveInvItems (hero,ItMi_DarkPearl,		amount);
				Npc_RemoveInvItems (hero,ItMi_Sulfur,			amount);
				
				CreateInvItems	   (hero,ItPo_DragonEggDrinkNeoras_MIS,amount);  
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == POTION_Perm_MASTER_01)
		{
			if (Npc_HasItems (hero, ItPl_Perm_Herb) 				>= amount) 
			&& (Npc_HasItems (hero, ITPO_REVIVED_BOOST_DEX_01) 	  	>= amount) 
			&& (Npc_HasItems (hero, ITPO_REVIVED_BOOST_STR_01) 	  	>= amount) 
			{
				Npc_RemoveInvItems (hero,ItPl_Perm_Herb,			amount);
				Npc_RemoveInvItems (hero,ITPO_REVIVED_BOOST_DEX_01, amount);
				Npc_RemoveInvItems (hero,ITPO_REVIVED_BOOST_STR_01, amount);
				
				CreateInvItems	   (hero,ITPO_REVIVED_BOOST_MASTER_01,amount);  
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == POTION_Perm_MASTER_02)
		{
			if (Npc_HasItems (hero, ItPl_Perm_Herb) 				>= amount) 
			&& (Npc_HasItems (hero, ITPO_REVIVED_BOOST_DEX_02) 	  	>= amount) 
			&& (Npc_HasItems (hero, ITPO_REVIVED_BOOST_STR_02) 	  	>= amount) 
			{
				Npc_RemoveInvItems (hero,ItPl_Perm_Herb,			amount);
				Npc_RemoveInvItems (hero,ITPO_REVIVED_BOOST_DEX_02, amount);
				Npc_RemoveInvItems (hero,ITPO_REVIVED_BOOST_STR_02, amount);
				
				CreateInvItems	   (hero,ITPO_REVIVED_BOOST_MASTER_02,amount);  
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == POTION_Perm_MASTER_03)
		{
			if (Npc_HasItems (hero, ItPl_Perm_Herb) 				>= amount) 
			&& (Npc_HasItems (hero, ITPO_REVIVED_BOOST_DEX_03) 	  	>= amount) 
			&& (Npc_HasItems (hero, ITPO_REVIVED_BOOST_STR_03) 	  	>= amount) 
			{
				Npc_RemoveInvItems (hero,ItPl_Perm_Herb,			amount);
				Npc_RemoveInvItems (hero,ITPO_REVIVED_BOOST_DEX_03, amount);
				Npc_RemoveInvItems (hero,ITPO_REVIVED_BOOST_STR_03, amount);
				
				CreateInvItems	   (hero,ITPO_REVIVED_BOOST_MASTER_03,amount);  
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		};
	}
//****************************************************************************
	else if (SpecialHealth == TRUE)
	{
		if(PotionInstance == POTION_Perm_HEALTH_01)
		{
			if (Npc_HasItems (hero, ITPO_REVIVED_HEALTH_01) 		>= amount * 2) 
			&& (Npc_HasItems (hero, ItPl_Perm_Herb) 	  			>= amount) 
			&& (Npc_HasItems (hero, ItPl_Health_Herb_03) 	  		>= amount) 
			{
				Npc_RemoveInvItems (hero,ITPO_REVIVED_HEALTH_01,	amount * 2);
				Npc_RemoveInvItems (hero,ItPl_Perm_Herb, 			amount);
				Npc_RemoveInvItems (hero,ItPl_Health_Herb_03, 		amount);
				
				CreateInvItems	   (hero,ITPO_REVIVED_BOOST_HEALTH_01,amount);  
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == POTION_Perm_HEALTH_02)
		{
			if (Npc_HasItems (hero, ITPO_REVIVED_HEALTH_02) 		>= amount * 2) 
			&& (Npc_HasItems (hero, ItPl_Perm_Herb) 	  			>= amount) 
			&& (Npc_HasItems (hero, ItPl_Health_Herb_03) 	  		>= amount) 
			{
				Npc_RemoveInvItems (hero,ITPO_REVIVED_HEALTH_02,	amount * 2);
				Npc_RemoveInvItems (hero,ItPl_Perm_Herb, 			amount);
				Npc_RemoveInvItems (hero,ItPl_Health_Herb_03, 		amount);
				
				CreateInvItems	   (hero,ITPO_REVIVED_BOOST_HEALTH_02,amount);  
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == POTION_Perm_HEALTH_03)
		{
			if (Npc_HasItems (hero, ITPO_REVIVED_HEALTH_03) 		>= amount * 2) 
			&& (Npc_HasItems (hero, ItPl_Perm_Herb) 	  			>= amount) 
			&& (Npc_HasItems (hero, ItPl_Health_Herb_03) 	  		>= amount) 
			{
				Npc_RemoveInvItems (hero,ITPO_REVIVED_HEALTH_03,	amount * 2);
				Npc_RemoveInvItems (hero,ItPl_Perm_Herb, 			amount);
				Npc_RemoveInvItems (hero,ItPl_Health_Herb_03, 		amount);
				
				CreateInvItems	   (hero,ITPO_REVIVED_BOOST_HEALTH_03,amount);  
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		};
	}
//****************************************************************************
	else if (SpecialMana == TRUE)
	{
		if(PotionInstance == POTION_Perm_MANA_01)
		{
			if (Npc_HasItems (hero, ITPO_REVIVED_MANA_01) 			>= amount * 2) 
			&& (Npc_HasItems (hero, ItPl_Perm_Herb) 	  			>= amount) 
			&& (Npc_HasItems (hero, ItPl_Mana_Herb_03) 	  			>= amount) 
			{
				Npc_RemoveInvItems (hero,ITPO_REVIVED_MANA_01,		amount * 2);
				Npc_RemoveInvItems (hero,ItPl_Perm_Herb, 			amount);
				Npc_RemoveInvItems (hero,ItPl_Mana_Herb_03, 		amount);
				
				CreateInvItems	   (hero,ITPO_REVIVED_BOOST_MANA_01,amount);  
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == POTION_Perm_MANA_02)
		{
			if (Npc_HasItems (hero, ITPO_REVIVED_MANA_02) 			>= amount * 2) 
			&& (Npc_HasItems (hero, ItPl_Perm_Herb) 	  			>= amount) 
			&& (Npc_HasItems (hero, ItPl_Mana_Herb_03) 	  			>= amount) 
			{
				Npc_RemoveInvItems (hero,ITPO_REVIVED_MANA_02,		amount * 2);
				Npc_RemoveInvItems (hero,ItPl_Perm_Herb, 			amount);
				Npc_RemoveInvItems (hero,ItPl_Mana_Herb_03, 		amount);
				
				CreateInvItems	   (hero,ITPO_REVIVED_BOOST_MANA_02,amount);  
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == POTION_Perm_MANA_03)
		{
			if (Npc_HasItems (hero, ITPO_REVIVED_MANA_03) 			>= amount * 2) 
			&& (Npc_HasItems (hero, ItPl_Perm_Herb) 	  			>= amount) 
			&& (Npc_HasItems (hero, ItPl_Mana_Herb_03) 	  			>= amount) 
			{
				Npc_RemoveInvItems (hero,ITPO_REVIVED_MANA_03,		amount * 2);
				Npc_RemoveInvItems (hero,ItPl_Perm_Herb, 			amount);
				Npc_RemoveInvItems (hero,ItPl_Mana_Herb_03, 		amount);
				
				CreateInvItems	   (hero,ITPO_REVIVED_BOOST_MANA_03,amount);  
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		};
	}
//****************************************************************************
	else if (SpecialStr == TRUE)
	{
		if(PotionInstance == POTION_Perm_STR_01)
		{
			if (Npc_HasItems (hero, ItPl_Strength_Herb_01) 			>= amount) 
			&& (Npc_HasItems (hero, ItPl_Temp_Herb) 	  			>= amount) 
			{
				Npc_RemoveInvItems (hero,ItPl_Strength_Herb_01,		amount);
				Npc_RemoveInvItems (hero,ItPl_Temp_Herb, 			amount);
				
				CreateInvItems	   (hero,ITPO_REVIVED_BOOST_STR_01,amount);  
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == POTION_Perm_STR_02)
		{
			if (Npc_HasItems (hero, ItPl_Strength_Herb_01) 			>= amount * 2) 
			&& (Npc_HasItems (hero, ItPl_Temp_Herb) 	  			>= amount) 
			{
				Npc_RemoveInvItems (hero,ItPl_Strength_Herb_01,		amount * 2);
				Npc_RemoveInvItems (hero,ItPl_Temp_Herb, 			amount);
				
				CreateInvItems	   (hero,ITPO_REVIVED_BOOST_STR_02,amount);  
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == POTION_Perm_STR_03)
		{
			if (Npc_HasItems (hero, ItPl_Strength_Herb_01) 			>= amount * 3) 
			&& (Npc_HasItems (hero, ItPl_Temp_Herb) 	  			>= amount) 
			{
				Npc_RemoveInvItems (hero,ItPl_Strength_Herb_01,		amount * 3);
				Npc_RemoveInvItems (hero,ItPl_Temp_Herb, 			amount);
				
				CreateInvItems	   (hero,ITPO_REVIVED_BOOST_STR_03,amount);  
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		};
	}
//****************************************************************************
	else if (SpecialDex == TRUE)
	{
		if(PotionInstance == POTION_Perm_DEX_01)
		{
			if (Npc_HasItems (hero, ItPl_Dex_Herb_01) 				>= amount) 
			&& (Npc_HasItems (hero, ItPl_Temp_Herb) 	  			>= amount) 
			{
				Npc_RemoveInvItems (hero,ItPl_Dex_Herb_01,			amount);
				Npc_RemoveInvItems (hero,ItPl_Temp_Herb, 			amount);
				
				CreateInvItems	   (hero,ITPO_REVIVED_BOOST_DEX_01,amount);  
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == POTION_Perm_DEX_02)
		{
			if (Npc_HasItems (hero, ItPl_Dex_Herb_01) 				>= amount * 2) 
			&& (Npc_HasItems (hero, ItPl_Temp_Herb) 	  			>= amount) 
			{
				Npc_RemoveInvItems (hero,ItPl_Dex_Herb_01,			amount * 2);
				Npc_RemoveInvItems (hero,ItPl_Temp_Herb, 			amount);
				
				CreateInvItems	   (hero,ITPO_REVIVED_BOOST_DEX_02,amount);  
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == POTION_Perm_DEX_03)
		{
			if (Npc_HasItems (hero, ItPl_Dex_Herb_01) 				>= amount * 3) 
			&& (Npc_HasItems (hero, ItPl_Temp_Herb) 	  			>= amount) 
			{
				Npc_RemoveInvItems (hero,ItPl_Dex_Herb_01,			amount * 3);
				Npc_RemoveInvItems (hero,ItPl_Temp_Herb, 			amount);
				
				CreateInvItems	   (hero,ITPO_REVIVED_BOOST_DEX_03,amount);  
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		};
	}
//****************************************************************************
	else if (SpecialSpeed == TRUE)
	{
		if(PotionInstance == POTION_SPEED_01)
		{
			if (Npc_HasItems (hero, ItPl_Speed_Herb_01) 		>= amount) 
			&& (Npc_HasItems (hero, ItPl_Temp_Herb) 	  		>= amount) 
			{
				Npc_RemoveInvItems (hero,ItPl_Speed_Herb_01,	amount);
				Npc_RemoveInvItems (hero,ItPl_Temp_Herb, 		amount);
				
				CreateInvItems	   (hero,ITPO_REVIVED_SPEED_01,amount);  
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == POTION_SPEED_02)
		{
			if (Npc_HasItems (hero, ItPl_Speed_Herb_01) 		>= amount * 2) 
			&& (Npc_HasItems (hero, ItPl_Temp_Herb) 	  		>= amount) 
			{
				Npc_RemoveInvItems (hero,ItPl_Speed_Herb_01,	amount * 2);
				Npc_RemoveInvItems (hero,ItPl_Temp_Herb, 		amount);
				
				CreateInvItems	   (hero,ITPO_REVIVED_SPEED_02,amount);  
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == POTION_SPEED_03)
		{
			if (Npc_HasItems (hero, ItPl_Speed_Herb_01) 		>= amount * 3) 
			&& (Npc_HasItems (hero, ItPl_Temp_Herb) 	  		>= amount) 
			{
				Npc_RemoveInvItems (hero,ItPl_Speed_Herb_01,	amount * 3);
				Npc_RemoveInvItems (hero,ItPl_Temp_Herb, 		amount);
				
				CreateInvItems	   (hero,ITPO_REVIVED_SPEED_03,amount);  
				Print (PRINT_AlchemySuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		};
	}
//****************************************************************************
	else if (BoozeStart == TRUE)
	{
		if(PotionInstance == BOOZE_LouHammer)
		{
			if (Npc_HasItems (self, ItPl_Beet) 						>= amount * 2)
			&& (Npc_HasItems (self, ItPl_SwampHerb)					>= amount)
			&& (Npc_HasItems (self, ItAt_SharkTeeth)				>= amount)
			&& (Npc_HasItems (self, ItFo_Addon_Rum) 				>= amount)
			{
				Npc_RemoveInvItems (self, ItPl_Beet,				amount * 2);
				Npc_RemoveInvItems (self, ItPl_SwampHerb,			amount);
				Npc_RemoveInvItems (self, ItAt_SharkTeeth,			amount);
				Npc_RemoveInvItems (self, ItFo_Addon_Rum,			amount);
				
				CreateInvItems	   (hero,ItFo_Addon_LousHammer,		amount);  
				Print (PRINT_BoozeSuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == BOOZE_LouHammerDouble)
		{
			if (Npc_HasItems (self, ItPl_Beet)						>= amount * 2)
			&& (Npc_HasItems (self, ItPl_SwampHerb) 				>= amount)
			&& (Npc_HasItems (self, ItAt_SharkTeeth)				>= amount)
			&& (Npc_HasItems (self, ItFo_Addon_LousHammer) 			>= amount)
			{
				Npc_RemoveInvItems (self, ItPl_Beet,				amount * 2);
				Npc_RemoveInvItems (self, ItPl_SwampHerb,			amount);
				Npc_RemoveInvItems (self, ItAt_SharkTeeth,			amount);
				Npc_RemoveInvItems (self, ItFo_Addon_LousHammer,	amount);
				
				CreateInvItems	   (hero,ItFo_Addon_SchlafHammer,		amount);  
				Print (PRINT_BoozeSuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == BOOZE_FastHerring)
		{
			if (Npc_HasItems (self, ItFo_Fish)						>= amount)
			&& (Npc_HasItems (self, ItPl_Speed_Herb_01) 			>= amount)
			&& (Npc_HasItems (self, ItFo_Addon_Rum)					>= amount)
			{
				Npc_RemoveInvItems (self, ItFo_Fish,				amount);
				Npc_RemoveInvItems (self, ItPl_Speed_Herb_01,		amount);
				Npc_RemoveInvItems (self, ItFo_Addon_Rum,			amount);
				
				CreateInvItems	   (hero,ItFo_Addon_SchnellerHering,		amount);  
				Print (PRINT_BoozeSuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == BOOZE_TurnipBooze)
		{
			if (Npc_HasItems (self, ItPl_Beet) 						>= amount * 4)
			&& (Npc_HasItems (self, ItFo_Beer)						>= amount)
			&& (Npc_HasItems (self, ItAt_CrawlerMandibles)			>= amount)
			{
				Npc_RemoveInvItems (self, ItPl_Beet,				amount * 4);
				Npc_RemoveInvItems (self, ItFo_Beer,				amount);
				Npc_RemoveInvItems (self, ItAt_CrawlerMandibles,	amount);
				
				CreateInvItems	   (hero,ITFO_REVIVED_TURNIPBOOZE,		amount);  
				Print (PRINT_BoozeSuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == BOOZE_VinoBooze)
		{
			if (Npc_HasItems (self, ITPL_REVIVED_BERRIES) 			>= amount * 4)
			&& (Npc_HasItems (self, ItFo_Apple)						>= amount * 2)
			&& (Npc_HasItems (self, ITFO_REVIVED_PEAR)				>= amount * 2)
			&& (Npc_HasItems (self, ItAt_Wing) 						>= amount)
			{
				Npc_RemoveInvItems (self, ITPL_REVIVED_BERRIES,		amount * 4);
				Npc_RemoveInvItems (self, ItFo_Apple,				amount * 2);
				Npc_RemoveInvItems (self, ITFO_REVIVED_PEAR,		amount * 2);
				Npc_RemoveInvItems (self, ItAt_Wing,				amount);
				
				CreateInvItems	   (hero,ITFO_REVIVED_VINOBOOZE,	amount);  
				Print (PRINT_BoozeSuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == BOOZE_MageWine)
		{
			if (Npc_HasItems (self, ITPL_REVIVED_GRAPES) 			>= amount * 4)
			&& (Npc_HasItems (self, ItAt_Sting)						>= amount)
			{
				Npc_RemoveInvItems (self, ITPL_REVIVED_GRAPES,		amount * 4);
				Npc_RemoveInvItems (self, ItAt_Sting,				amount);
				
				CreateInvItems	   (hero,ITFO_REVIVED_MAGEWINE,		amount);  
				Print (PRINT_BoozeSuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == BOOZE_MonsterDrink)
		{
			if (Npc_HasItems (self, ItPl_Perm_Herb) 			>= amount * 2)
			&& (Npc_HasItems (self, ItAt_TrollTooth)			>= amount * 2)
			&& (Npc_HasItems (self, ItAt_Teeth)					>= amount * 4)
			&& (Npc_HasItems (self, ItAt_Claw) 					>= amount * 4)
			{
				Npc_RemoveInvItems (self, ItPl_Perm_Herb,		amount * 2);
				Npc_RemoveInvItems (self, ItAt_TrollTooth,		amount * 2);
				Npc_RemoveInvItems (self, ItAt_Teeth,			amount * 4);
				Npc_RemoveInvItems (self, ItAt_Claw,			amount * 4);
				
				CreateInvItems	   (hero,ITFO_REVIVED_MONSTERDRINK,amount);  
				Print (PRINT_BoozeSuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == BOOZE_RiceSchnaps)
		{
			if (Npc_HasItems (self, ITPL_REVIVED_RICEPLANT) 	>= amount * 4)
			&& (Npc_HasItems (self, ItAt_LurkerClaw)			>= amount)
			{
				Npc_RemoveInvItems (self, ITPL_REVIVED_RICEPLANT,amount * 4);
				Npc_RemoveInvItems (self, ItAt_LurkerClaw,		amount);
				
				CreateInvItems	   (hero,ITFO_REVIVED_RICEBOOZE,amount);  
				Print (PRINT_BoozeSuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == BOOZE_Mead)
		{
			if (Npc_HasItems (self, ITFO_REVIVED_HONEY) 		>= amount * 2)
			&& (Npc_HasItems (self, ItAt_BugMandibles)			>= amount)
			{
				Npc_RemoveInvItems (self, ITFO_REVIVED_HONEY,	amount * 2);
				Npc_RemoveInvItems (self, ItAt_BugMandibles,	amount);
				
				CreateInvItems	   (hero,ITFO_REVIVED_MEAD,		amount);  
				Print (PRINT_BoozeSuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		};
	}
//****************************************************************************
	else if (TabakStart == TRUE)
	{
		if(PotionInstance == TOBACCO_Weed_Regular)
		{
			if (Npc_HasItems (self, ItPl_SwampHerb) 			>= amount)
			&& (Npc_HasItems (self, ItMi_SumpfTabak)			>= amount)
			{
				Npc_RemoveInvItems (hero,ItPl_SwampHerb, 		amount);
				Npc_RemoveInvItems (hero,ItMi_SumpfTabak, 		amount);
				
				CreateInvItems	   (hero,ITMI_REVIVED_JOINT_REGULAR,amount);  
				Print (PRINT_TabakSuccessREVIVED);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == TOBACCO_Weed_Apple)
		{
			if (Npc_HasItems (self, ItPl_SwampHerb) 			>= amount)
			&& (Npc_HasItems (self, ItMi_ApfelTabak)			>= amount)
			{
				Npc_RemoveInvItems (hero,ItPl_SwampHerb, 		amount);
				Npc_RemoveInvItems (hero,ItMi_ApfelTabak, 		amount);
				
				CreateInvItems	   (hero,ITMI_REVIVED_JOINT_APPLE,amount);  
				Print (PRINT_TabakSuccessREVIVED);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == TOBACCO_Weed_AppleDouble)
		{
			if (Npc_HasItems (self, ItPl_SwampHerb) 			>= amount)
			&& (Npc_HasItems (self, ItMi_DoppelTabak)			>= amount)
			{
				Npc_RemoveInvItems (hero,ItPl_SwampHerb, 		amount);
				Npc_RemoveInvItems (hero,ItMi_DoppelTabak, 		amount);
				
				CreateInvItems	   (hero,ITMI_REVIVED_JOINT_APPLEDOUBLE,amount);  
				Print (PRINT_TabakSuccessREVIVED);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == TOBACCO_Weed_Honey)
		{
			if (Npc_HasItems (self, ItPl_SwampHerb) 			>= amount)
			&& (Npc_HasItems (self, ItMi_Honigtabak)			>= amount)
			{
				Npc_RemoveInvItems (hero,ItPl_SwampHerb, 		amount);
				Npc_RemoveInvItems (hero,ItMi_Honigtabak, 		amount);
				
				CreateInvItems	   (hero,ITMI_REVIVED_JOINT_HONEY,amount);  
				Print (PRINT_TabakSuccessREVIVED);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == TOBACCO_Weed_Mushroom)
		{
			if (Npc_HasItems (self, ItPl_SwampHerb) 			>= amount)
			&& (Npc_HasItems (self, ItMi_PilzTabak)				>= amount)
			{
				Npc_RemoveInvItems (hero,ItPl_SwampHerb, 		amount);
				Npc_RemoveInvItems (hero,ItMi_PilzTabak, 		amount);
				
				CreateInvItems	   (hero,ITMI_REVIVED_JOINT_MUSHROOM,amount);  
				Print (PRINT_TabakSuccessREVIVED);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == TOBACCO_Weed_GreenNovice)
		{
			if (Npc_HasItems (hero, ItPl_SwampHerb) >= amount * 2)
			&& (Npc_HasItems (self, ItMi_SumpfTabak)>= amount)
			&& (Npc_HasItems (hero, ItPl_Temp_Herb) >= amount)
			{
				Npc_RemoveInvItems (hero, ItPl_SwampHerb, amount * 2);
				Npc_RemoveInvItems (hero, ItMi_SumpfTabak,amount);
				Npc_RemoveInvItems (hero, ItPl_Temp_Herb, amount);
				CreateInvItems (hero, ITMI_REVIVED_JOINT_GREENNOVICE, amount);
				Print (PRINT_TabakSuccessREVIVED);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == TOBACCO_Weed_NorthernDark)
		{
			if (Npc_HasItems (self, ItPl_SwampHerb) 			>= amount)
			&& (Npc_HasItems (self, ItMi_SumpfTabak) 			>= amount)
			&& (Npc_HasItems (self, ItPl_Mushroom_01)			>= amount)
			{
				Npc_RemoveInvItems (hero,ItPl_SwampHerb, 			amount);
				Npc_RemoveInvItems (hero,ItMi_SumpfTabak, 			amount);
				Npc_RemoveInvItems (hero,ItPl_Mushroom_01, 			amount);
				
				CreateInvItems	   (hero,ITMI_REVIVED_JOINT_NORTHDARK,amount);  
				Print (PRINT_TabakSuccessREVIVED);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == TOBACCO_Weed_Dreamcall)
		{
			if (Npc_HasItems (self, ItPl_SwampHerb) 			>= amount)
			&& (Npc_HasItems (self, ItMi_SumpfTabak) 			>= amount)
			&& (Npc_HasItems (self, ItPl_Mushroom_01)			>= amount)
			{
				Npc_RemoveInvItems (hero,ItPl_SwampHerb, 			amount);
				Npc_RemoveInvItems (hero,ItMi_SumpfTabak, 			amount);
				Npc_RemoveInvItems (hero,ItPl_Mushroom_01, 		amount);
				
				CreateInvItems	   (hero,ITMI_REVIVED_JOINT_DREAMCALL,amount);  
				Print (PRINT_TabakSuccessREVIVED);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == TOBACCO_Weed_DreamcallStrong)
		{
			if (Npc_HasItems (self, ItPl_SwampHerb) 			>= amount)
			&& (Npc_HasItems (self, ItMi_SumpfTabak) 			>= amount)
			&& (Npc_HasItems (self, ItPl_Mushroom_01)			>= amount)
			{
				Npc_RemoveInvItems (hero,ItPl_SwampHerb, 			amount);
				Npc_RemoveInvItems (hero,ItMi_SumpfTabak, 			amount);
				Npc_RemoveInvItems (hero,ItPl_Mushroom_01,	 		amount);
				
				CreateInvItems	   (hero,ITMI_REVIVED_JOINT_DREAMCALL_02,amount);  
				Print (PRINT_TabakSuccessREVIVED);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};	
		}
		else if(PotionInstance == TOBACCO_AppleDouble)
		{
			if (Npc_HasItems (self, ITFO_REVIVED_APPLE_01) 			>= amount)
			&& (Npc_HasItems (self, ItMi_ApfelTabak) 				>= amount)
			{
				Npc_RemoveInvItems (hero,ITFO_REVIVED_APPLE_01, 		amount);
				Npc_RemoveInvItems (hero,ItMi_ApfelTabak, 				amount);
				
				CreateInvItems	   (hero,ItMi_DoppelTabak,amount);
				LearnTobaccoBlend_AppleDouble();
				Print (PRINT_TabakSuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};
		}
		else if(PotionInstance == TOBACCO_Honey)
		{
			if (Npc_HasItems (self, ITFO_REVIVED_HONEY) 			>= amount)
			&& (Npc_HasItems (self, ItMi_ApfelTabak) 				>= amount)
			{
				Npc_RemoveInvItems (hero,ITFO_REVIVED_HONEY, 		amount);
				Npc_RemoveInvItems (hero,ItMi_ApfelTabak, 			amount);
				
				CreateInvItems	   (hero,ItMi_Honigtabak,amount);
				LearnTobaccoBlend_Honey();
				Print (PRINT_TabakSuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};
		}
		else if(PotionInstance == TOBACCO_Swampweed)
		{
			if (Npc_HasItems (self, ItPl_SwampHerb) 				>= amount)
			&& (Npc_HasItems (self, ItMi_ApfelTabak) 				>= amount)
			{
				Npc_RemoveInvItems (hero,ItPl_SwampHerb, 			amount);
				Npc_RemoveInvItems (hero,ItMi_ApfelTabak, 			amount);
				
				CreateInvItems	   (hero,ItMi_SumpfTabak,amount);
				LearnTobaccoBlend_Swampherb();
				Print (PRINT_TabakSuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};
		}
		else if(PotionInstance == TOBACCO_Mushroom)
		{
			if (Npc_HasItems (self, ItPl_Mushroom_01) 		>= amount)
			&& (Npc_HasItems (self, ItMi_ApfelTabak) 				>= amount)
			{
				Npc_RemoveInvItems (hero,ItPl_Mushroom_01, amount);
				Npc_RemoveInvItems (hero,ItMi_ApfelTabak, 			amount);
				
				CreateInvItems	   (hero,ItMi_PilzTabak,amount);
				LearnTobaccoBlend_Mushroom_01();
				Print (PRINT_TabakSuccess);
			}
				else 
			{
				AlchemyCraft_NoIngredients();
			};
		};
	};
	B_ENDPRODUCTIONDIALOG ();	
};

func void AlchemyCraftMultiple_Make1()
{
	AlchemyCraftMultiple_Logic(1);
};
func void AlchemyCraftMultiple_Make2()
{
	AlchemyCraftMultiple_Logic(2);
};
func void AlchemyCraftMultiple_Make5()
{
	AlchemyCraftMultiple_Logic(5);
};
func void AlchemyCraftMultiple_Make10()
{
	AlchemyCraftMultiple_Logic(10);
};


//****************************************************************************
//****************************************************************************
//			EYE OF INNOS
//			EYE OF INNOS
//			EYE OF INNOS
//****************************************************************************
//****************************************************************************

INSTANCE PC_Charge_InnosEye (C_INFO)
{
	nr       		= 1;
	npc				= PC_Hero;
	condition		= PC_Charge_InnosEye_Condition;
	information		= PC_Charge_InnosEye_Info;
	permanent		= TRUE;
	description		= "Recharge the Eye of Innos"; 
};
FUNC INT PC_Charge_InnosEye_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (PLAYER_TALENT_ALCHEMY[CHARGE_INNOSEYE] == TRUE)
	&& (Npc_HasItems (hero, ITAM_REVIVED_INNOSEYE_DISCHARGED) >= 1))
	&& (BoozeStart == FALSE)
	&& (TabakStart == FALSE)
	&& (HealthStart == FALSE)
	&& (ManaStart == FALSE)
	&& (SpecialStart == FALSE)
	&& (MixingStart == FALSE)
	&& (SpecialDex == FALSE)
	&& (SpecialStr == FALSE)
	&& (SpecialSpeed == FALSE)
	{		
		return TRUE;
	};
};
FUNC VOID PC_Charge_InnosEye_Info ()
{
	if 	(
			(
				(Npc_HasItems (hero, ITAT_REVIVED_DRAGONHEART_ICE) 				>= 1)
				|| 		(Npc_HasItems (hero, ITAT_REVIVED_DRAGONHEART_ROCK)		>= 1)
				|| 		(Npc_HasItems (hero, ITAT_REVIVED_DRAGONHEART_FIRE)		>= 1)
				|| 		(Npc_HasItems (hero, ITAT_REVIVED_DRAGONHEART_SWAMP)	>= 1)
				|| 		(Npc_HasItems (hero, ITAT_REVIVED_DRAGONHEART_UNDEAD)	>= 1)	
			)
			&& 		(Npc_HasItems (hero, ITAM_REVIVED_INNOSEYE_DISCHARGED) >= 1)
		) 
	{
		if 		(Npc_HasItems (hero, ITAT_REVIVED_DRAGONHEART_SWAMP		)	>= 1){Npc_RemoveInvItems (hero,ITAT_REVIVED_DRAGONHEART_SWAMP,	1);}
		else if	(Npc_HasItems (hero, ITAT_REVIVED_DRAGONHEART_ROCK		) 	>= 1){Npc_RemoveInvItems (hero,ITAT_REVIVED_DRAGONHEART_ROCK,	1);}
		else if	(Npc_HasItems (hero, ITAT_REVIVED_DRAGONHEART_FIRE		) 	>= 1){Npc_RemoveInvItems (hero,ITAT_REVIVED_DRAGONHEART_FIRE,	1);}
		else if	(Npc_HasItems (hero, ITAT_REVIVED_DRAGONHEART_ICE		) 	>= 1){Npc_RemoveInvItems (hero,ITAT_REVIVED_DRAGONHEART_ICE,	1);}
		else if	(Npc_HasItems (hero, ITAT_REVIVED_DRAGONHEART_UNDEAD	) 	>= 1){Npc_RemoveInvItems (hero,ITAT_REVIVED_DRAGONHEART_UNDEAD,	1);};
	
		Npc_RemoveInvItems (hero, ITAM_REVIVED_INNOSEYE_DISCHARGED, 1);
		
		CreateInvItems	   (hero,ITAM_REVIVED_INNOSEYE,1);  
		
		Print (PRINT_AlchemySuccessInnoseye);
	}
	else 
	{
		PotionDialogue = PC_Charge_InnosEye;

		Print (PRINT_ProdItemsMissing);
		PC_PotionAlchemy_Stop_Info();
	};	
	B_ENDPRODUCTIONDIALOG ();
};


//****************************************************************************
//****************************************************************************
//			HEALTH POTIONS
//			HEALTH POTIONS
//			HEALTH POTIONS
//****************************************************************************
//****************************************************************************

//----------------------
INSTANCE PC_Health_Start (C_Info)
{
	npc				= PC_Hero;
	nr				= 2;
	condition		= PC_Health_Start_Condition;
	information		= PC_Health_Start_Info;
	permanent		= TRUE;
	description		= "Brew healing potions"; 
};

FUNC INT PC_Health_Start_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (SpecialStart == FALSE)
	&& (MixingStart == FALSE)
	&& (SpecialHealth == FALSE)
	&& (SpecialMana == FALSE)
	&& (SpecialStr == FALSE)
	&& (SpecialDex == FALSE)
	&& (SpecialSpeed == FALSE)
	&& (BoozeStart == FALSE)
	&& (TabakStart == FALSE)
	&& (HealthStart == FALSE)
	&& (ManaStart == FALSE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_Health_Start_Info()
{
	HealthStart = TRUE;
};
//*******************************************************
INSTANCE PC_Health_Stop (C_Info)
{
	npc				= PC_Hero;
	nr				= 99;
	condition		= PC_Health_Stop_Condition;
	information		= PC_Health_Stop_Info;
	permanent		= TRUE;
	description		= DIALOG_BACK; 
};

FUNC INT PC_Health_Stop_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (HealthStart == TRUE)
	{	
		return TRUE;
	};
};
FUNC VOID PC_Health_Stop_Info()
{
	HealthStart = FALSE;
};
//*******************************************************
INSTANCE PC_ITPO_REVIVED_HEALTH_01 (C_INFO)
{
	nr       		= 1;
	npc				= PC_Hero;
	condition		= PC_ITPO_REVIVED_HEALTH_01_Condition;
	information		= PC_ITPO_REVIVED_HEALTH_01_Info;
	permanent		= TRUE;
	description		= "Essence of healing (2 healing plants, 1 meadow knotweed)"; 
};

FUNC INT PC_ITPO_REVIVED_HEALTH_01_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (PLAYER_TALENT_ALCHEMY[POTION_Health_01] == TRUE))
	&& (HealthStart == TRUE)
	{		
			return TRUE;
	};

};

FUNC VOID PC_ITPO_REVIVED_HEALTH_01_Info ()
{
	AlchemyCraftMultiple_Input(PC_ITPO_REVIVED_HEALTH_01, POTION_Health_01);
};
//*******************************************************
INSTANCE PC_ITPO_REVIVED_HEALTH_02 (C_INFO)
{
	nr       		= 2;
	npc				= PC_Hero;
	condition		= PC_ITPO_REVIVED_HEALTH_02_Condition;
	information		= PC_ITPO_REVIVED_HEALTH_02_Info;
	permanent		= TRUE;
	description		= "Extract of healing (2 healing herbs, 1 meadow knotweed)"; 
};

FUNC INT PC_ITPO_REVIVED_HEALTH_02_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)  
	&& (PLAYER_TALENT_ALCHEMY[POTION_Health_02] == TRUE))
	&& (HealthStart == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ITPO_REVIVED_HEALTH_02_Info ()
{
	AlchemyCraftMultiple_Input(PC_ITPO_REVIVED_HEALTH_02, POTION_Health_02);
};
//*******************************************************
INSTANCE PC_ITPO_REVIVED_HEALTH_03 (C_INFO)
{
	nr       		= 3;
	npc				= PC_Hero;
	condition		= PC_ITPO_REVIVED_HEALTH_03_Condition;
	information		= PC_ITPO_REVIVED_HEALTH_03_Info;
	permanent		= TRUE;
	description		= "Elixir of healing (2 healing roots, 1 meadow knotweed)"; 
};
FUNC INT PC_ITPO_REVIVED_HEALTH_03_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)  
	&& (PLAYER_TALENT_ALCHEMY[POTION_Health_03] == TRUE))
	&& (HealthStart == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ITPO_REVIVED_HEALTH_03_Info ()
{
	AlchemyCraftMultiple_Input(PC_ITPO_REVIVED_HEALTH_03, POTION_Health_03);
};
//*******************************************************
INSTANCE PC_ItPo_Health_04 (C_INFO)
{
	nr       		= 4;
	npc				= PC_Hero;
	condition		= PC_ItPo_Health_04_Condition;
	information		= PC_ItPo_Health_04_Info;
	permanent		= TRUE;
	description		= "Pure life energy (3 essences of healing, 1 meadow knotweed)"; 
};
FUNC INT PC_ItPo_Health_04_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)  
	&& (PLAYER_TALENT_ALCHEMY[POTION_Health_04] == TRUE))
	&& (HealthStart == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ItPo_Health_04_Info ()
{
	if (Npc_HasItems (hero, ITPO_REVIVED_HEALTH_01) >= 3) 
	&& (Npc_HasItems (hero, ItPl_Temp_Herb) 	  	>= 1) 
	{
		Npc_RemoveInvItems (hero,ITPO_REVIVED_HEALTH_01,3);
		Npc_RemoveInvItems (hero,ItPl_Temp_Herb	  	,1);
		
		CreateInvItems	   (hero,ItPo_Health_Addon_04,1);  
		Print (PRINT_AlchemySuccess);
	}
		else 
	{
		PotionDialogue = PC_ItPo_Health_04;
		
		Print (PRINT_ProdItemsMissing);
		PC_PotionAlchemy_Stop_Info();
	};	
	//B_ENDPRODUCTIONDIALOG ();		
};


//****************************************************************************
//****************************************************************************
//			MANA POTIONS
//			MANA POTIONS
//			MANA POTIONS
//****************************************************************************
//****************************************************************************

//----------------------
INSTANCE PC_Mana_Start (C_Info)
{
	npc				= PC_Hero;
	nr				= 3;
	condition		= PC_Mana_Start_Condition;
	information		= PC_Mana_Start_Info;
	permanent		= TRUE;
	description		= "Brew mana potions"; 
};

FUNC INT PC_Mana_Start_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (SpecialStart == FALSE)
	&& (MixingStart == FALSE)
	&& (SpecialHealth == FALSE)
	&& (SpecialMana == FALSE)
	&& (SpecialStr == FALSE)
	&& (SpecialDex == FALSE)
	&& (SpecialSpeed == FALSE)
	&& (BoozeStart == FALSE)
	&& (TabakStart == FALSE)
	&& (HealthStart == FALSE)
	&& (ManaStart == FALSE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_Mana_Start_Info()
{
	ManaStart = TRUE;
};
//*******************************************************
INSTANCE PC_Mana_Stop (C_Info)
{
	npc				= PC_Hero;
	nr				= 99;
	condition		= PC_Mana_Stop_Condition;
	information		= PC_Mana_Stop_Info;
	permanent		= TRUE;
	description		= DIALOG_BACK; 
};

FUNC INT PC_Mana_Stop_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (ManaStart == TRUE)
	{	
		return TRUE;
	};
};
FUNC VOID PC_Mana_Stop_Info()
{
	ManaStart = FALSE;
};
//*******************************************************
INSTANCE PC_ITPO_REVIVED_MANA_01 (C_INFO)
{
	nr       		= 1;
	npc				= PC_Hero;
	condition		= PC_ITPO_REVIVED_MANA_01_Condition;
	information		= PC_ITPO_REVIVED_MANA_01_Info;
	permanent		= TRUE;
	description		= "Mana essence (2 fire nettles, 1 meadow knotweed)"; 
};

FUNC INT PC_ITPO_REVIVED_MANA_01_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (PLAYER_TALENT_ALCHEMY[POTION_Mana_01] == TRUE))
	&& (ManaStart == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ITPO_REVIVED_MANA_01_Info ()
{
	AlchemyCraftMultiple_Input(PC_ITPO_REVIVED_MANA_01, POTION_Mana_01);
};

//*******************************************************
INSTANCE PC_ITPO_REVIVED_MANA_02 (C_INFO)
{
	nr       		= 2;
	npc				= PC_Hero;
	condition		= PC_ITPO_REVIVED_MANA_02_Condition;
	information		= PC_ITPO_REVIVED_MANA_02_Info;
	permanent		= TRUE;
	description		= "Mana extract (2 fireweeds, 1 meadow knotweed) "; 
};
FUNC INT PC_ITPO_REVIVED_MANA_02_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (PLAYER_TALENT_ALCHEMY[POTION_Mana_02] == TRUE))
	&& (ManaStart == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ITPO_REVIVED_MANA_02_Info ()
{
	AlchemyCraftMultiple_Input(PC_ITPO_REVIVED_MANA_02, POTION_Mana_02);
};
//*******************************************************
INSTANCE PC_ITPO_REVIVED_MANA_03 (C_INFO)
{
	nr       		= 3;
	npc				= PC_Hero;
	condition		= PC_ITPO_REVIVED_MANA_03_Condition;
	information		= PC_ITPO_REVIVED_MANA_03_Info;
	permanent		= TRUE;
	description		= "Mana elixir (2 fire roots, 1 meadow knotweed)"; 
};

FUNC INT PC_ITPO_REVIVED_MANA_03_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (PLAYER_TALENT_ALCHEMY[POTION_Mana_03] == TRUE))
	&& (ManaStart == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ITPO_REVIVED_MANA_03_Info ()
{
	AlchemyCraftMultiple_Input(PC_ITPO_REVIVED_MANA_03, POTION_Mana_03);
};
//*******************************************************
INSTANCE PC_ItPo_Mana_04 (C_INFO)
{
	nr       		= 4;
	npc				= PC_Hero;
	condition		= PC_ItPo_Mana_04_Condition;
	information		= PC_ItPo_Mana_04_Info;
	permanent		= TRUE;
	description		= "Pure mana (3 Mana essences, 1 meadow knotweed)"; 
};

FUNC INT PC_ItPo_Mana_04_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (PLAYER_TALENT_ALCHEMY[POTION_Mana_04] == TRUE))
	&& (ManaStart == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ItPo_Mana_04_Info ()
{
	if (Npc_HasItems (hero, ITPO_REVIVED_MANA_01) >= 3) 
	&& (Npc_HasItems (hero, ItPl_Temp_Herb) 	  >= 1) 
	{
		Npc_RemoveInvItems (hero,ITPO_REVIVED_MANA_01,3);
		Npc_RemoveInvItems (hero,ItPl_Temp_Herb	  ,1);
		
		CreateInvItems	   (hero,ItPo_Mana_Addon_04,1);  
		Print (PRINT_AlchemySuccess);
	}
		else 
	{
		PotionDialogue = PC_ItPo_Mana_04;
		
		Print (PRINT_ProdItemsMissing);
		PC_PotionAlchemy_Stop_Info();
	};	
	//B_ENDPRODUCTIONDIALOG ();
};


//****************************************************************************
//****************************************************************************
//			SPECIAL POTIONS
//			SPECIAL POTIONS
//			SPECIAL POTIONS
//****************************************************************************
//****************************************************************************

//----------------------
INSTANCE PC_Special_Start (C_Info)
{
	npc				= PC_Hero;
	nr				= 5;
	condition		= PC_Special_Start_Condition;
	information		= PC_Special_Start_Info;
	permanent		= TRUE;
	description		= "Brew special potions"; 
};

FUNC INT PC_Special_Start_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (SpecialStart == FALSE)
	&& (MixingStart == FALSE)
	&& (SpecialHealth == FALSE)
	&& (SpecialMana == FALSE)
	&& (SpecialStr == FALSE)
	&& (SpecialDex == FALSE)
	&& (SpecialSpeed == FALSE)
	&& (BoozeStart == FALSE)
	&& (TabakStart == FALSE)
	&& (HealthStart == FALSE)
	&& (ManaStart == FALSE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_Special_Start_Info()
{
	SpecialStart = TRUE;
};

//*******************************************************

INSTANCE PC_Special_Stop (C_Info)
{
	npc				= PC_Hero;
	nr				= 99;
	condition		= PC_Special_Stop_Condition;
	information		= PC_Special_Stop_Info;
	permanent		= TRUE;
	description		= DIALOG_BACK; 
};

FUNC INT PC_Special_Stop_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (SpecialStart == TRUE)
	{	
		return TRUE;
	};
};
FUNC VOID PC_Special_Stop_Info()
{
	SpecialStart = FALSE;
};

//*******************************************************

INSTANCE PC_ItPo_Addon_Geist (C_INFO)
{
	nr       		= 1;
	npc				= PC_Hero;
	condition		= PC_ItPo_Addon_Geist_Condition;
	information		= PC_ItPo_Addon_Geist_Info;
	permanent		= TRUE;
	description		= "Elixir of Mental Alteration (2 stings, 1 Potion of Power, 1 pack of red peppers)"; 
};

FUNC INT PC_ItPo_Addon_Geist_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)  
	&& (PLAYER_TALENT_ALCHEMY[POTION_Special_Experience] == TRUE))
	&& (SpecialStart == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ItPo_Addon_Geist_Info ()
{
	AlchemyCraftMultiple_Input(PC_ItPo_Addon_Geist, POTION_Special_Experience);	
};

//*******************************************************

INSTANCE PC_ItPo_MegaDrink (C_INFO)
{
	nr       		= 2;
	npc				= PC_Hero;
	condition		= PC_ItPo_MegaDrink_Condition;
	information		= PC_ItPo_MegaDrink_Info;
	permanent		= TRUE;
	description		= "Embarla Firgasto (10 dragon eggs, 1 black pearl, 1 sulfur)"; 
};

FUNC INT PC_ItPo_MegaDrink_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (PLAYER_TALENT_ALCHEMY[POTION_MegaDrink] == TRUE))
	&& (SpecialStart == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ItPo_MegaDrink_Info ()
{
	AlchemyCraftMultiple_Input(PC_ItPo_MegaDrink, POTION_MegaDrink);
};


//*******************************************************
//	REVIVED - SPECIAL
//*******************************************************

INSTANCE PC_ITPO_DRAGONDRINK (C_INFO)
{
	nr       		= 3;
	npc				= PC_Hero;
	condition		= PC_ITPO_DRAGONDRINK_Condition;
	information		= PC_ITPO_DRAGONDRINK_Info;
	permanent		= TRUE;
	description		= "Dragon egg potion (1 dragon egg, 1 black pearl, 1 sulfur)"; 
};

FUNC INT PC_ITPO_DRAGONDRINK_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (PLAYER_TALENT_ALCHEMY[POTION_Special_DragonDrink] == TRUE))
	&& (SpecialStart == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ITPO_DRAGONDRINK_Info ()
{
	AlchemyCraftMultiple_Input(PC_ITPO_DRAGONDRINK, POTION_Special_DragonDrink);
};

//*******************************************************

INSTANCE PC_ITPO_PERM_MASTER_01 (C_INFO)
{
	nr       		= 4;
	npc				= PC_Hero;
	condition		= PC_ITPO_PERM_MASTER_01_Condition;
	information		= PC_ITPO_PERM_MASTER_01_Info;
	permanent		= TRUE;
	description		= "Potion of Power"; 
};

FUNC INT PC_ITPO_PERM_MASTER_01_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (PLAYER_TALENT_ALCHEMY[POTION_Perm_MASTER_01] == TRUE))
	&& (SpecialStart == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ITPO_PERM_MASTER_01_Info ()
{
	AlchemyCraftMultiple_Input(PC_ITPO_PERM_MASTER_01, POTION_Perm_MASTER_01);
};
//*******************************************************
INSTANCE PC_ITPO_PERM_MASTER_02 (C_INFO)
{
	nr       		= 5;
	npc				= PC_Hero;
	condition		= PC_ITPO_PERM_MASTER_02_Condition;
	information		= PC_ITPO_PERM_MASTER_02_Info;
	permanent		= TRUE;
	description		= "Potion of Supremacy"; 
};

FUNC INT PC_ITPO_PERM_MASTER_02_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (PLAYER_TALENT_ALCHEMY[POTION_Perm_MASTER_02] == TRUE))
	&& (SpecialStart == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ITPO_PERM_MASTER_02_Info ()
{
	AlchemyCraftMultiple_Input(PC_ITPO_PERM_MASTER_02, POTION_Perm_MASTER_02);
};
//*******************************************************
INSTANCE PC_ITPO_PERM_MASTER_03 (C_INFO)
{
	nr       		= 6;
	npc				= PC_Hero;
	condition		= PC_ITPO_PERM_MASTER_03_Condition;
	information		= PC_ITPO_PERM_MASTER_03_Info;
	permanent		= TRUE;
	description		= "Potion of Godhood"; 
};

FUNC INT PC_ITPO_PERM_MASTER_03_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (PLAYER_TALENT_ALCHEMY[POTION_Perm_MASTER_03] == TRUE))
	&& (SpecialStart == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ITPO_PERM_MASTER_03_Info ()
{
	AlchemyCraftMultiple_Input(PC_ITPO_PERM_MASTER_03, POTION_Perm_MASTER_03);
};


//****************************************************************************
//****************************************************************************
//			PERM POTIONS
//			PERM POTIONS
//			PERM POTIONS
//****************************************************************************
//****************************************************************************

//----------------------
INSTANCE PC_SPECIAL_HEALTH_Start (C_Info)
{
	npc				= PC_Hero;
	nr				= 6;
	condition		= PC_SPECIAL_HEALTH_Start_Condition;
	information		= PC_SPECIAL_HEALTH_Start_Info;
	permanent		= TRUE;
	description		= "Brew permanent health potions"; 
};

FUNC INT PC_SPECIAL_HEALTH_Start_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (SpecialStart == FALSE)
	&& (MixingStart == FALSE)
	&& (SpecialHealth == FALSE)
	&& (SpecialMana == FALSE)
	&& (SpecialStr == FALSE)
	&& (SpecialDex == FALSE)
	&& (SpecialSpeed == FALSE)
	&& (BoozeStart == FALSE)
	&& (TabakStart == FALSE)
	&& (HealthStart == FALSE)
	&& (ManaStart == FALSE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_SPECIAL_HEALTH_Start_Info()
{
	SpecialHealth = TRUE;
};
//*******************************************************
INSTANCE PC_SPECIAL_HEALTH_Stop (C_Info)
{
	npc				= PC_Hero;
	nr				= 99;
	condition		= PC_SPECIAL_HEALTH_Stop_Condition;
	information		= PC_SPECIAL_HEALTH_Stop_Info;
	permanent		= TRUE;
	description		= DIALOG_BACK; 
};

FUNC INT PC_SPECIAL_HEALTH_Stop_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (SpecialHealth == TRUE)
	{	
		return TRUE;
	};
};
FUNC VOID PC_SPECIAL_HEALTH_Stop_Info()
{
	SpecialHealth = FALSE;
};
//*******************************************************
INSTANCE PC_ITPO_REVIVED_BOOST_HEALTH_01 (C_INFO)
{
	nr       		= 1;
	npc				= PC_Hero;
	condition		= PC_ITPO_REVIVED_BOOST_HEALTH_01_Condition;
	information		= PC_ITPO_REVIVED_BOOST_HEALTH_01_Info;
	permanent		= TRUE;
	description		= "Essence of Life"; 
};

FUNC INT PC_ITPO_REVIVED_BOOST_HEALTH_01_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (PLAYER_TALENT_ALCHEMY[POTION_Perm_HEALTH_01] == TRUE))
	&& (SpecialHealth == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ITPO_REVIVED_BOOST_HEALTH_01_Info ()
{
	AlchemyCraftMultiple_Input(PC_ITPO_REVIVED_BOOST_HEALTH_01, POTION_Perm_HEALTH_01);
};
//*******************************************************
INSTANCE PC_ITPO_REVIVED_BOOST_HEALTH_02 (C_INFO)
{
	nr       		= 2;
	npc				= PC_Hero;
	condition		= PC_ITPO_REVIVED_BOOST_HEALTH_02_Condition;
	information		= PC_ITPO_REVIVED_BOOST_HEALTH_02_Info;
	permanent		= TRUE;
	description		= "Extract of Life"; 
};

FUNC INT PC_ITPO_REVIVED_BOOST_HEALTH_02_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (PLAYER_TALENT_ALCHEMY[POTION_Perm_HEALTH_02] == TRUE))
	&& (SpecialHealth == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ITPO_REVIVED_BOOST_HEALTH_02_Info ()
{
	AlchemyCraftMultiple_Input(PC_ITPO_REVIVED_BOOST_HEALTH_02, POTION_Perm_HEALTH_02);
};
//*******************************************************
INSTANCE PC_ITPO_REVIVED_BOOST_HEALTH_03 (C_INFO)
{
	nr       		= 3;
	npc				= PC_Hero;
	condition		= PC_ITPO_REVIVED_BOOST_HEALTH_03_Condition;
	information		= PC_ITPO_REVIVED_BOOST_HEALTH_03_Info;
	permanent		= TRUE;
	description		= "Elixir of Life"; 
};

FUNC INT PC_ITPO_REVIVED_BOOST_HEALTH_03_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (PLAYER_TALENT_ALCHEMY[POTION_Perm_HEALTH_03] == TRUE))
	&& (SpecialHealth == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ITPO_REVIVED_BOOST_HEALTH_03_Info ()
{
	AlchemyCraftMultiple_Input(PC_ITPO_REVIVED_BOOST_HEALTH_03, POTION_Perm_HEALTH_03);
};

//*******************************************************
//	REVIVED - SPECIAL MANA
//*******************************************************

//----------------------
INSTANCE PC_SPECIAL_MANA_Start (C_Info)
{
	npc				= PC_Hero;
	nr				= 6;
	condition		= PC_SPECIAL_MANA_Start_Condition;
	information		= PC_SPECIAL_MANA_Start_Info;
	permanent		= TRUE;
	description		= "Brew permanent mana potions"; 
};

FUNC INT PC_SPECIAL_MANA_Start_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (SpecialStart == FALSE)
	&& (MixingStart == FALSE)
	&& (SpecialHealth == FALSE)
	&& (SpecialMana == FALSE)
	&& (SpecialStr == FALSE)
	&& (SpecialDex == FALSE)
	&& (SpecialSpeed == FALSE)
	&& (BoozeStart == FALSE)
	&& (TabakStart == FALSE)
	&& (HealthStart == FALSE)
	&& (ManaStart == FALSE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_SPECIAL_MANA_Start_Info()
{
	SpecialMana = TRUE;
};
//*******************************************************
INSTANCE PC_SPECIAL_MANA_Stop (C_Info)
{
	npc				= PC_Hero;
	nr				= 99;
	condition		= PC_SPECIAL_MANA_Stop_Condition;
	information		= PC_SPECIAL_MANA_Stop_Info;
	permanent		= TRUE;
	description		= DIALOG_BACK; 
};

FUNC INT PC_SPECIAL_MANA_Stop_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (SpecialMana == TRUE)
	{	
		return TRUE;
	};
};
FUNC VOID PC_SPECIAL_MANA_Stop_Info()
{
	SpecialMana = FALSE;
};
//*******************************************************
INSTANCE PC_ITPO_REVIVED_BOOST_MANA_01 (C_INFO)
{
	nr       		= 1;
	npc				= PC_Hero;
	condition		= PC_ITPO_REVIVED_BOOST_MANA_01_Condition;
	information		= PC_ITPO_REVIVED_BOOST_MANA_01_Info;
	permanent		= TRUE;
	description		= "Essence of the Spirit"; 
};

FUNC INT PC_ITPO_REVIVED_BOOST_MANA_01_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (PLAYER_TALENT_ALCHEMY[POTION_Perm_MANA_01] == TRUE))
	&& (SpecialMana == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ITPO_REVIVED_BOOST_MANA_01_Info ()
{
	AlchemyCraftMultiple_Input(PC_ITPO_REVIVED_BOOST_MANA_01, POTION_Perm_MANA_01);	
};
//*******************************************************
INSTANCE PC_ITPO_REVIVED_BOOST_MANA_02 (C_INFO)
{
	nr       		= 2;
	npc				= PC_Hero;
	condition		= PC_ITPO_REVIVED_BOOST_MANA_02_Condition;
	information		= PC_ITPO_REVIVED_BOOST_MANA_02_Info;
	permanent		= TRUE;
	description		= "Extract of the Spirit"; 
};

FUNC INT PC_ITPO_REVIVED_BOOST_MANA_02_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (PLAYER_TALENT_ALCHEMY[POTION_Perm_MANA_02] == TRUE))
	&& (SpecialMana == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ITPO_REVIVED_BOOST_MANA_02_Info ()
{
	AlchemyCraftMultiple_Input(PC_ITPO_REVIVED_BOOST_MANA_02, POTION_Perm_MANA_02);	
};
//*******************************************************
INSTANCE PC_ITPO_REVIVED_BOOST_MANA_03 (C_INFO)
{
	nr       		= 3;
	npc				= PC_Hero;
	condition		= PC_ITPO_REVIVED_BOOST_MANA_03_Condition;
	information		= PC_ITPO_REVIVED_BOOST_MANA_03_Info;
	permanent		= TRUE;
	description		= "Elixir of the Spirit"; 
};

FUNC INT PC_ITPO_REVIVED_BOOST_MANA_03_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (PLAYER_TALENT_ALCHEMY[POTION_Perm_MANA_03] == TRUE))
	&& (SpecialMana == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ITPO_REVIVED_BOOST_MANA_03_Info ()
{
	AlchemyCraftMultiple_Input(PC_ITPO_REVIVED_BOOST_MANA_03, POTION_Perm_MANA_03);	
};

//*******************************************************
//	REVIVED - SPECIAL STR
//*******************************************************

//----------------------
INSTANCE PC_SPECIAL_STR_Start (C_Info)
{
	npc				= PC_Hero;
	nr				= 6;
	condition		= PC_SPECIAL_STR_Start_Condition;
	information		= PC_SPECIAL_STR_Start_Info;
	permanent		= TRUE;
	description		= "Brew permanent strength potions"; 
};

FUNC INT PC_SPECIAL_STR_Start_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (SpecialStart == FALSE)
	&& (MixingStart == FALSE)
	&& (SpecialHealth == FALSE)
	&& (SpecialMana == FALSE)
	&& (SpecialStr == FALSE)
	&& (SpecialDex == FALSE)
	&& (SpecialSpeed == FALSE)
	&& (BoozeStart == FALSE)
	&& (TabakStart == FALSE)
	&& (HealthStart == FALSE)
	&& (ManaStart == FALSE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_SPECIAL_STR_Start_Info()
{
	SpecialStr = TRUE;
};
//*******************************************************
INSTANCE PC_SPECIAL_STR_Stop (C_Info)
{
	npc				= PC_Hero;
	nr				= 99;
	condition		= PC_SPECIAL_STR_Stop_Condition;
	information		= PC_SPECIAL_STR_Stop_Info;
	permanent		= TRUE;
	description		= DIALOG_BACK; 
};

FUNC INT PC_SPECIAL_STR_Stop_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (SpecialStr == TRUE)
	{	
		return TRUE;
	};
};
FUNC VOID PC_SPECIAL_STR_Stop_Info()
{
	SpecialStr = FALSE;
};
//*******************************************************
INSTANCE PC_ITPO_REVIVED_BOOST_STR_01 (C_INFO)
{
	nr       		= 1;
	npc				= PC_Hero;
	condition		= PC_ITPO_REVIVED_BOOST_STR_01_Condition;
	information		= PC_ITPO_REVIVED_BOOST_STR_01_Info;
	permanent		= TRUE;
	description		= "Essence of Strength"; 
};

FUNC INT PC_ITPO_REVIVED_BOOST_STR_01_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (PLAYER_TALENT_ALCHEMY[POTION_Perm_STR_01] == TRUE))
	&& (SpecialStr == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ITPO_REVIVED_BOOST_STR_01_Info ()
{
	AlchemyCraftMultiple_Input(PC_ITPO_REVIVED_BOOST_STR_01, POTION_Perm_STR_01);		
};
//*******************************************************
INSTANCE PC_ITPO_REVIVED_BOOST_STR_02 (C_INFO)
{
	nr       		= 2;
	npc				= PC_Hero;
	condition		= PC_ITPO_REVIVED_BOOST_STR_02_Condition;
	information		= PC_ITPO_REVIVED_BOOST_STR_02_Info;
	permanent		= TRUE;
	description		= "Extract of Strength"; 
};

FUNC INT PC_ITPO_REVIVED_BOOST_STR_02_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (PLAYER_TALENT_ALCHEMY[POTION_Perm_STR_02] == TRUE))
	&& (SpecialStr == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ITPO_REVIVED_BOOST_STR_02_Info ()
{
	AlchemyCraftMultiple_Input(PC_ITPO_REVIVED_BOOST_STR_02, POTION_Perm_STR_02);
};
//*******************************************************
INSTANCE PC_ITPO_REVIVED_BOOST_STR_03 (C_INFO)
{
	nr       		= 3;
	npc				= PC_Hero;
	condition		= PC_ITPO_REVIVED_BOOST_STR_03_Condition;
	information		= PC_ITPO_REVIVED_BOOST_STR_03_Info;
	permanent		= TRUE;
	description		= "Elixir of Strength"; 
};

FUNC INT PC_ITPO_REVIVED_BOOST_STR_03_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (PLAYER_TALENT_ALCHEMY[POTION_Perm_STR_03] == TRUE))
	&& (SpecialStr == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ITPO_REVIVED_BOOST_STR_03_Info ()
{
	AlchemyCraftMultiple_Input(PC_ITPO_REVIVED_BOOST_STR_03, POTION_Perm_STR_03);
};

//*******************************************************
//	REVIVED - SPECIAL DEX
//*******************************************************

//----------------------
INSTANCE PC_SPECIAL_DEX_Start (C_Info)
{
	npc				= PC_Hero;
	nr				= 7;
	condition		= PC_SPECIAL_DEX_Start_Condition;
	information		= PC_SPECIAL_DEX_Start_Info;
	permanent		= TRUE;
	description		= "Brew permanent dexterity potions"; 
};

FUNC INT PC_SPECIAL_DEX_Start_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (SpecialStart == FALSE)
	&& (MixingStart == FALSE)
	&& (SpecialHealth == FALSE)
	&& (SpecialMana == FALSE)
	&& (SpecialStr == FALSE)
	&& (SpecialDex == FALSE)
	&& (SpecialSpeed == FALSE)
	&& (BoozeStart == FALSE)
	&& (TabakStart == FALSE)
	&& (HealthStart == FALSE)
	&& (ManaStart == FALSE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_SPECIAL_DEX_Start_Info()
{
	SpecialDex = TRUE;
};
//*******************************************************
INSTANCE PC_SPECIAL_DEX_Stop (C_Info)
{
	npc				= PC_Hero;
	nr				= 99;
	condition		= PC_SPECIAL_DEX_Stop_Condition;
	information		= PC_SPECIAL_DEX_Stop_Info;
	permanent		= TRUE;
	description		= DIALOG_BACK; 
};

FUNC INT PC_SPECIAL_DEX_Stop_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (SpecialDex == TRUE)
	{	
		return TRUE;
	};
};
FUNC VOID PC_SPECIAL_DEX_Stop_Info()
{
	SpecialDex = FALSE;
};
//*******************************************************
INSTANCE PC_ITPO_REVIVED_BOOST_DEX_01 (C_INFO)
{
	nr       		= 1;
	npc				= PC_Hero;
	condition		= PC_ITPO_REVIVED_BOOST_DEX_01_Condition;
	information		= PC_ITPO_REVIVED_BOOST_DEX_01_Info;
	permanent		= TRUE;
	description		= "Essence of Dexterity"; 
};

FUNC INT PC_ITPO_REVIVED_BOOST_DEX_01_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (PLAYER_TALENT_ALCHEMY[POTION_Perm_DEX_01] == TRUE))
	&& (SpecialDex == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ITPO_REVIVED_BOOST_DEX_01_Info ()
{
	AlchemyCraftMultiple_Input(PC_ITPO_REVIVED_BOOST_DEX_01, POTION_Perm_DEX_01);	
};
//*******************************************************
INSTANCE PC_ITPO_REVIVED_BOOST_DEX_02 (C_INFO)
{
	nr       		= 2;
	npc				= PC_Hero;
	condition		= PC_ITPO_REVIVED_BOOST_DEX_02_Condition;
	information		= PC_ITPO_REVIVED_BOOST_DEX_02_Info;
	permanent		= TRUE;
	description		= "Extract of Dexterity"; 
};

FUNC INT PC_ITPO_REVIVED_BOOST_DEX_02_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (PLAYER_TALENT_ALCHEMY[POTION_Perm_DEX_02] == TRUE))
	&& (SpecialDex == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ITPO_REVIVED_BOOST_DEX_02_Info ()
{
	AlchemyCraftMultiple_Input(PC_ITPO_REVIVED_BOOST_DEX_02, POTION_Perm_DEX_02);		
};
//*******************************************************
INSTANCE PC_ITPO_REVIVED_BOOST_DEX_03 (C_INFO)
{
	nr       		= 3;
	npc				= PC_Hero;
	condition		= PC_ITPO_REVIVED_BOOST_DEX_03_Condition;
	information		= PC_ITPO_REVIVED_BOOST_DEX_03_Info;
	permanent		= TRUE;
	description		= "Elixir of Dexterity"; 
};

FUNC INT PC_ITPO_REVIVED_BOOST_DEX_03_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (PLAYER_TALENT_ALCHEMY[POTION_Perm_DEX_03] == TRUE))
	&& (SpecialDex == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ITPO_REVIVED_BOOST_DEX_03_Info ()
{
	AlchemyCraftMultiple_Input(PC_ITPO_REVIVED_BOOST_DEX_03, POTION_Perm_DEX_03);		
};

//*******************************************************
//	REVIVED - SPECIAL SPEED
//*******************************************************

//----------------------
INSTANCE PC_SPECIAL_SPEED_Start (C_Info)
{
	npc				= PC_Hero;
	nr				= 8;
	condition		= PC_SPECIAL_SPEED_Start_Condition;
	information		= PC_SPECIAL_SPEED_Start_Info;
	permanent		= TRUE;
	description		= "Brew speed potions"; 
};

FUNC INT PC_SPECIAL_SPEED_Start_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (SpecialStart == FALSE)
	&& (MixingStart == FALSE)
	&& (SpecialHealth == FALSE)
	&& (SpecialMana == FALSE)
	&& (SpecialStr == FALSE)
	&& (SpecialDex == FALSE)
	&& (SpecialSpeed == FALSE)
	&& (BoozeStart == FALSE)
	&& (TabakStart == FALSE)
	&& (HealthStart == FALSE)
	&& (ManaStart == FALSE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_SPECIAL_SPEED_Start_Info()
{
	SpecialSpeed = TRUE;
};
//*******************************************************
INSTANCE PC_SPECIAL_SPEED_Stop (C_Info)
{
	npc				= PC_Hero;
	nr				= 99;
	condition		= PC_SPECIAL_SPEED_Stop_Condition;
	information		= PC_SPECIAL_SPEED_Stop_Info;
	permanent		= TRUE;
	description		= DIALOG_BACK; 
};

FUNC INT PC_SPECIAL_SPEED_Stop_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (SpecialSpeed == TRUE)
	{	
		return TRUE;
	};
};
FUNC VOID PC_SPECIAL_SPEED_Stop_Info()
{
	SpecialSpeed = FALSE;
};
//*******************************************************
INSTANCE PC_ITPO_REVIVED_SPEED_01 (C_INFO)
{
	nr       		= 1;
	npc				= PC_Hero;
	condition		= PC_ITPO_REVIVED_SPEED_01_Condition;
	information		= PC_ITPO_REVIVED_SPEED_01_Info;
	permanent		= TRUE;
	description		= "Potion of Swiftness"; 
};

FUNC INT PC_ITPO_REVIVED_SPEED_01_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (PLAYER_TALENT_ALCHEMY[POTION_SPEED_01] == TRUE))
	&& (SpecialSpeed == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ITPO_REVIVED_SPEED_01_Info ()
{
	AlchemyCraftMultiple_Input(PC_ITPO_REVIVED_SPEED_01, POTION_SPEED_01);	
};
//*******************************************************
INSTANCE PC_ITPO_REVIVED_SPEED_02 (C_INFO)
{
	nr       		= 2;
	npc				= PC_Hero;
	condition		= PC_ITPO_REVIVED_SPEED_02_Condition;
	information		= PC_ITPO_REVIVED_SPEED_02_Info;
	permanent		= TRUE;
	description		= "Potion of Velocity"; 
};

FUNC INT PC_ITPO_REVIVED_SPEED_02_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (PLAYER_TALENT_ALCHEMY[POTION_SPEED_02] == TRUE))
	&& (SpecialSpeed == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ITPO_REVIVED_SPEED_02_Info ()
{
	AlchemyCraftMultiple_Input(PC_ITPO_REVIVED_SPEED_02, POTION_SPEED_02);		
};
//*******************************************************
INSTANCE PC_ITPO_REVIVED_SPEED_03 (C_INFO)
{
	nr       		= 3;
	npc				= PC_Hero;
	condition		= PC_ITPO_REVIVED_SPEED_03_Condition;
	information		= PC_ITPO_REVIVED_SPEED_03_Info;
	permanent		= TRUE;
	description		= "Potion of Haste"; 
};

FUNC INT PC_ITPO_REVIVED_SPEED_03_Condition()
{	
	if((PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (PLAYER_TALENT_ALCHEMY[POTION_SPEED_03] == TRUE))
	&& (SpecialSpeed == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ITPO_REVIVED_SPEED_03_Info ()
{
	AlchemyCraftMultiple_Input(PC_ITPO_REVIVED_SPEED_03, POTION_SPEED_03);		
};




//****************************************************************************
//****************************************************************************
//			BOOZE
//			BOOZE
//			BOOZE
//****************************************************************************
//****************************************************************************

//----------------------
INSTANCE PC_Booze_Start (C_Info)
{
	npc				= PC_Hero;
	nr				= 10;
	condition		= PC_Booze_Start_Condition;
	information		= PC_Booze_Start_Info;
	permanent		= TRUE;
	description		= "Distill booze"; 
};

FUNC INT PC_Booze_Start_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (SpecialStart == FALSE)
	&& (MixingStart == FALSE)
	&& (SpecialHealth == FALSE)
	&& (SpecialMana == FALSE)
	&& (SpecialStr == FALSE)
	&& (SpecialDex == FALSE)
	&& (SpecialSpeed == FALSE)
	&& (BoozeStart == FALSE)
	&& (TabakStart == FALSE)
	&& (HealthStart == FALSE)
	&& (ManaStart == FALSE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_Booze_Start_Info()
{
	BoozeStart = TRUE;
};
//*******************************************************
INSTANCE PC_Booze_Stop (C_Info)
{
	npc				= PC_Hero;
	nr				= 99;
	condition		= PC_Booze_Stop_Condition;
	information		= PC_Booze_Stop_Info;
	permanent		= TRUE;
	description		= DIALOG_BACK; 
};

FUNC INT PC_Booze_Stop_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (BoozeStart == TRUE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_Booze_Stop_Info()
{
	BoozeStart = FALSE;
};
//*******************************************************
INSTANCE PC_Booze_Lou (C_Info)
{
	npc				= PC_Hero;
	nr				= 1;
	condition		= PC_Booze_Lou_Condition;
	information		= PC_Booze_Lou_Info;
	permanent		= TRUE;
	description		= "Lou's Hammer"; 
};

FUNC INT PC_Booze_Lou_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (BoozeStart == TRUE)
	&& (PLAYER_TALENT_BOOZE[BOOZE_LouHammer] == TRUE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_Booze_Lou_Info()
{
	AlchemyCraftMultiple_Input(PC_Booze_Lou, BOOZE_LouHammer);	
};
//*******************************************************
INSTANCE PC_Booze_Schlaf (C_Info)
{
	npc				= PC_Hero;
	nr				= 2;
	condition		= PC_Booze_Schlaf_Condition;
	information		= PC_Booze_Schlaf_Info;
	permanent		= TRUE;
	description		= "Lou's Double Hammer"; 
};

FUNC INT PC_Booze_Schlaf_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (BoozeStart == TRUE)
	&& (PLAYER_TALENT_BOOZE[BOOZE_LouHammerDouble] == TRUE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_Booze_Schlaf_Info()
{
	AlchemyCraftMultiple_Input(PC_Booze_Schlaf, BOOZE_LouHammerDouble);	
};

//********************************
INSTANCE PC_Booze_SchnellerHering (C_Info)
{
	npc				= PC_Hero;
	nr				= 3;
	condition		= PC_Booze_SchnellerHering_Condition;
	information		= PC_Booze_SchnellerHering_Info;
	permanent		= TRUE;
	description		= "Hasty Herring"; 
};

FUNC INT PC_Booze_SchnellerHering_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (BoozeStart == TRUE)
	&& (PLAYER_TALENT_BOOZE[BOOZE_FastHerring] == TRUE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_Booze_SchnellerHering_Info()
{
	AlchemyCraftMultiple_Input(PC_Booze_SchnellerHering, BOOZE_FastHerring);	
};	

//********************************
INSTANCE PC_Booze_TurnipBooze (C_Info)
{
	npc				= PC_Hero;
	nr				= 4;
	condition		= PC_Booze_TurnipBooze_Condition;
	information		= PC_Booze_TurnipBooze_Info;
	permanent		= TRUE;
	description		= "Turnip Booze"; 
};

FUNC INT PC_Booze_TurnipBooze_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (BoozeStart == TRUE)
	&& (PLAYER_TALENT_BOOZE[BOOZE_TurnipBooze] == TRUE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_Booze_TurnipBooze_Info()
{
	AlchemyCraftMultiple_Input(PC_Booze_TurnipBooze, BOOZE_TurnipBooze);	
};	

//********************************
INSTANCE PC_Booze_VinoBooze (C_Info)
{
	npc				= PC_Hero;
	nr				= 5;
	condition		= PC_Booze_VinoBooze_Condition;
	information		= PC_Booze_VinoBooze_Info;
	permanent		= TRUE;
	description		= "Vino's Special"; 
};

FUNC INT PC_Booze_VinoBooze_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (BoozeStart == TRUE)
	&& (PLAYER_TALENT_BOOZE[BOOZE_VinoBooze] == TRUE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_Booze_VinoBooze_Info()
{
	AlchemyCraftMultiple_Input(PC_Booze_VinoBooze, BOOZE_VinoBooze);	
};	

//********************************
INSTANCE PC_BOOZE_MonsterDrink (C_Info)
{
	npc				= PC_Hero;
	nr				= 6;
	condition		= PC_BOOZE_MonsterDrink_Condition;
	information		= PC_BOOZE_MonsterDrink_Info;
	permanent		= TRUE;
	description		= "Monster Drink"; 
};

FUNC INT PC_BOOZE_MonsterDrink_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (BoozeStart == TRUE)
	&& (PLAYER_TALENT_BOOZE[BOOZE_MonsterDrink] == TRUE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_BOOZE_MonsterDrink_Info()
{
	AlchemyCraftMultiple_Input(PC_BOOZE_MonsterDrink, BOOZE_MonsterDrink);	
};	

//********************************
INSTANCE PC_Booze_MageWine (C_Info)
{
	npc				= PC_Hero;
	nr				= 7;
	condition		= PC_Booze_MageWine_Condition;
	information		= PC_Booze_MageWine_Info;
	permanent		= TRUE;
	description		= "Monastery Wine"; 
};

FUNC INT PC_Booze_MageWine_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (BoozeStart == TRUE)
	&& (PLAYER_TALENT_BOOZE[BOOZE_MageWine] == TRUE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_Booze_MageWine_Info()
{
	AlchemyCraftMultiple_Input(PC_Booze_MageWine, BOOZE_MageWine);	
};	

//********************************
INSTANCE PC_Booze_RiceSchnaps (C_Info)
{
	npc				= PC_Hero;
	nr				= 8;
	condition		= PC_Booze_RiceSchnaps_Condition;
	information		= PC_Booze_RiceSchnaps_Info;
	permanent		= TRUE;
	description		= "Rice Schnapps"; 
};

FUNC INT PC_Booze_RiceSchnaps_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (BoozeStart == TRUE)
	&& (PLAYER_TALENT_BOOZE[BOOZE_RiceSchnaps] == TRUE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_Booze_RiceSchnaps_Info()
{
	AlchemyCraftMultiple_Input(PC_Booze_RiceSchnaps, BOOZE_RiceSchnaps);	
};	

//********************************
INSTANCE PC_Booze_Mead (C_Info)
{
	npc				= PC_Hero;
	nr				= 8;
	condition		= PC_Booze_Mead_Condition;
	information		= PC_Booze_Mead_Info;
	permanent		= TRUE;
	description		= "Mead"; 
};

FUNC INT PC_Booze_Mead_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (BoozeStart == TRUE)
	&& (PLAYER_TALENT_BOOZE[BOOZE_Mead] == TRUE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_Booze_Mead_Info()
{
	AlchemyCraftMultiple_Input(PC_Booze_Mead, BOOZE_Mead);	
};	


//****************************************************************************
//****************************************************************************
//			SWAMPWEED
//			SWAMPWEED
//			SWAMPWEED
//****************************************************************************
//****************************************************************************

//----------------------
INSTANCE PC_Tabak_Start (C_Info)
{
	npc				= PC_Hero;
	nr				= 11;
	condition		= PC_Tabak_Start_Condition;
	information		= PC_Tabak_Start_Info;
	permanent		= TRUE;
	description		= "Blend tobacco and roll reefers"; 
};

FUNC INT PC_Tabak_Start_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (SpecialStart == FALSE)
	&& (MixingStart == FALSE)
	&& (SpecialHealth == FALSE)
	&& (SpecialMana == FALSE)
	&& (SpecialStr == FALSE)
	&& (SpecialDex == FALSE)
	&& (SpecialSpeed == FALSE)
	&& (BoozeStart == FALSE)
	&& (TabakStart == FALSE)
	&& (HealthStart == FALSE)
	&& (ManaStart == FALSE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_Tabak_Start_Info()
{
	TabakStart = TRUE;
};
//*******************************************************
INSTANCE PC_Tabak_Stop (C_Info)
{
	npc				= PC_Hero;
	nr				= 99;
	condition		= PC_Tabak_Stop_Condition;
	information		= PC_Tabak_Stop_Info;
	permanent		= TRUE;
	description		= DIALOG_BACK; 
};

FUNC INT PC_Tabak_Stop_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	== MOBSI_POTIONALCHEMY)
	&& (TabakStart == TRUE)
	{	
		return TRUE;
	};
};
FUNC VOID PC_Tabak_Stop_Info()
{
	TabakStart = FALSE;

};

//*******************************************************

INSTANCE PC_ITMI_REVIVED_JOINT_REGULAR (C_INFO)
{
	nr       		= 10;
	npc				= PC_Hero;
	condition		= PC_ITMI_REVIVED_JOINT_REGULAR_Condition;
	information		= PC_ITMI_REVIVED_JOINT_REGULAR_Info;
	permanent		= TRUE;
	description		= "Joint"; 
};

FUNC INT PC_ITMI_REVIVED_JOINT_REGULAR_Condition()
{	
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (TabakStart == TRUE)
	&& (PLAYER_TALENT_TOBACCO[TOBACCO_Weed_Regular] == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ITMI_REVIVED_JOINT_REGULAR_Info ()
{
	AlchemyCraftMultiple_Input(PC_ITMI_REVIVED_JOINT_REGULAR, TOBACCO_Weed_Regular);		
};

//*******************************************************

INSTANCE PC_Weed_Apple (C_INFO)
{
	npc = PC_Hero;
	nr = 12;
	condition = PC_Weed_Apple_Condition;
	information = PC_Weed_Apple_Info;
	permanent = TRUE;
	description = "Apple Joint";
};

func int PC_Weed_Apple_Condition()
{
	return ((PLAYER_MOBSI_PRODUCTION == MOBSI_POTIONALCHEMY) && TabakStart
		&& PLAYER_TALENT_TOBACCO[TOBACCO_Weed_Apple]);
};

func void PC_Weed_Apple_Info()
{
	AlchemyCraftMultiple_Input(PC_Weed_Apple, TOBACCO_Weed_Apple);
};

INSTANCE PC_Weed_AppleDouble (C_INFO)
{
	npc = PC_Hero;
	nr = 13;
	condition = PC_Weed_AppleDouble_Condition;
	information = PC_Weed_AppleDouble_Info;
	permanent = TRUE;
	description = "Stronger Apple Joint";
};

func int PC_Weed_AppleDouble_Condition()
{
	return ((PLAYER_MOBSI_PRODUCTION == MOBSI_POTIONALCHEMY) && TabakStart
		&& PLAYER_TALENT_TOBACCO[TOBACCO_Weed_AppleDouble]);
};

func void PC_Weed_AppleDouble_Info()
{
	AlchemyCraftMultiple_Input(PC_Weed_AppleDouble, TOBACCO_Weed_AppleDouble);
};

INSTANCE PC_Weed_Honey (C_INFO)
{
	npc = PC_Hero;
	nr = 14;
	condition = PC_Weed_Honey_Condition;
	information = PC_Weed_Honey_Info;
	permanent = TRUE;
	description = "Honey Joint";
};

func int PC_Weed_Honey_Condition()
{
	return ((PLAYER_MOBSI_PRODUCTION == MOBSI_POTIONALCHEMY) && TabakStart
		&& PLAYER_TALENT_TOBACCO[TOBACCO_Weed_Honey]);
};

func void PC_Weed_Honey_Info()
{
	AlchemyCraftMultiple_Input(PC_Weed_Honey, TOBACCO_Weed_Honey);
};

INSTANCE PC_Weed_Mushroom (C_INFO)
{
	npc = PC_Hero;
	nr = 15;
	condition = PC_Weed_Mushroom_Condition;
	information = PC_Weed_Mushroom_Info;
	permanent = TRUE;
	description = "Mushroom Joint";
};

func int PC_Weed_Mushroom_Condition()
{
	return ((PLAYER_MOBSI_PRODUCTION == MOBSI_POTIONALCHEMY) && TabakStart
		&& PLAYER_TALENT_TOBACCO[TOBACCO_Weed_Mushroom]);
};

func void PC_Weed_Mushroom_Info()
{
	AlchemyCraftMultiple_Input(PC_Weed_Mushroom, TOBACCO_Weed_Mushroom);
};

INSTANCE PC_ItMi_Addon_Joint_01 (C_INFO)
{
	nr       		= 11;
	npc				= PC_Hero;
	condition		= PC_ItMi_Addon_Joint_01_Condition;
	information		= PC_ItMi_Addon_Joint_01_Info;
	permanent		= TRUE;
	description		= "Green Novice"; 
};

FUNC INT PC_ItMi_Addon_Joint_01_Condition()
{	
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (TabakStart == TRUE)
	&& (PLAYER_TALENT_TOBACCO[TOBACCO_Weed_GreenNovice] == TRUE)
	{		
			return TRUE;
	};
};
FUNC VOID PC_ItMi_Addon_Joint_01_Info ()
{
	AlchemyCraftMultiple_Input(PC_ItMi_Addon_Joint_01, TOBACCO_Weed_GreenNovice);
};

//*******************************************************

INSTANCE PC_Weed_NorthernDark (C_INFO)
{
	nr       		= 11;
	npc				= PC_Hero;
	condition		= PC_Weed_NorthernDark_Condition;
	information		= PC_Weed_NorthernDark_Info;
	permanent		= TRUE;
	description		= "Northern Dark"; 
};

FUNC INT PC_Weed_NorthernDark_Condition()
{	
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (TabakStart == TRUE)
	&& (PLAYER_TALENT_TOBACCO[TOBACCO_Weed_NorthernDark] == TRUE)
	{		
			return TRUE;
	};
};
FUNC VOID PC_Weed_NorthernDark_Info ()
{
	AlchemyCraftMultiple_Input(PC_Weed_NorthernDark, TOBACCO_Weed_NorthernDark);
};

//*******************************************************

INSTANCE PC_Weed_Dreamcall (C_INFO)
{
	nr       		= 11;
	npc				= PC_Hero;
	condition		= PC_Weed_Dreamcall_Condition;
	information		= PC_Weed_Dreamcall_Info;
	permanent		= TRUE;
	description		= "Dreamcall"; 
};

FUNC INT PC_Weed_Dreamcall_Condition()
{	
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY) 
	&& (TabakStart == TRUE)
	&& (PLAYER_TALENT_TOBACCO[TOBACCO_Weed_Dreamcall] == TRUE)
	{		
			return TRUE;
	};
};
FUNC VOID PC_Weed_Dreamcall_Info ()
{
	AlchemyCraftMultiple_Input(PC_Weed_Dreamcall, TOBACCO_Weed_Dreamcall);
};

//*******************************************************

INSTANCE PC_Weed_DreamcallStrong (C_INFO)
{
	nr       		= 11;
	npc				= PC_Hero;
	condition		= PC_Weed_DreamcallStrong_Condition;
	information		= PC_Weed_DreamcallStrong_Info;
	permanent		= TRUE;
	description		= "Stronger Dreamcall"; 
};

FUNC INT PC_Weed_DreamcallStrong_Condition()
{	
	if (PLAYER_MOBSI_PRODUCTION	== MOBSI_POTIONALCHEMY) 
	&& (TabakStart == TRUE)
	&& (PLAYER_TALENT_TOBACCO[TOBACCO_Weed_DreamcallStrong] == TRUE)
	{		
			return TRUE;
	};
};
FUNC VOID PC_Weed_DreamcallStrong_Info ()
{
	AlchemyCraftMultiple_Input(PC_Weed_DreamcallStrong, TOBACCO_Weed_DreamcallStrong);
};


//*******************************************************
//					Tabak mischen 
//*******************************************************

INSTANCE PC_ItMi_Tabak (C_INFO)
{
	nr       		= 10;
	npc				= PC_Hero;
	condition		= PC_ItMi_Tabak_Condition;
	information		= PC_ItMi_Tabak_Info;
	permanent		= TRUE;
	description		= "Blend tobacco..."; 
};

FUNC INT PC_ItMi_Tabak_Condition()
{	
	if (PLAYER_MOBSI_PRODUCTION	== MOBSI_POTIONALCHEMY) 
	&& (Npc_HasItems (hero, ItMi_ApfelTabak) >= 1)
	&& (TabakStart == TRUE)
	{		
			return TRUE;
	};
};

FUNC VOID PC_ItMi_Tabak_Info ()
{
	Info_ClearChoices (PC_ItMi_Tabak);
	
	Info_AddChoice 	(PC_ItMi_Tabak,DIALOG_BACK,PC_ItMi_Tabak_BACK);	
	
	if (Npc_HasItems (hero, ItPl_Mushroom_01) >=1)
	{
		Info_AddChoice 	(PC_ItMi_Tabak,"...with dark mushroom",PC_ItMi_Tabak_Mushroom_01);
	};
	if (Npc_HasItems (hero, ITFO_REVIVED_HONEY) >=1)
	{
		Info_AddChoice 	(PC_ItMi_Tabak,"...with honey",PC_ItMi_Tabak_Honey);
	};
	if (Npc_HasItems (hero, ItPl_SwampHerb) >=1)
	{
		Info_AddChoice 	(PC_ItMi_Tabak,"...with swampweed",PC_ItMi_Tabak_Swampherb);
	};
	if (Npc_HasItems (hero, ITFO_REVIVED_APPLE_01) >=1)
	{
		Info_AddChoice 	(PC_ItMi_Tabak,"...with sour apple",PC_ItMi_Tabak_AppleDouble);
	};	

	
};
FUNC VOID PC_ItMi_Tabak_BACK()
{
	Info_ClearChoices (PC_ItMi_Tabak);
};
FUNC VOID PC_ItMi_Tabak_AppleDouble()
{
	AlchemyCraftMultiple_Input(PC_ItMi_Tabak, TOBACCO_AppleDouble);
};
FUNC VOID PC_ItMi_Tabak_Honey()
{
	AlchemyCraftMultiple_Input(PC_ItMi_Tabak, TOBACCO_Honey);
};
FUNC VOID PC_ItMi_Tabak_Swampherb()
{
	AlchemyCraftMultiple_Input(PC_ItMi_Tabak, TOBACCO_Swampweed);
};
FUNC VOID PC_ItMi_Tabak_Mushroom_01()
{
	AlchemyCraftMultiple_Input(PC_ItMi_Tabak, TOBACCO_Mushroom);
};




//****************************************************************************
//****************************************************************************
//			MIXING POTIONS
//			MIXING POTIONS
//			MIXING POTIONS
//****************************************************************************
//****************************************************************************
//----------------------
INSTANCE PC_Mixing_Start (C_Info)
{
	npc				= PC_Hero;
	nr				= 9;
	condition		= PC_Mixing_Start_Condition;
	information		= PC_Mixing_Start_Info;
	permanent		= TRUE;
	description		= "Mix weaker potions into higher stages"; 
};

FUNC INT PC_Mixing_Start_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (SpecialStart == FALSE)
	&& (MixingStart == FALSE)
	&& (SpecialHealth == FALSE)
	&& (SpecialMana == FALSE)
	&& (SpecialStr == FALSE)
	&& (SpecialDex == FALSE)
	&& (SpecialSpeed == FALSE)
	&& (BoozeStart == FALSE)
	&& (TabakStart == FALSE)
	&& (HealthStart == FALSE)
	&& (ManaStart == FALSE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_Mixing_Start_Info()
{
	MixingStart = TRUE;
};

//*******************************************************

INSTANCE PC_Mixing_Stop (C_Info)
{
	npc				= PC_Hero;
	nr				= 99;
	condition		= PC_Mixing_Stop_Condition;
	information		= PC_Mixing_Stop_Info;
	permanent		= TRUE;
	description		= DIALOG_BACK; 
};

FUNC INT PC_Mixing_Stop_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	==	MOBSI_POTIONALCHEMY)
	&& (MixingStart == TRUE)
	{	
		return TRUE;
	};
};
FUNC VOID PC_Mixing_Stop_Info()
{
	MixingStart = FALSE;
};

//*******************************************************

INSTANCE PC_Mixing_Health_02 (C_Info)
{
	npc				= PC_Hero;
	nr				= 1;
	condition		= PC_Mixing_Health_02_Condition;
	information		= PC_Mixing_Health_02_Info;
	permanent		= TRUE;
	description		= "Mix Essence of Healing (x2) into Extract of Healing (x1)";
};

FUNC INT PC_Mixing_Health_02_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	== MOBSI_POTIONALCHEMY)
	&& (MixingStart == TRUE)
	&& (PLAYER_TALENT_ALCHEMY[POTION_HEALTH_02] == TRUE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_Mixing_Health_02_Info()
{
	AlchemyMixMultiple_Input(PC_Mixing_Health_02, POTION_HEALTH_02);
};
INSTANCE PC_Mixing_Health_03 (C_Info)
{
	npc				= PC_Hero;
	nr				= 2;
	condition		= PC_Mixing_Health_03_Condition;
	information		= PC_Mixing_Health_03_Info;
	permanent		= TRUE;
	description		= "Mix Extract of Healing (x2) into Elixir of Healing (x1)";
};

FUNC INT PC_Mixing_Health_03_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	== MOBSI_POTIONALCHEMY)
	&& (MixingStart == TRUE)
	&& (PLAYER_TALENT_ALCHEMY[POTION_HEALTH_03] == TRUE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_Mixing_Health_03_Info()
{
	AlchemyMixMultiple_Input(PC_Mixing_Health_03, POTION_HEALTH_03);
};
//*******************************************************

INSTANCE PC_Mixing_Mana_02 (C_Info)
{
	npc				= PC_Hero;
	nr				= 3;
	condition		= PC_Mixing_Mana_02_Condition;
	information		= PC_Mixing_Mana_02_Info;
	permanent		= TRUE;
	description		= "Mix Essence of Magic Energy (x2) into Extract of Magic Energy (x1)"; 
};

FUNC INT PC_Mixing_Mana_02_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	== MOBSI_POTIONALCHEMY)
	&& (MixingStart == TRUE)
	&& (PLAYER_TALENT_ALCHEMY[POTION_MANA_02] == TRUE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_Mixing_Mana_02_Info()
{
	AlchemyMixMultiple_Input(PC_Mixing_Mana_02, POTION_MANA_02);
};
INSTANCE PC_Mixing_Mana_03 (C_Info)
{
	npc				= PC_Hero;
	nr				= 4;
	condition		= PC_Mixing_Mana_03_Condition;
	information		= PC_Mixing_Mana_03_Info;
	permanent		= TRUE;
	description		= "Mix Extract of Magic Energy (x2) into Elixir of Magic Energy (x1)"; 
};

FUNC INT PC_Mixing_Mana_03_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	== MOBSI_POTIONALCHEMY)
	&& (MixingStart == TRUE)
	&& (PLAYER_TALENT_ALCHEMY[POTION_MANA_03] == TRUE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_Mixing_Mana_03_Info()
{
	AlchemyMixMultiple_Input(PC_Mixing_Mana_03, POTION_MANA_03);
};
//*******************************************************

INSTANCE PC_Mixing_Speed_02 (C_Info)
{
	npc				= PC_Hero;
	nr				= 3;
	condition		= PC_Mixing_Speed_02_Condition;
	information		= PC_Mixing_Speed_02_Info;
	permanent		= TRUE;
	description		= "Mix Potion of Swiftness (x2) into Potion of Velocity (x1)"; 
};

FUNC INT PC_Mixing_Speed_02_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	== MOBSI_POTIONALCHEMY)
	&& (MixingStart == TRUE)
	&& (PLAYER_TALENT_ALCHEMY[POTION_SPEED_02] == TRUE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_Mixing_Speed_02_Info()
{
	AlchemyMixMultiple_Input(PC_Mixing_Speed_02, POTION_SPEED_02);
};
INSTANCE PC_Mixing_Speed_03 (C_Info)
{
	npc				= PC_Hero;
	nr				= 4;
	condition		= PC_Mixing_Speed_03_Condition;
	information		= PC_Mixing_Speed_03_Info;
	permanent		= TRUE;
	description		= "Mix Potion of Velocity (x2) into Potion of Haste (x1)"; 
};

FUNC INT PC_Mixing_Speed_03_Condition ()
{
	if (PLAYER_MOBSI_PRODUCTION	== MOBSI_POTIONALCHEMY)
	&& (MixingStart == TRUE)
	&& (PLAYER_TALENT_ALCHEMY[POTION_SPEED_03] == TRUE)
	{	
		return TRUE;
	};
};

FUNC VOID PC_Mixing_Speed_03_Info()
{
	AlchemyMixMultiple_Input(PC_Mixing_Speed_03, POTION_SPEED_03);
};