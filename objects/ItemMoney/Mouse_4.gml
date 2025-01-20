if pausing exit;
if (moving=0 and Picking.type == -1 or Picking.type == -4) and LevelMain.clear=0
{
	moving=1
	image_alpha=1
	xsc=1
	if (object_index!=Diamond) 
	{
		coin_sound_pitch_raise(audio_play_sound(sndCoin,10,0))
	} 
	else 
	{
		audio_play_sound(sndDiamond,10,0);
	}
	Wallet.display_timer=150
	depth=-800


	global.Money+=value
	if global.Money>999990 global.Money=999990
	if global.level!=-1
	{
		save_write_user(userPath, UserSave.Money,global.Money)
	}
}
if instance_exists(TxtBox){
	if TxtBox.type=3 and TxtBox.order=1 
		TxtBox.order=2
}

