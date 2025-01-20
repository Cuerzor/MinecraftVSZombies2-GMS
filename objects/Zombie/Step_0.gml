if LevelMain.stage = 13{
    if mm_get_active(music)==1{
        x = (music_position/game_get_speed(gamespeed_fps)-mm_get_position(music))*160+173
    }else{
        x = 173+40+(music_position-8+LevelMain.dancing_music_timer)*160/game_get_speed(gamespeed_fps)
    }
}



event_inherited()

if pausing exit;

body_index = (HP<=maxHP/2)

if mode!=0{
    if mode=2 and !dead{
        xspeed=0
    }

	if aboveWater and !swimming{
	    height-=3
	    if height<=-30 {
	        var wpe;
	        wpe=part_emitter_create(partSystem)
	        part_emitter_region(partSystem,wpe,x-10,x+10,ground+height+5,ground+height-5,ps_shape_ellipse,ps_distr_linear)
	        part_type_life(global.partDotGravity,15,15)
	        part_type_gravity(global.partDotGravity,0.5,270)
	        part_type_speed(global.partDotGravity,1,5,0,0)
	        part_type_direction(global.partDotGravity,60,120,0,5)
	        if LevelMain.nightmare part_type_color1(global.partDotGravity,c_red)
	        else part_type_color1(global.partDotGravity,c_aqua)
	        part_emitter_burst(partSystem,wpe,global.partDotGravity,10)
	        part_emitter_destroy(partSystem,wpe)
	        audio_play_sound(sndWater,10,0)
	        swimming=1
	    }
	}
	if !aboveWater and height < 0{
		height+=3
	    if swimming{
	        var wpe;
	        wpe=part_emitter_create(partSystem)
	        part_emitter_region(partSystem,wpe,x-10,x+10,ground+height+5,ground+height-5,ps_shape_ellipse,ps_distr_linear)
	        part_type_life(global.partDotGravity,15,15)
	        part_type_gravity(global.partDotGravity,0.5,270)
	        part_type_speed(global.partDotGravity,1,5,0,0)
	        part_type_direction(global.partDotGravity,60,120,0,5)
	        if LevelMain.nightmare part_type_color1(global.partDotGravity,c_red)
	        else part_type_color1(global.partDotGravity,c_aqua)
	        part_emitter_burst(partSystem,wpe,global.partDotGravity,10)
	        part_emitter_destroy(partSystem,wpe)
	        audio_play_sound(sndWater,10,0)
	        swimming = false;
	    }

	}

	if swimming {
	    if height <= -30  
	        NoGravity = true;
	        if !dead height = max(-30,height) 
	}
	if height >= 0 {
		if (swimming)
		{
			var wpe;
	        wpe=part_emitter_create(partSystem)
	        part_emitter_region(partSystem,wpe,x-10,x+10,ground+height+5,ground+height-5,ps_shape_ellipse,ps_distr_linear)
	        part_type_life(global.partDotGravity,15,15)
	        part_type_gravity(global.partDotGravity,0.5,270)
	        part_type_speed(global.partDotGravity,1,5,0,0)
	        part_type_direction(global.partDotGravity,60,120,0,5)
	        if LevelMain.nightmare part_type_color1(global.partDotGravity,c_red)
	        else part_type_color1(global.partDotGravity,c_aqua)
	        part_emitter_burst(partSystem,wpe,global.partDotGravity,10)
	        part_emitter_destroy(partSystem,wpe)
	        audio_play_sound(sndWater,10,0)
	        swimming = false;
		}
		NoGravity = false;
	}

	if inWater if height<=-sprite_height {
	    HP=0
	    deathReason=1
	    }
}

if(dead){
    if(deathReason=1){
        if inWater {
            if height>-96 height-=3
            if height<=-96 {
                var bpe;
                bpe=part_emitter_create(partSystem)
                part_emitter_region(partSystem,bpe,x-10,x+10,ground+5,ground-5,ps_shape_ellipse,ps_distr_linear)
                if LevelMain.nightmare part_emitter_burst(partSystem,bpe,global.partBubbleRed,1)
                else part_emitter_burst(partSystem,bpe,global.partBubble,1)
                part_emitter_destroy(partSystem,bpe)
            }
        }
        if !inWater if(image_angle>-90)image_angle-=5
        xspeed=0
        image_index=0
    }
    if boat{
        boat=0
        var Wood;
        Wood=part_emitter_create(partSystem)
        part_emitter_region(partSystem,Wood,x-12,x+12,y-48,y-48,ps_shape_ellipse,ps_distr_linear)
        part_emitter_burst(partSystem,Wood,global.partWoodPlank,3)
        part_emitter_burst(partSystem,Wood,global.partWoodStick,2)
        part_emitter_destroy(partSystem,Wood)
    }
}



var limbSpeed;
limbSpeed=1/power(2,abs(speedModifier));

if mode=0{
    hand_a+=1
    hand_angle=sin(hand_a/7)*5
}else {
    if mode=1 and !dead {
        leg_a+=1*speedModifier
        leg_angle=sin(leg_a/5)*25
    }else {
        leg_a=0
        leg_angle*=limbSpeed
    }
    
    if mode=2 and !dead{
        hand_a+=1 * damageModifier
        hand_angle=-(sin(hand_a/2)+1)*10
    }else {
        hand_a=0
        hand_angle*=limbSpeed
    }
}