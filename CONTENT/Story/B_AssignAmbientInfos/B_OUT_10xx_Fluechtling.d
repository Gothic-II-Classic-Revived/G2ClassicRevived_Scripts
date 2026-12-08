
///////////////////////////////////////////////////////////////////////
//DIA_OUT_10XX_Fluechtling
///////////////////////////////////////////////////////////////////////

FUNC VOID B_DIA_OUT_10XX_Fluechtling_Stimme7 ()
{
	AI_Output			(self, other, "DIA_B_DIA_OUT_10XX_Fluechtling_07_00"); //Forget it. I'm not going back to jail.
};

FUNC VOID B_DIA_OUT_10XX_Fluechtling_Stimme6 ()
{
	AI_Output			(self, other, "DIA_B_DIA_OUT_10XX_Fluechtling_06_00"); //You haven't come to take us back to jail, have you?
};

///////////////////////////////////////////////////////////////////////
//	Info EXIT 
///////////////////////////////////////////////////////////////////////
INSTANCE DIA_OUT_1031_FLUECHTLING_EXIT   (C_INFO)
{
	npc         = OUT_1031_FLUECHTLING;
	nr          = 999;
	condition   = DIA_OUT_1031_FLUECHTLING_EXIT_Condition;
	information = DIA_OUT_1031_FLUECHTLING_EXIT_Info;
	permanent   = TRUE;
	description = DIALOG_ENDE;
};
FUNC INT DIA_OUT_1031_FLUECHTLING_EXIT_Condition()
{
	return TRUE;
};
FUNC VOID DIA_OUT_1031_FLUECHTLING_EXIT_Info()
{
	AI_StopProcessInfos (self);
};

///////////////////////////////////////////////////////////////////////
//	Info Tip1
///////////////////////////////////////////////////////////////////////
instance DIA_OUT_1031_FLUECHTLING_Tip1		(C_INFO)
{
	npc			 = 	OUT_1031_FLUECHTLING;
	nr			 = 	2;
	condition	 = 	DIA_OUT_1031_FLUECHTLING_Tip1_Condition;
	information	 = 	DIA_OUT_1031_FLUECHTLING_Tip1_Info;
	important	 = 	TRUE;

};
func int DIA_OUT_1031_FLUECHTLING_Tip1_Condition ()
{	
	if (Npc_IsInState (self,ZS_Talk))
		{
			return TRUE;
		};	
};
func void DIA_OUT_1031_FLUECHTLING_Tip1_Info ()
{
	AI_Output			(self, other, "DIA_OUT_1031_FLUECHTLING_Tip1_07_00"); //You'd better stay away from me if you don't want to land in jail.
	B_GivePlayerXP (XP_AmbientKap3);
	
	if (SCFoundMorgahard == FALSE)
	{
		Info_ClearChoices	(DIA_OUT_1031_FLUECHTLING_Tip1);
		Info_AddChoice	(DIA_OUT_1031_FLUECHTLING_Tip1, "I'm not planning on ratting on you.", DIA_OUT_1031_FLUECHTLING_Tip1_frei );
		Info_AddChoice	(DIA_OUT_1031_FLUECHTLING_Tip1, "I have come to arrest you.", DIA_OUT_1031_FLUECHTLING_Tip1_Knast );
		Info_AddChoice	(DIA_OUT_1031_FLUECHTLING_Tip1, "Where is Morgahard, your leader?", DIA_OUT_1031_FLUECHTLING_Tip1_Morgahard );
	};
};
func void DIA_OUT_1031_FLUECHTLING_Tip1_Morgahard ()
{
	AI_Output			(other, self, "DIA_OUT_1031_FLUECHTLING_Tip1_Morgahard_15_00"); //Where is Morgahard, your leader?
	AI_Output			(self, other, "DIA_OUT_1031_FLUECHTLING_Tip1_Morgahard_07_01"); //We split up, so we wouldn't get caught so quickly. No idea where the others are.
	
	Info_AddChoice	(DIA_OUT_1031_FLUECHTLING_Tip1, "Too bad. Then I guess I'll have to get the judge.", DIA_OUT_1031_FLUECHTLING_Tip1_Morgahard_drohen );

};
func void DIA_OUT_1031_FLUECHTLING_Tip1_Morgahard_drohen ()
{
	AI_Output			(other, self, "DIA_OUT_1031_FLUECHTLING_Tip1_Morgahard_drohen_15_00"); //Too bad. Then I guess I'll have to get the judge.
	AI_Output			(self, other, "DIA_OUT_1031_FLUECHTLING_Tip1_Morgahard_drohen_07_01"); //Okay, okay. I suppose some of us have made off to the tavern. But you didn't hear that from me, OK?
	AI_StopProcessInfos (self);
};

