event_inherited()


if pausing exit;

cry_timer = alarm_go(cry_timer)

if alarm_triggered(cry_timer) and ! dead{
    if !frozen
    and !audio_is_playing(sndMutant1) 
    and !audio_is_playing(sndMutant2) 
    and mode!=0 and LevelMain.death!=1{
        audio_play_sound(choose(sndMutant1,sndMutant2),10,0)
    }cry_timer=150
}

if mode!=0{
    if mode=2 or dead or throwing_imp{
        xspeed=0
    }
}
if (HP>maxHP*2/3) body_index = 0
if (HP<=maxHP*2/3 and HP>maxHP*1/3) body_index = 1
if (HP<=maxHP*1/3) body_index = 2
arm_index = (HP<=maxHP*2/3)
head_index = (HP<=maxHP*1/3)
leg_index = (HP<=maxHP*1/3)

if aboveWater and !swimming{
    height-=10
    if height<=-58 {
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
        audio_play_sound(sndSplashBig,10,0)
        swimming=1
    }
}
if !aboveWater and swimming{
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


if mode == 1 and HP<= maxHP/2 and have_imp {
    if image_xscale > 0{
        if x > camera_get_view_x(view_camera[0])+400{
            throwing_imp = 1
        }
    }else{
        if x < camera_get_view_x(view_camera[0])+400{
            throwing_imp = 1
        }
    }
}

if !unable and !dead{

	if (mode != 0)
	{
	    if !throwing_imp{
	        var inRange;
	        with Object if row = other.row and party!=other.party and Theight<other.Theight+other.attack_height and Theight >= other.Theight -64 and !dead and !invisible {
	            if other.image_xscale > 0 inRange = x>other.x-80*other.image_xscale and x< other.x
	            else inRange = x<other.x-80*other.image_xscale and x> other.x
	            if inRange{
	                other.mode = 2
	            }
	        }
	    }
	}

	if mode == 0 {
		if (action != 5)
			mutant_action_play(5)
	}
	else if mode == 1 
	{
        if !throwing_imp{ 
            if action != 1 mutant_action_play(1)
        }else{
            if action != 3 mutant_action_play(3)
        }
    }if mode == 2 and action != 2{
        mutant_action_play(2)
        hammered = 0
        audio_play_sound(sndMutant2,10,0)
        cry_timer=150
    }

}
if(dead and action!=4){
    if(deathReason=1){
        mutant_action_play(4)
        if !Dsounded audio_play_sound(death_sound,10,0)
        with object_index Dsounded=1
    }
}

shadow_xscale = 1.5*abs(lengthdir_x(sprite_height,image_angle+90))/sprite_height+1
shadow_x = max(1.5,bbox_left+(bbox_right - bbox_left)/2)

//ӵ
if handing_hammer == 0{    
    hammer_vspeed +=0.5
    hammer_y+=hammer_vspeed
    if hammer_y>256{
        hammer_y=256
        if hammer_type!= 1 hammer_vspeed*=(-3/5)
        else hammer_vspeed=0
    }
}

catching_imp = 0

if !actPausing {
    switch action{
        case 1: mutant_action_walk(1*speedModifier)
        break;
        case 2: mutant_action_hammer(1*speedModifier)
            if actionFrame >= 40 and hammered == 0{
                hammered = 1
                var room_type;
				if LevelMain.stage != 7 room_type = 0 
				else room_type = 1
                if height<=0{
                    with Room{
                        if row = other.row{
                            if other.image_xscale > 0 
                                inRange = other.x-80*other.image_xscale>x and other.x-80*other.image_xscale<x+80
                            else 
                                inRange = other.x+80*other.image_xscale>x and other.x+80*other.image_xscale<x+80
                            if inRange room_type = type
                        } 
                    }
                    if room_type == 0 audio_play_sound(sndThump,10,0)
                    else if room_type == 1 audio_play_sound(sndSplashBig,10,0)
                    Camera.shake = 15
                }
                
                with Object if row = other.row and party!=other.party and !invisible and Theight<other.Theight+other.attack_height and Theight>=other.Theight-64 and !dead  {
                    if other.image_xscale > 0 inRange = x>other.x-120*other.image_xscale and x< other.x
                    else inRange = x<other.x-120*other.image_xscale and x> other.x
                    if inRange{
                        if object_index != DiamondSpikes {
                            if aboveWater == 0{
                                if object_index!=MutantZombie and object_get_parent(object_index)!=Boss {
                                    behurt(maximum,1,3,1)
                                    if HP <= 0 audio_play_sound(sndSmash,10,0)
                                }else behurt(900,1,3,1)
                                
                            }else if aboveWater == 1{
                                behurt(maximum,1,3,1)
                                if object_index!=MutantZombie {
                                    deathReason = 2
                                }
                                else deathReason = 1
                                var wpe;
                                wpe=part_emitter_create(other.partSystem)
                                part_emitter_region(other.partSystem,wpe,x-10,x+10,ground+height+5,ground+height-5,ps_shape_ellipse,ps_distr_linear)
                                part_type_life(global.partDotGravity,15,15)
                                part_type_gravity(global.partDotGravity,0.5,270)
                                part_type_speed(global.partDotGravity,1,5,0,0)
                                part_type_direction(global.partDotGravity,60,120,0,5)
                                if LevelMain.nightmare part_type_color1(global.partDotGravity,c_red)
                                else part_type_color1(global.partDotGravity,c_aqua)
                                part_emitter_burst(other.partSystem,wpe,global.partDotGravity,10)
                                part_emitter_destroy(other.partSystem,wpe)
                                audio_play_sound(sndSplashBig,10,0)
                                
                            }
                        }
                        else HP -=300
                    }       
                }
            }
        break;
        case 3: 
			mutant_action_throw(1*speedModifier)
            if actionFrame >25 and actionFrame <=35{
                catching_imp = 1
            }
			break;
        
        case 4: 
			mutant_action_death(1*speedModifier)
            if have_imp = 1 and imp_height > -66 imp_height -=2
			break;
			
		case 5: 
			mutant_action_stand(1*speedModifier)
			break;
    }
}

