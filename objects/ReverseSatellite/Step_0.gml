mode = 1
event_inherited()


stunned_timer = 0;
stunned = false;
charmed = 0
frozen_timer = 0;
frozen = 0;
unable = 0

if unable or pausing image_speed=0



if pausing exit;

cry_timer = timer_go(cry_timer);
if (cry_timer <= 0)
{
	if !audio_is_playing(sndShortKey) and !audio_is_playing(sndLongKey) audio_play_sound(choose(sndShortKey,sndLongKey),10,0)
	cry_timer=irandom_range(3,10)
}

leave_timer = timer_go(leave_timer);
if (alarm_triggered(leave_timer))
{
	leaving = true;
}

position_set(1,-abs(rotary_y(sprite_width/2,sprite_height/2,image_angle,1,1)))

if instance_exists(Seija) {
	if Seija.HP>0{
		leave_timer =2
		leaving = 0
	}
	
}
if instance_exists(ClearItem) leave_timer =1 

if !leaving{
    if x>900 basic_xspeed-=0.1
    if x<500 basic_xspeed+=0.1
    basic_xspeed = max(-3,basic_xspeed)
    basic_xspeed = min(3,basic_xspeed)
    if z>440 basic_zspeed-=0.1
    if z<280 basic_zspeed+=0.1
    basic_zspeed = max(-3,basic_zspeed)
    basic_zspeed = min(3,basic_zspeed)
}else{
    basic_xspeed+=0.1
    basic_xspeed = min(6,basic_xspeed)
    if x> level_right_border or y>640 or z<-40{
        
        instance_destroy()
    }
}


//Land

if !dead{
    NoGravity = true;
    if motion_change_timer > -1 motion_change_timer -= 1*speedModifier
    if ceil(motion_change_timer) == 0{
        if height<=64 basic_yspeed = 0.5
        else if height>=96 basic_yspeed = -0.5
        else basic_yspeed = random(0.5)
        motion_change_timer=30
    }
}else{
    basic_yspeed = 0
    NoGravity = false;
    mask_index=sprEmpty
    if(deathReason=1){
        image_angle-=1
        if height <= 0 {
        if (aboveWater){
            var water;
            water=part_emitter_create(partSystem)
            part_emitter_region(partSystem,water,other.x,other.x,other.ground - other.height,other.ground - other.height,ps_shape_ellipse,ps_distr_linear)
            part_type_life(global.partDotOutlineGravity,15,15)
            part_type_gravity(global.partDotOutlineGravity,0.5,270)
            part_type_speed(global.partDotOutlineGravity,10,20,0,0)
            part_type_color1(global.partDotOutlineGravity,c_aqua)
            part_type_direction(global.partDotOutlineGravity,60,120,0,5)
            part_emitter_burst(partSystem,water,global.partDotOutlineGravity,50)
            part_emitter_destroy(partSystem,water)
            audio_play_sound(sndSplashBig,10,0)
            instance_destroy()
        }else{
            var pe_exp,damage = 0,radius=40;
			if LevelMain.difficulty == game_difficulty.Normal{
				damage = 150
			}else if LevelMain.difficulty == game_difficulty.Hard{
				damage = 300
			}
			if LevelMain.difficulty != game_difficulty.Easy{
				explode(x,y,z,party,radius,damage,0,1)
			}
            pe_exp=part_emitter_create(partSystem)
            part_emitter_region(partSystem,pe_exp,x-radius,x+radius,y-radius,y+radius,ps_shape_ellipse,ps_distr_gaussian)
            part_emitter_burst(partSystem,pe_exp,global.partExplosion,64)
            part_emitter_region(partSystem,pe_exp,x-radius,x+radius,y-radius,y+radius,ps_shape_ellipse,ps_distr_invgaussian)
            part_emitter_burst(partSystem,pe_exp,global.partSmoke,64)
            audio_play_sound(choose(sndExplosion1,sndExplosion2,sndExplosion3,sndExplosion4),10,0)
            
			
			instance_destroy()
        }
        }
    }
    
}

image_speed=1*speedModifier

