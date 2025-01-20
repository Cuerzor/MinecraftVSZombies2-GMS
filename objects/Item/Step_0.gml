event_inherited();

if pausing exit;

if (moving=0){
	
	if height >0{
		yspeed -=0.5
	}
	if height <=0 {
		yspeed = max(0,yspeed)	
		xspeed = 0
		if yspeed<0{
			if object_index=Emerald or object_index=Ruby 
				audio_play_sound(sndMoneyFalls,10,0)
		}
	}
	if x+32>(Camera.x+400) x=(Camera.x+400)-32
	if x-32<(Camera.x-400) x=(Camera.x-400)+32
	position_set(0,-32)
}else{
	xspeed = 0
}