func void DIA_OUT_1031_FLUECHTLING_Tip1_Knast ()
{
	AI_Output			(other, self, "DIA_OUT_1031_FLUECHTLING_Tip1_Knast_15_00"); //I have come to arrest you.
	AI_Output			(self, other, "DIA_OUT_1031_FLUECHTLING_Tip1_Knast_07_01"); //Over my dead body.
	AI_StopProcessInfos (self);
	B_Attack (self, other, AR_SuddenEnemyInferno , 1);
};

func void DIA_OUT_1031_FLUECHTLING_Tip1_frei ()
{
	AI_Output			(other, self, "DIA_OUT_1031_FLUECHTLING_Tip1_frei_15_00"); //I'm not planning on ratting on you.
	AI_Output			(self, other, "DIA_OUT_1031_FLUECHTLING_Tip1_frei_07_01"); //If the judge sent you, then you can tell him from us that he can get stuffed.
	
	Info_AddChoice	(DIA_OUT_1031_FLUECHTLING_Tip1, "So what's your crime?", DIA_OUT_1031_FLUECHTLING_Tip1_frei_verbrechen );
};
func void DIA_OUT_1031_FLUECHTLING_Tip1_frei_verbrechen ()
{
	AI_Output			(other, self, "DIA_OUT_1031_FLUECHTLING_Tip1_frei_verbrechen_15_00"); //So what's your crime?
	AI_Output			(self, other, "DIA_OUT_1031_FLUECHTLING_Tip1_frei_verbrechen_07_01"); //That's none of your business.

};

///////////////////////////////////////////////////////////////////////
//	Info PERM
///////////////////////////////////////////////////////////////////////
instance DIA_OUT_1031_FLUECHTLING_PERM		(C_INFO)
{
	npc			 = 	OUT_1031_FLUECHTLING;
	nr			 = 	3;
	condition	 = 	DIA_OUT_1031_FLUECHTLING_PERM_Condition;
	information	 = 	DIA_OUT_1031_FLUECHTLING_PERM_Info;
	important	 = 	TRUE;
	permanent	 = 	TRUE;

};
func int DIA_OUT_1031_FLUECHTLING_PERM_Condition ()
{	
	if (Npc_IsInState (self,ZS_Talk))
		{
			return TRUE;
		};	
};
func void DIA_OUT_1031_FLUECHTLING_PERM_Info ()
{
	B_DIA_OUT_10XX_Fluechtling_Stimme7 ();	
	AI_StopProcessInfos (self);
};

///////////////////////////////////////////////////////////////////////
//	Info EXIT 
///////////////////////////////////////////////////////////////////////
INSTANCE DIA_OUT_1032_FLUECHTLING_EXIT   (C_INFO)
{
	npc         = OUT_1032_FLUECHTLING;
	nr          = 999;
	condition   = DIA_OUT_1032_FLUECHTLING_EXIT_Condition;
	information = DIA_OUT_1032_FLUECHTLING_EXIT_Info;
	permanent   = TRUE;
	description = DIALOG_ENDE;
};
FUNC INT DIA_OUT_1032_FLUECHTLING_EXIT_Condition()
{
	return TRUE;
};
FUNC VOID DIA_OUT_1032_FLUECHTLING_EXIT_Info()
{
	AI_StopProcessInfos (self);
};
///////////////////////////////////////////////////////////////////////
//	Info PERM
///////////////////////////////////////////////////////////////////////
instance DIA_OUT_1032_FLUECHTLING_PERM		(C_INFO)
{
	npc			 = 	OUT_1032_FLUECHTLING;
	nr			 = 	2;
	condition	 = 	DIA_OUT_1032_FLUECHTLING_PERM_Condition;
	information	 = 	DIA_OUT_1032_FLUECHTLING_PERM_Info;
	important	 = 	TRUE;
	permanent	 = 	TRUE;

};
func int DIA_OUT_1032_FLUECHTLING_PERM_Condition ()
{	
	if (Npc_IsInState (self,ZS_Talk))
		{
			return TRUE;
		};	
};
func void DIA_OUT_1032_FLUECHTLING_PERM_Info ()
{
	B_DIA_OUT_10XX_Fluechtling_Stimme6 ();	
	AI_StopProcessInfos (self);
};

