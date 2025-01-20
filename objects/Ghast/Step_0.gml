event_inherited()

if unable or pausing image_speed=0

if pausing exit;

cry_timer = timer_go(cry_timer);
if (alarm_triggered(cry_timer))
{
	if !frozen 
	and !audio_is_playing(sndGhast1)
	and !audio_is_playing(sndGhast2) 
	and !audio_is_playing(sndGhast3) 
	and !audio_is_playing(sndGhast4) 
	and !audio_is_playing(sndGhast5) 
	and !audio_is_playing(sndGhast6) 
	and !audio_is_playing(sndGhast7) 
	and mode!=0 and LevelMain.death!=1{
	    audio_play_sound(choose(sndGhast1,sndGhast2,sndGhast3,sndGhast4,sndGhast5,sndGhast6,sndGhast7),10,0)
	}
	cry_timer=150;
}

if (largening)
{
	basic_xscale += 1/15;
	basic_xscale = min(1,basic_xscale);
	basic_yscale = basic_xscale;
	if (basic_xscale >= 1)
	{
		largening = false;
	}
}
//Land

if !unable{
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
    
    if (aboveWater){
        
        if height < 0 {
            fallSpeed -= 1;
            fallSpeed *= 0.85;
            fallSpeed += 4*min(sprite_height,-height)/(sprite_height);
        }
        
        if height - fallSpeed >= 0  and height < 0{
            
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
        }
    }
}

sprite_index=sprGhast
image_speed=1/20*speedModifier

if mode!=0{
	
	var facing;
	
	
	if instance_exists(atkobj) 
	{
		facing = false;
		if (image_xscale > 0)
		{
			if (atkobj.x < x)
			{
				facing = true;
			}
		}
		else
		{
			if (atkobj.x > x)
			{
				facing = true;
			}
		}
		if x<=level_right_border and row=atkobj.row and !atkobj.invisible 
		{
			if (facing)
			{
		        mode=2
		    }
			else atkobj=-4
		}
		else atkobj=-4
	}
	else atkobj=-4

    with (Object)
	{
		facing = false;
		if (other.image_xscale > 0)
		{
			if (x < other.x)
			{
				facing = true;
			}
		}
		else
		{
			if (x > other.x)
			{
				facing = true;
			}
		}
        if row=other.row and !invisible and !dead and other.party!=party 
		{
			if (facing)
			{
		        if (instance_exists(other.atkobj))
				{
		            if (abs(other.x-x)<abs(other.x-other.atkobj.x) xor !other.party )
						other.atkobj=id
		        }
				else 
				{
					other.atkobj=id
				}
			}
        }
    }
    
	if !dead and !unable 
		fire=alarm_go_value(fire,speedModifier)

	if !instance_exists(atkobj) fire=150

	if mode and !unable and !dead xspeed=move_speed
	else xspeed=0

	if ceil(fire)=0{
	    audio_play_sound(sndFireBall,10,0)
	    var charge;
	    charge=instance_create_depth(x-10*image_xscale,y-10*image_yscale,depth,FireCharge)
	    charge.party=party
	    charge.height=height+10
	    charge.z=z
	    charge.damage=150
		if (LevelMain.difficulty == game_difficulty.Hard) charge.damage*=2
	    charge.row=row
	    var charge_dir = point_direction(x-10,Theight-10,atkobj.x,atkobj.Theight + (atkobj.bbox_bottom-atkobj.bbox_top)/2);
	    charge.xspeed=lengthdir_x(7,charge_dir);
	    charge.yspeed=lengthdir_y(7,charge_dir);
		charge.zspeed=0
	    charge.owner=id
	    fire=150
	}
	if fire<=15 sprite_index=sprGhastFire

	if abs(fire-15)<3 and !audio_is_playing(fire_sound){
		fire_sound = audio_play_sound(sndGhastFire,10,0)
	}
}

if(dead){
    fire=-1
    sprite_index=sprGhast
    xspeed=0
    image_index=0
    if(deathReason=1){
        if(image_angle>-90)image_angle-=5
    }
}




