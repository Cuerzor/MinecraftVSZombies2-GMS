if (LevelMain.pausing=0 and LevelMain.clear=0 and LevelMain.choosing=0)
{
	if Picking.type == 0 
	{
	    picking_reset();
	    audio_play_sound(sndTap,10,0)
	}
	else if Picking.type == -1 
	{
	    picking_set(0,0,noone,false);
	    audio_play_sound(sndShovel,10,0)
	}
}