///////////////////////////////////////////////////////////////////////
//	Info EXIT 
///////////////////////////////////////////////////////////////////////
INSTANCE DIA_OUT_1033_FLUECHTLING_EXIT   (C_INFO)
{
	npc         = OUT_1033_FLUECHTLING;
	nr          = 999;
	condition   = DIA_OUT_1033_FLUECHTLING_EXIT_Condition;
	information = DIA_OUT_1033_FLUECHTLING_EXIT_Info;
	permanent   = TRUE;
	description = DIALOG_ENDE;
};
FUNC INT DIA_OUT_1033_FLUECHTLING_EXIT_Condition()
{
	return TRUE;
};
FUNC VOID DIA_OUT_1033_FLUECHTLING_EXIT_Info()
{
	AI_StopProcessInfos (self);
};

///////////////////////////////////////////////////////////////////////
//	Info Tip2
///////////////////////////////////////////////////////////////////////
instance DIA_OUT_1033_FLUECHTLING_Tip2		(C_INFO)
{
	npc			 = 	OUT_1033_FLUECHTLING;
	nr			 = 	2;
	condition	 = 	DIA_OUT_1033_FLUECHTLING_Tip2_Condition;
	information	 = 	DIA_OUT_1033_FLUECHTLING_Tip2_Info;
	important	 = 	TRUE;

};
func int DIA_OUT_1033_FLUECHTLING_Tip2_Condition ()
{	
	if (Npc_IsInState (self,ZS_Talk))
		{
			return TRUE;
		};	
};
func void DIA_OUT_1033_FLUECHTLING_Tip2_Info ()
{
	AI_Output			(self, other, "DIA_OUT_1033_FLUECHTLING_Tip2_07_00"); //What do you want from me?
	B_GivePlayerXP (XP_AmbientKap3);
	
	if (SCFoundMorgahard == FALSE)
	{
		Info_ClearChoices	(DIA_OUT_1033_FLUECHTLING_Tip2);
		Info_AddChoice	(DIA_OUT_1033_FLUECHTLING_Tip2, "Relax. I only want to talk.", DIA_OUT_1033_FLUECHTLING_Tip2_frei );
		Info_AddChoice	(DIA_OUT_1033_FLUECHTLING_Tip2, "The judge has sent me to bring you back.", DIA_OUT_1033_FLUECHTLING_Tip2_Knast );
		Info_AddChoice	(DIA_OUT_1033_FLUECHTLING_Tip2, "Where is Morgahard, your leader?", DIA_OUT_1033_FLUECHTLING_Tip2_Morgahard );
	};
};
func void DIA_OUT_1033_FLUECHTLING_Tip2_Morgahard ()
{
	AI_Output			(other, self, "DIA_OUT_1033_FLUECHTLING_Tip2_Morgahard_15_00"); //Where is Morgahard, your leader?
	AI_Output			(self, other, "DIA_OUT_1033_FLUECHTLING_Tip2_Morgahard_07_01"); //I don't want any trouble. Go to the landowner. He wanted to hide himself with the mercenaries. And now leave me alone.
	AI_StopProcessInfos (self);
};

func void DIA_OUT_1033_FLUECHTLING_Tip2_Knast ()
{
	AI_Output			(other, self, "DIA_OUT_1033_FLUECHTLING_Tip2_Knast_15_00"); //The judge has sent me to bring you back.
	AI_Output			(self, other, "DIA_OUT_1033_FLUECHTLING_Tip2_Knast_07_01"); //NO.
	AI_StopProcessInfos (self);
	B_Attack (self, other, AR_SuddenEnemyInferno , 1);
};

func void DIA_OUT_1033_FLUECHTLING_Tip2_frei ()
{
	AI_Output			(other, self, "DIA_OUT_1033_FLUECHTLING_Tip2_frei_15_00"); //Relax. I only want to talk.
	AI_Output			(self, other, "DIA_OUT_1033_FLUECHTLING_Tip2_frei_07_01"); //But I don't want to talk to you. Beat it, man.
	
	Info_AddChoice	(DIA_OUT_1033_FLUECHTLING_Tip2, "You're really scared shitless, aren't you?", DIA_OUT_1033_FLUECHTLING_Tip2_frei_verbrechen );
};
func void DIA_OUT_1033_FLUECHTLING_Tip2_frei_verbrechen ()
{
	AI_Output			(other, self, "DIA_OUT_1033_FLUECHTLING_Tip2_frei_verbrechen_15_00"); //You're really scared shitless, aren't you?
	AI_Output			(self, other, "DIA_OUT_1033_FLUECHTLING_Tip2_frei_verbrechen_07_01"); //You can talk. The gallows isn't waiting for you if you get caught.

};

