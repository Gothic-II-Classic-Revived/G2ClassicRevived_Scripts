// ***************************************************
//  	B_CloseTopics_Mattes ()	(verschiebt Topics in den zugehörigen Log-Ordner bei FAILED oder SUCCESS)	
// ***************************************************
	
func int B_FailClosedGuildTask (var int status)
{
	if (status == LOG_RUNNING)
	|| (status == LOG_OBSOLETE)
	{
		return LOG_FAILED;
	};
	return status;
};

func void B_UpdateGuildRecruitmentLog ()
{
	if (!Hlp_IsValidNpc (hero))
	{
		return;
	};

	// True guild stays the same when the hero transforms or wears a disguise.
	var int guild;
	guild = Npc_GetTrueGuild (hero);
	if (guild != GIL_NONE)
	{
		if (guild != GIL_MIL)
		&& (guild != GIL_PAL)
		&& (MIL_Aufnahme != LOG_SUCCESS)
		{
			MIL_Aufnahme = LOG_FAILED;
		};
		if (guild != GIL_SLD)
		&& (guild != GIL_DJG)
		&& (SLD_Aufnahme != LOG_SUCCESS)
		{
			SLD_Aufnahme = LOG_FAILED;
		};
		if (guild != GIL_NOV)
		&& (guild != GIL_KDF)
		&& (KDF_Aufnahme != LOG_SUCCESS)
		{
			KDF_Aufnahme = LOG_FAILED;
		};
	};

	if (SLD_Aufnahme == LOG_FAILED)
	{
		MIS_Jarvis_SldKO = B_FailClosedGuildTask (MIS_Jarvis_SldKO);
		if (MIS_Jarvis_SldKO == LOG_FAILED)
		&& (Hlp_IsValidNpc (Jarvis))
		{
			Jarvis.aivar[AIV_IGNORE_MURDER] = FALSE;
		};
	};

	B_CloseTopic	(TOPIC_BecomeMIL, MIL_Aufnahme, 0, 2);
	B_CloseTopic	(TOPIC_BecomeSLD, SLD_Aufnahme, 0, 2);
	B_CloseTopic	(TOPIC_BecomeKdF, KDF_Aufnahme, 0, 2);

	if ((KDF_Aufnahme == LOG_FAILED)
	&& (NOV_Aufnahme != TRUE))
	{
		Log_SetTopicStatus (Topic_Kloster, LOG_FAILED);
	}
	else
	{
		B_CloseTopic	(Topic_Kloster, 0, NOV_Aufnahme, 2);
	};
	if ((SLD_Aufnahme == LOG_FAILED)
	&& (Torlof_GenugStimmen != TRUE))
	{
		Log_SetTopicStatus (TOPIC_SLDRespekt, LOG_FAILED);
	}
	else
	{
		B_CloseTopic	(TOPIC_SLDRespekt, 0, Torlof_GenugStimmen, 2);
	};
	B_CloseTopic	(TOPIC_JarvisSLDKo, MIS_Jarvis_SldKO, 0, 2);
	if (guild != GIL_NONE)
	&& (Cord_Approved != TRUE)
	{
		Log_SetTopicStatus (TOPIC_CordProve, LOG_FAILED);
	}
	else
	{
		B_CloseTopic	(TOPIC_CordProve, 0, Cord_Approved, 2);
	};
};

func void B_UpdateMonasteryQuestLog ()
{
	if (!Hlp_IsValidNpc (hero))
	{
		return;
	};

	var int guild;
	guild = Npc_GetTrueGuild (hero);

	// Library access retires the outstanding community assignments.
	if (MIS_KlosterArbeit == LOG_SUCCESS)
	|| (guild == GIL_KDF)
	{
		MIS_NeorasPflanzen = B_FailClosedGuildTask (MIS_NeorasPflanzen);
		MIS_Neorasrezept = B_FailClosedGuildTask (MIS_Neorasrezept);
		MIS_IsgarothWolf = B_FailClosedGuildTask (MIS_IsgarothWolf);
		MIS_ParlanFegen = B_FailClosedGuildTask (MIS_ParlanFegen);
		MIS_GoraxEssen = B_FailClosedGuildTask (MIS_GoraxEssen);
		MIS_GoraxWein = B_FailClosedGuildTask (MIS_GoraxWein);
		MIS_MardukBeten = B_FailClosedGuildTask (MIS_MardukBeten);
	};

	B_CloseTopic	(Topic_Neorasrezept, MIS_Neorasrezept, 0, 2);
	B_CloseTopic	(Topic_NeorasPflanzen, MIS_NeorasPflanzen, 0, 2);
	B_CloseTopic	(Topic_IsgarothWolf, MIS_IsgarothWolf, 0, 2);
	B_CloseTopic	(Topic_ParlanFegen, MIS_ParlanFegen, 0, 2);
	B_CloseTopic	(Topic_GoraxEssen, MIS_GoraxEssen, 0, 2);
	B_CloseTopic	(Topic_GoraxWein, MIS_GoraxWein, 0, 2);
	B_CloseTopic	(Topic_MardukBeten, MIS_MardukBeten, 0, 2);

	if (guild == GIL_KDF)
	&& (Babo_Training != TRUE)
	{
		Log_SetTopicStatus (Topic_BaboTrain, LOG_FAILED);
	}
	else
	{
		B_CloseTopic	(Topic_BaboTrain, 0, Babo_Training, 2);
	};
};

