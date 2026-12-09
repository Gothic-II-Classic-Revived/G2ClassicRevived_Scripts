var int CookMeat_RawItem;
var int CookMeat_CookedItem;

FUNC INT COOKMEAT_CANUSE ()
{
	if (!Npc_IsPlayer (self))
	{
		return TRUE;
	};
	if ((Npc_HasItems (self, ItFoMuttonRaw) > 0) || (Npc_HasItems (self, ITFO_REVIVED_HAM_01_RAW) > 0))
	{
		return TRUE;
	};

	Print (PRINT_ProdItemsMissing);
	return FALSE;
};

FUNC VOID COOKMEAT_S1 ()
{
	if (Npc_IsPlayer (self))
	&& (Hlp_GetInstanceID (self) == Hlp_GetInstanceID (PC_Hero))
	&& (PLAYER_MOBSI_PRODUCTION == MOBSI_NONE)
	{
		self.aivar[AIV_INVINCIBLE] = TRUE;
		PLAYER_MOBSI_PRODUCTION = MOBSI_PAN;
		AI_ProcessInfos (self);
	};
};

INSTANCE PC_CookMeat_End (C_Info)
{
	npc         = PC_Hero;
	nr          = 999;
	condition   = PC_CookMeat_End_Condition;
	information = PC_CookMeat_End_Info;
	permanent   = TRUE;
	description = DIALOG_ENDE;
};

FUNC INT PC_CookMeat_End_Condition ()
{
	return (PLAYER_MOBSI_PRODUCTION == MOBSI_PAN);
};

FUNC VOID PC_CookMeat_End_Info ()
{
	B_ENDPRODUCTIONDIALOG ();
};

INSTANCE PC_CookMeat_RawMeat (C_Info)
{
	npc         = PC_Hero;
	nr          = 1;
	condition   = PC_CookMeat_RawMeat_Condition;
	information = PC_CookMeat_RawMeat_Info;
	permanent   = TRUE;
	description = "Fry raw meat";
};

INSTANCE PC_CookMeat_Ham (C_Info)
{
	npc         = PC_Hero;
	nr          = 2;
	condition   = PC_CookMeat_Ham_Condition;
	information = PC_CookMeat_Ham_Info;
	permanent   = TRUE;
	description = "Cook ham";
};

FUNC VOID CookMeat_ChooseBack ()
{
	Info_ClearChoices (PC_CookMeat_RawMeat);
	Info_ClearChoices (PC_CookMeat_Ham);
};

FUNC VOID CookMeat_CookBatch (var int amount)
{
	if ((amount > 0) && (Npc_HasItems (hero, CookMeat_RawItem) >= amount))
	{
		Npc_RemoveInvItems (hero, CookMeat_RawItem, amount);
		CreateInvItems (hero, CookMeat_CookedItem, amount);
		Print (PRINT_CookingSuccess);
	}
	else
	{
		Print (PRINT_ProdItemsMissing);
	};

	CookMeat_ChooseBack ();
	B_ENDPRODUCTIONDIALOG ();
};

FUNC VOID CookMeat_CookOne ()
{
	CookMeat_CookBatch (1);
};

FUNC VOID CookMeat_CookFive ()
{
	CookMeat_CookBatch (5);
};

FUNC VOID CookMeat_CookTen ()
{
	CookMeat_CookBatch (10);
};

FUNC VOID CookMeat_CookAll ()
{
	CookMeat_CookBatch (Npc_HasItems (hero, CookMeat_RawItem));
};

FUNC VOID CookMeat_ChooseAmount (var int menu, var int rawItem, var int cookedItem)
{
	var int available;
	CookMeat_RawItem = rawItem;
	CookMeat_CookedItem = cookedItem;
	available = Npc_HasItems (hero, rawItem);

	Info_ClearChoices (menu);
	Info_AddChoice (menu, DIALOG_BACK, CookMeat_ChooseBack);
	if (available >= 1)
	{
		Info_AddChoice (menu, "All", CookMeat_CookAll);
		if (available >= 10)
		{
			Info_AddChoice (menu, "10", CookMeat_CookTen);
		};
		if (available >= 5)
		{
			Info_AddChoice (menu, "5", CookMeat_CookFive);
		};
		Info_AddChoice (menu, "1", CookMeat_CookOne);
	};
};

FUNC INT PC_CookMeat_RawMeat_Condition ()
{
	return ((PLAYER_MOBSI_PRODUCTION == MOBSI_PAN) && (Npc_HasItems (hero, ItFoMuttonRaw) > 0));
};

FUNC VOID PC_CookMeat_RawMeat_Info ()
{
	CookMeat_ChooseAmount (PC_CookMeat_RawMeat, ItFoMuttonRaw, ItFoMutton);
};

FUNC INT PC_CookMeat_Ham_Condition ()
{
	return ((PLAYER_MOBSI_PRODUCTION == MOBSI_PAN) && (Npc_HasItems (hero, ITFO_REVIVED_HAM_01_RAW) > 0));
};

FUNC VOID PC_CookMeat_Ham_Info ()
{
	CookMeat_ChooseAmount (PC_CookMeat_Ham, ITFO_REVIVED_HAM_01_RAW, ITFO_REVIVED_HAM_01_COOKED);
};