///////////////////////////////////////////////////////////////////////
//	Info PERM
///////////////////////////////////////////////////////////////////////
instance DIA_OUT_1033_FLUECHTLING_PERM		(C_INFO)
{
	npc			 = 	OUT_1033_FLUECHTLING;
	nr			 = 	3;
	condition	 = 	DIA_OUT_1033_FLUECHTLING_PERM_Condition;
	information	 = 	DIA_OUT_1033_FLUECHTLING_PERM_Info;
	important	 = 	TRUE;
	permanent	 = 	TRUE;

};
func int DIA_OUT_1033_FLUECHTLING_PERM_Condition ()
{	
	if (Npc_IsInState (self,ZS_Talk))
		{
			return TRUE;
		};	
};
func void DIA_OUT_1033_FLUECHTLING_PERM_Info ()
{
	B_DIA_OUT_10XX_Fluechtling_Stimme7 ();	
	AI_StopProcessInfos (self);
};

///////////////////////////////////////////////////////////////////////
//	Info EXIT 
///////////////////////////////////////////////////////////////////////
INSTANCE DIA_OUT_1034_FLUECHTLING_EXIT   (C_INFO)
{
	npc         = OUT_1034_FLUECHTLING;
	nr          = 999;
	condition   = DIA_OUT_1034_FLUECHTLING_EXIT_Condition;
	information = DIA_OUT_1034_FLUECHTLING_EXIT_Info;
	permanent   = TRUE;
	description = DIALOG_ENDE;
};
FUNC INT DIA_OUT_1034_FLUECHTLING_EXIT_Condition()
{
	return TRUE;
};
FUNC VOID DIA_OUT_1034_FLUECHTLING_EXIT_Info()
{
	AI_StopProcessInfos (self);
};
///////////////////////////////////////////////////////////////////////
//	Info PERM
///////////////////////////////////////////////////////////////////////
instance DIA_OUT_1034_FLUECHTLING_PERM		(C_INFO)
{
	npc			 = 	OUT_1034_FLUECHTLING;
	nr			 = 	2;
	condition	 = 	DIA_OUT_1034_FLUECHTLING_PERM_Condition;
	information	 = 	DIA_OUT_1034_FLUECHTLING_PERM_Info;
	important	 = 	TRUE;
	permanent	 = 	TRUE;

};
func int DIA_OUT_1034_FLUECHTLING_PERM_Condition ()
{	
	if (Npc_IsInState (self,ZS_Talk))
		{
			return TRUE;
		};	
};
func void DIA_OUT_1034_FLUECHTLING_PERM_Info ()
{
	B_DIA_OUT_10XX_Fluechtling_Stimme6 ();	
	AI_StopProcessInfos (self);
};

///////////////////////////////////////////////////////////////////////
//	Info EXIT 
///////////////////////////////////////////////////////////////////////
INSTANCE DIA_OUT_1035_FLUECHTLING_EXIT   (C_INFO)
{
	npc         = OUT_1035_FLUECHTLING;
	nr          = 999;
	condition   = DIA_OUT_1035_FLUECHTLING_EXIT_Condition;
	information = DIA_OUT_1035_FLUECHTLING_EXIT_Info;
	permanent   = TRUE;
	description = DIALOG_ENDE;
};
FUNC INT DIA_OUT_1035_FLUECHTLING_EXIT_Condition()
{
	return TRUE;
};
FUNC VOID DIA_OUT_1035_FLUECHTLING_EXIT_Info()
{
	AI_StopProcessInfos (self);
};
///////////////////////////////////////////////////////////////////////
//	Info PERM
///////////////////////////////////////////////////////////////////////
instance DIA_OUT_1035_FLUECHTLING_PERM		(C_INFO)
{
	npc			 = 	OUT_1035_FLUECHTLING;
	nr			 = 	2;
	condition	 = 	DIA_OUT_1035_FLUECHTLING_PERM_Condition;
	information	 = 	DIA_OUT_1035_FLUECHTLING_PERM_Info;
	important	 = 	TRUE;
	permanent	 = 	TRUE;

};
func int DIA_OUT_1035_FLUECHTLING_PERM_Condition ()
{	
	if (Npc_IsInState (self,ZS_Talk))
		{
			return TRUE;
		};	
};
func void DIA_OUT_1035_FLUECHTLING_PERM_Info ()
{
	B_DIA_OUT_10XX_Fluechtling_Stimme7 ();	
	AI_StopProcessInfos (self);
};









