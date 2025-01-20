if pausing exit;
if clickable{

	//Battling
	if (LevelMain.clear == false and !is_time_stopping()){
		if (type>0 and !Picking.frame_lock)
		{
		    //Cancel
		    /*if Picking.type>0 
			{
				picking_reset();
		        audio_play_sound(sndTap,10,0)
		    }
		    //Pickup
		    else */
			if (Picking.type == -1){
				picking_set(type, 0, id, false);
		        audio_play_sound(sndPick,10,0)
		    }
		}
	}
}


