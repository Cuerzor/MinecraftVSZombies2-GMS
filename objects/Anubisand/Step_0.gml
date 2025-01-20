event_inherited()

if pausing exit;

cry_timer = timer_go(cry_timer);
if (cry_timer <= 0)
{
	if !frozen
	and !audio_is_playing(sndWitherSkeleton1) 
	and !audio_is_playing(sndWitherSkeleton2) 
	and !audio_is_playing(sndWitherSkeleton3) and mode!=0 and LevelMain.death!=1{
	    audio_play_sound(choose(sndWitherSkeleton1,sndWitherSkeleton2,sndWitherSkeleton3),10,0)
	}
	cry_timer = 150;
}



black_hole_angle -= 15
black_hole_angle = black_hole_angle mod 360

if x >level_left_border + level_border_width and !dead {
	sand_timer = alarm_go_value(sand_timer,speedModifier)
	if sand_timer <=90{
		black_hole_alpha += 1/90*speedModifier
	}else{
		black_hole_alpha -= 1/15
		
	}
}
black_hole_alpha = max(0,black_hole_alpha)
if alarm_triggered(sand_timer){
	sand_timer = 180
	audio_play_sound(sndCave,10,0)
	var xsc=image_xscale,
		ysc=image_yscale,
		f = sign(xsc)*sign(ysc),
		imga= image_angle*f;
	with enemy_create(staff_x,staff_y+rotary_y(0,-39,imga,xsc,ysc),68,party){
		position_init(other.z,other.height+78)
	}
}

body_index = (HP<=maxHP/2)
//Land

if !unable and !dead{
    NoGravity = true;
    if !dead{
        if party=1 and x<=level_left_border + level_border_width and global.GameMode == game_mode.PVE {
            if height>0 height-=64/15 * speedModifier
        }else {
            if height<80 height+=64/15 * speedModifier
            if height>80 height-=64/15 * speedModifier
        }
    }
}else{
    NoGravity = false;
}

if mode and !unable and !dead xspeed=move_speed
else xspeed=0


if(dead){
    xspeed=0
    image_index=0
    if(deathReason=1){
        if(image_angle>-90)image_angle-=5
    }
}
