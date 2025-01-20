if pausing exit;

if (moving=0 and Picking.type == -1){
	moving=1
	
	LevelMain.energy += energy;
	
	image_alpha=1
	disappear_timer =-1

	points_sound_pitch_raise(audio_play_sound(sndPoints,10,0))
	depth=-800
	}
	if instance_exists(TxtBox){
		if global.level=0 and TxtBox.order=4 TxtBox.order=5
}