func void B_UpdateThievesGuildLog ()
{
	if (MIS_Andre_GuildOfThieves == LOG_OBSOLETE)
	{
		MIS_Andre_GuildOfThieves = LOG_FAILED;
	};

	if (Andre_Diebesgilde_aufgeraeumt == TRUE)
	|| (MIS_Andre_GuildOfThieves == LOG_SUCCESS)
	{
		MIS_CassiaKelche = B_FailClosedGuildTask (MIS_CassiaKelche);
		MIS_RamirezSextant = B_FailClosedGuildTask (MIS_RamirezSextant);

		if (MIS_Andre_GuildOfThieves == LOG_RUNNING)
		{
			// Andre still needs the running state to tell the hero he took over.
			Log_SetTopicStatus (TOPIC_Revived_ThievesGuild, LOG_FAILED);
		};
	};
	if (MIS_Andre_GuildOfThieves == LOG_FAILED)
	|| (MIS_Andre_GuildOfThieves == LOG_SUCCESS)
	{
		Log_SetTopicStatus (TOPIC_Revived_ThievesGuild, MIS_Andre_GuildOfThieves);
	};
	B_CloseTopic	(Topic_CassiaKelche, MIS_CassiaKelche, 0, 6);
	B_CloseTopic	(Topic_RamirezSextant, MIS_RamirezSextant, Ramirez_Sextant, 6);
};

var int CoragonSilverJournalStatus;

func void B_UpdateCoragonSilverLog ()
{
	if (MIS_Coragon_Silber != LOG_RUNNING)
	&& (MIS_Coragon_Silber != LOG_SUCCESS)
	{
		return;
	};

	if (CoragonSilverJournalStatus == 0)
	{
		Log_CreateTopic (TOPIC_CoragonSilver, LOG_MISSION);
		Log_SetTopicStatus (TOPIC_CoragonSilver, LOG_RUNNING);
		B_LogEntry (TOPIC_CoragonSilver, "Coragon's silver was stolen from his tavern. I should bring back all eight pieces if I find them.");
		CoragonSilverJournalStatus = LOG_RUNNING;
	};

	if (MIS_Coragon_Silber == LOG_SUCCESS)
	&& (CoragonSilverJournalStatus != LOG_SUCCESS)
	{
		B_LogEntry (TOPIC_CoragonSilver, "I returned all eight pieces of silver to Coragon. He rewarded me with a special beer.");
		Log_SetTopicStatus (TOPIC_CoragonSilver, LOG_SUCCESS);
		CoragonSilverJournalStatus = LOG_SUCCESS;
	};
};

