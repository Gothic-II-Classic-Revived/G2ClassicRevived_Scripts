
PROTOTYPE Mst_Default_Psionic(C_Npc)			
{
	//----- Monster ----
	name							=	"Apocalyptic Psionic";
	guild							=	GIL_FANATIC;
	aivar[AIV_MM_REAL_ID]			= 	ID_FANATIC;

	//----- Attributes ----
	B_SetMonsterAttributesForLevel(self, 20);

	//----- Protections ----
	protection	[PROT_BLUNT]		=	150;
	protection	[PROT_EDGE]			=	150;
	protection	[PROT_POINT]		=	150;
	protection	[PROT_FIRE]			=	150;
	protection	[PROT_FLY]			=	150;
	protection	[PROT_MAGIC]		=	150;
	
	//----- Damage Types ----
	damagetype 						=	DAM_EDGE;

	//----- Kampf-Taktik ----
	fight_tactic	=	FAI_ZOMBIE;

	//----- Senses & Ranges ----
	senses			= 	SENSE_HEAR | SENSE_SEE | SENSE_SMELL;
	senses_range	=	PERC_DIST_MONSTER_ACTIVE_MAX;

	aivar[AIV_MM_FollowTime]	= FOLLOWTIME_MEDIUM;
	aivar[AIV_MM_FollowInWater] = FALSE;
	
	//----- Daily Routine ----
	start_aistate				= ZS_MM_AllScheduler;

	aivar[AIV_MM_RestStart] 	= OnlyRoutine;
};


//**************************************************************
//	Zombie Novice
//**************************************************************
INSTANCE Zombie_Novice01	(Mst_Default_Psionic)
{
	name						=	"Undead Novice";
	
	Mdl_SetVisual			(self,	"Zombie.mds");
	//								Body-Mesh		Body-Tex	Skin-Color	Head-MMS	Head-Tex	Teeth-Tex	ARMOR
	Mdl_SetVisualBody 		(self,	"Zom_Body",		0,			1,			"Zom_Head", 1,  		DEFAULT,	-1);
};
//-------------------------------------------------------------
INSTANCE Zombie_Novice02	(Mst_Default_Psionic)
{
	name						=	"Undead Novice";
	
	Mdl_SetVisual			(self,	"Zombie.mds");
	//								Body-Mesh		Body-Tex	Skin-Color	Head-MMS	Head-Tex	Teeth-Tex	ARMOR
	Mdl_SetVisualBody 		(self,	"Zom_Body",		0,			1,			"Zom_Head", 1,  		DEFAULT,	-1);
};
//-------------------------------------------------------------
INSTANCE Zombie_Novice03	(Mst_Default_Psionic)
{
	name						=	"Undead Novice";

	Mdl_SetVisual			(self,	"Zombie.mds");
	//								Body-Mesh		Body-Tex	Skin-Color	Head-MMS	Head-Tex	Teeth-Tex	ARMOR
	Mdl_SetVisualBody 		(self,	"Zom_Body",		0,			1,			"Zom_Head", 1,  		DEFAULT,	-1);
};


//**************************************************************
//	Skeleton Templar
//**************************************************************
INSTANCE Skeleton_Templar	(Mst_Default_Psionic)
{
	name						=	"Undead Templar";

	B_SetMonsterAttributesForLevel(self, 30);
	fight_tactic	=	FAI_HUMAN_STRONG;

	Mdl_SetVisual		(self,	"HumanS.mds");
	//Mdl_ApplyOverlayMds 	(self,	"humans_skeleton.mds"); //FIXME s.Skeleton.
	Mdl_ApplyOverlayMds 	(self,	"humans_1hST1.mds");
	Mdl_ApplyOverlayMds 	(self,	"humans_2hST2.mds");
	Mdl_ApplyOverlayMds 	(self,	"humans_BowT1.mds");
	Mdl_ApplyOverlayMds 	(self,	"humans_CBowT1.mds");
	//							Body-Mesh		Body-Tex	Skin-Color	Head-MMS	Head-Tex	Teeth-Tex	ARMOR
	B_SetNpcFullVisual (self, MALE, "Ske_Head", 0, Body_P_Hum_Naked, Body_Sick, Teeth_Yellow, ITAR_REVIVED_TPL_SKELETON);

	EquipItem (self, ITMW_REVIVED_2H_SWORD_LIGHT_02);
};
