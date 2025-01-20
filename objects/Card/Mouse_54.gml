if pausing exit;

var allow;
allow=0
if instance_exists(CardChooser){
    if !CardChooser.confirmed allow=1
}

if !stop and allow{
	if LevelMain.choosing=1 and (choosing=2 or choosing = 1) {
	    //audio_play_sound(sndThrow,10,0)
	    order=0
	    Energy.choosing_order-=1
	    choosing=3
	    moving_speed=point_distance(x,y,original_x,original_y)/5
	    CardChooser.number-=1
		with (Button)
		{
			if (type == 8)
			{
				image_index = 2;
			}
		}
	}
}