func void B_CloseTopics_Mattes ()	
{	
	//--------Addon----------------------
	B_CloseTopic	(Topic_Addon_Fortuno, 0, SC_KnowsFortunoInfos, 6); 
	B_CloseTopic	(Topic_Addon_Hammer, MIS_SnafHammer, 0, 6); 
	B_CloseTopic	(Topic_Addon_Buddler, MIS_Send_Buddler, 0, 4); 
	B_CloseTopic	(Topic_Addon_Logan,MIS_HlpLogan,0,4);
	B_CloseTopic	(Topic_Addon_Stoneplate,MIS_HlpEdgor,0,4); 
	B_CloseTopic	(Topic_Addon_Esteban,MIS_Judas,0,4); 
	B_CloseTopic	(Topic_Addon_Huno,MIS_Huno_Stahl,0,6); 
	B_CloseTopic	(Topic_Addon_Fisk,MIS_Lennar_Lockpick,0,6); 
	B_CloseTopic	(Topic_Addon_Tempel,MIS_BloodwynRaus,0,4); 
	B_CloseTopic	(Topic_Addon_Franco,0,Player_HasTalkedToBanditCamp,4); 
	B_CloseTopic	(Topic_Addon_Senyan,Senyan_Erpressung,0,4); 
	
	//-----Kapitel 1----------------------
	
	B_CloseTopic	(TOPIC_Bandits, MIS_Steckbriefe, 0, 4); 
	
	//-----Lobarts Hof--------------------
	
	B_CloseTopic	(TOPIC_Kleidung, 0, Lobart_Kleidung_Verkauft, 2);	
	B_CloseTopic	(TOPIC_Rueben, MIS_Lobart_Rueben, 0, 3);	
	B_CloseTopic	(TOPIC_Ruebenbringen, MIS_Lobart_RuebenToHilda, 0, 3);
	B_CloseTopic	(TOPIC_Vino, MIS_Vino_Wein, 0, 3);
	B_CloseTopic	(TOPIC_Hilda, MIS_Hilda_PfanneKaufen, 0, 3);
	B_CloseTopic	(TOPIC_Maleth, MIS_Maleth_Bandits, 0, 3);
	
	//----------Zugang zur Stadt--------------------
	B_CloseTopic	(TOPIC_City, 0, Mil_310_schonmalreingelassen, 2);
	
	//----------Oberes Viertel--------------------
	B_CloseTopic	(TOPIC_Lehrling, MIS_Apprentice, 0, 6);
	B_CloseTopic	(TOPIC_OV, 0, Mil_305_schonmalreingelassen, 2);
	
	//----------------Lehrling in Khorinis--------------------
	B_CloseTopic	(TOPIC_Thorben, MIS_Thorben_GetBlessings, 0, 6);
	B_CloseTopic	(TOPIC_Thorben, MIS_Apprentice, 0, 6);
	B_CloseTopic	(TOPIC_BosperWolf, MIS_Bosper_WolfFurs, 0, 6);
	B_CloseTopic	(TOPIC_BosperBogen, MIS_Bosper_Bogen, 0, 6);
	B_CloseTopic	(TOPIC_ConstantinoPlants, MIS_Constantino_BringHerbs, 0, 6);
	B_CloseTopic	(TOPIC_HaradOrk, MIS_Harad_Orc, 0, 6);
	
	//----------------Händler und Diebe--------------------
	if (MIS_Canthars_KomproBrief != 0)
	{
		Log_SetTopicStatus(TOPIC_Canthar, MIS_Canthars_KomproBrief);
	};
	B_CloseTopic	(TOPIC_HakonBanditen, MIS_HakonBandits, 0, 6);
	B_CloseTopic	(TOPIC_Jora, Jora_Gold, 0, 6);
	B_CloseTopic	(TOPIC_JoraDieb, Jora_Dieb, 0, 6);
	B_CloseTopic	(TOPIC_Matteo, MIS_Matteo_Gold, 0, 6);
	B_CloseTopic	(TOPIC_Nagur, MIS_Nagur_Bote, 0, 6);
	B_CloseTopic	(TOPIC_Baltram, MIS_Baltram_ScoutAkil, 0, 6);
	
	
	
	B_CloseTopic	(Topic_CassiaRing, MIS_CassiaRing, 0, 6);
	B_UpdateThievesGuildLog();
	
	//---------------Hafenviertel und Sonstiges -------------------------
	B_CloseTopic	(TOPIC_Ignaz, MIS_Ignaz_Charm, 0, 6);
	B_CloseTopic	(TOPIC_AlrikSchwert, MIS_Alrik_Sword, 0, 6);
	B_CloseTopic	(TOPIC_Alwin, MIS_AttackFellan, 0, 6);
	B_CloseTopic	(TOPIC_Garvell, MIS_Garvell_Infos, 0, 3);
	

	//---------------Aufnahme erste Gilde -------------------------
	B_UpdateGuildRecruitmentLog();
	B_UpdateMonasteryQuestLog();
	B_UpdateCoragonSilverLog();
					
	//--------------- Miliz Missionen  -------------------------				
	B_CloseTopic	(TOPIC_Peck,MIS_Andre_Peck , 0, 6);
	B_CloseTopic	(TOPIC_Warehouse,MIS_ANDRE_WAREHOUSE , 0, 6);
	B_CloseTopic	(TOPIC_Redlight,MIS_Andre_REDLIGHT , 0, 6);
	B_CloseTopic	(TOPIC_Feldraeuber,MIS_AndreHelpLobart , 0, 6);
	
	
	//--------------- KLOSTER  -------------------------				
	
	B_CloseTopic	(Topic_Gemeinschaft, MIS_KlosterArbeit, 0, 2);
	B_CloseTopic	(Topic_OpolosRezept, Opolos_Rezept, 0, 6);
	B_CloseTopic	(Topic_KarrasCharm, MIS_KarrasVergessen, 0, 6);
	
	B_CloseTopic	(TOPIC_FireContest,0 , Fire_Contest, 2);
	B_CloseTopic	(TOPIC_Golem,MIS_GOLEM , 0, 2);
	B_CloseTopic	(TOPIC_Rune,MIS_RUNE , 0, 2);
	B_CloseTopic	(TOPIC_Schnitzeljagd,MIS_SCHNITZELJAGD , 0, 2);
 	
 	B_CloseTopic	(Topic_BaboGaertner,MIS_HelpBabo , 0, 2);
 	B_CloseTopic	(Topic_DyrianDrin,MIS_HelpDyrian , 0, 2);
 	B_CloseTopic	(Topic_OpolosStudy,MIS_HelpOpolos , 0, 2);
 		
 	//--------------- SÖLDNER  -------------------------				
	
	B_CloseTopic	(TOPIC_TorlofPacht,MIS_Torlof_HolPachtVonSekob , 0, 3);
	B_CloseTopic	(TOPIC_TorlofMiliz,MIS_Torlof_BengarMilizKlatschen , 0, 3);
	
 	B_CloseTopic	(Topic_CipherHerb,MIS_Cipher_BringWeed ,0, 2);
 	B_CloseTopic	(Topic_CipherPaket,MIS_Cipher_Paket ,0, 6); 
	B_CloseTopic	(Topic_RodWette,0 ,Rod_WetteGewonnen, 2); 
	B_CloseTopic	(TOPIC_FesterRauber,MIS_Fester_KillBugs ,0, 6); 
	B_CloseTopic	(TOPIC_TheklaEintopf,MIS_Thekla_Paket ,0, 6); 
	
	B_CloseTopic	(TOPIC_SagittaHerb,MIS_Sagitta_Herb ,0, 6); 
	B_CloseTopic	(TOPIC_PepeWolves,MIS_Pepe_KillWolves ,0, 6); 
	B_CloseTopic	(TOPIC_KickBullco,MIS_Pepe_KickBullco ,0, 4); 
	
	B_CloseTopic	(Topic_Frieden,MIS_Lee_Friedensangebot ,0, 6); 


	//--------------- Kapitel 2  -------------------------

	B_CloseTopic	(TOPIC_MISOLDWORLD,MIS_OLDWORLD ,0, 3); 
	B_CloseTopic	(TOPIC_ScoutMine, MIS_ScoutMine,0, 3); 
	B_CloseTopic	(TOPIC_RescueGorn, MIS_RescueGorn,0, 3); 

	B_CloseTopic	(TOPIC_FajethKillSnapper, MIS_Fajeth_Kill_Snapper,0, 3); 
	
	B_CloseTopic	(Topic_OricBruder, 0,OricBruder, 3);
	B_CloseTopic	(TopicBrutusKasse, 0,Brutus_TeachSTR, 6);
	B_CloseTopic	(Topic_TengronRing, 0,TengronRing, 6); 
	B_CloseTopic	(TOPIC_BringMeat, MIS_Engor_BringMeat,0,6); 
	B_CloseTopic	(TOPIC_BilgotEscort, MIS_RescueBilgot,TschuessBilgot,6); 
	B_CloseTopic	(Topic_MarcosJungs, MIS_Marcos_Jungs,0,3);
	
	B_CloseTopic	(TOPIC_Botschaft, MIS_Vatras_Message,0,6); 
	B_CloseTopic	(TOPIC_Lutero, Lutero_Krallen,0,6); 
	B_CloseTopic	(TOPIC_Fernando, 0,Fernando_Erz,6); 
	
	//--------------- Reste  -------------------------
	B_CloseTopic	(TOPIC_PyrokarClearDemonTower, MIS_PyrokarClearDemonTower,0,6); 	
	B_CloseTopic	(TOPIC_HyglasBringBook, MIS_HyglasBringBook,0,6); 	
	B_CloseTopic	(Topic_BabosDocs, MIS_BabosDocs,0,6); 	
	
	B_CloseTopic	(TOPIC_Wolf_BringCrawlerPlates, MIS_Wolf_BringCrawlerPlates,0,6); 	
	B_CloseTopic	(TOPIC_HelpDiegoNW, MIS_HelpDiegoNW,0,6); 	
	B_CloseTopic	(TOPIC_DiegosResidence, MIS_DiegosResidence,0,6); 	

};
