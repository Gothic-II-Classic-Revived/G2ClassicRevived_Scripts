// *************************
// Kampf - AI Orc Scout (48)
// *************************

// Scouts give ground under pressure and close in again after a short pause.

INSTANCE FA_ENEMY_PREHIT_48 (C_FightAI)
{
	move[0] = MOVE_JUMPBACK;
	move[1] = MOVE_JUMPBACK;
	move[2] = MOVE_STRAFE;
	move[3] = MOVE_WAIT;
};

INSTANCE FA_ENEMY_STORMPREHIT_48 (C_FightAI)
{
	move[0] = MOVE_STRAFE;
	move[1] = MOVE_JUMPBACK;
};

INSTANCE FA_MY_W_COMBO_48 (C_FightAI)
{
};

INSTANCE FA_MY_W_RUNTO_48 (C_FightAI)
{
	move[0] = MOVE_TURN;
};

INSTANCE FA_MY_W_STRAFE_48 (C_FightAI)
{
};

INSTANCE FA_MY_W_FOCUS_48 (C_FightAI)
{
	move[0] = MOVE_ATTACK;
	move[1] = MOVE_ATTACK;
	move[2] = MOVE_ATTACK;
	move[3] = MOVE_WAIT;
	move[4] = MOVE_WAIT;
	move[5] = MOVE_STRAFE;
};

INSTANCE FA_MY_W_NOFOCUS_48 (C_FightAI)
{
	move[0] = MOVE_TURN;
};

INSTANCE FA_MY_G_COMBO_48 (C_FightAI)
{
};

INSTANCE FA_MY_G_RUNTO_48 (C_FightAI)
{
	move[0] = MOVE_RUN;
	move[1] = MOVE_RUN;
	move[2] = MOVE_RUN;
	move[3] = MOVE_ATTACK;
};

INSTANCE FA_MY_G_STRAFE_48 (C_FightAI)
{
};

INSTANCE FA_MY_G_FOCUS_48 (C_FightAI)
{
	move[0] = MOVE_RUN;
	move[1] = MOVE_RUN;
	move[2] = MOVE_STRAFE;
	move[3] = MOVE_WAIT;
};

INSTANCE FA_MY_FK_FOCUS_48 (C_FightAI)
{
	move[0] = MOVE_RUN;
};

INSTANCE FA_MY_G_FK_NOFOCUS_48 (C_FightAI)
{
	move[0] = MOVE_TURN;
};

INSTANCE FA_MY_FK_FOCUS_FAR_48 (C_FightAI)
{
	move[0] = MOVE_ATTACK;
};

INSTANCE FA_MY_FK_NOFOCUS_FAR_48 (C_FightAI)
{
	move[0] = MOVE_TURN;
};

INSTANCE FA_MY_FK_FOCUS_MAG_48 (C_FightAI)
{
	move[0] = MOVE_ATTACK;
	move[1] = MOVE_WAIT_EXT;
	move[2] = MOVE_WAIT_EXT;
	move[3] = MOVE_WAIT_EXT;
};

INSTANCE FA_MY_FK_NOFOCUS_MAG_48 (C_FightAI)
{
	move[0] = MOVE_TURN;
};
