event_inherited()
position_update(-leg_height)


if pausing exit;

if dead and !LevelMain.clear{
    if music != mscTeruharijou {
        mm_play(mscTeruharijou)
        music = mscTeruharijou
        musicVolumeModifier = 0
    }
    musicVolumeSpeed = 1/60
    mm_set_volume(mscSeija,mm_get_volume(mscSeija)-1/60)
    if mm_get_volume(mscSeija) <= 0 mm_stop(mscSeija)
    EnemyController.wave = 42
	
	
}

if !dead{
	with Object {
		if original_party == other.party{
			if charmed {
				audio_play_sound(sndMindClear,10,0)
				repeat (30){
					with instance_create_depth(x,y-sprite_height/2,-709,DarkSmoke){
						type = 1
						angle = random(360)
						radius = random_range(5,15)
					}
				}
				
				charmed = 0;
				controller = noone;
				mind_clearable = 1;
				charmer_party = original_party;
				party = original_party;
			}
			
		}
	}
}else{
	if reverser_dropped = 0{
		with enemy_create(level_right_border-120,392-800,15,party){
			position_init(392,800)
		}
		audio_play_sound(sndMiss,10,0)
		instance_create_depth(x,y,-860,MissEffect)
		reverser_dropped = 1
	}
}


//缓冲动作
actPausing=0




if levitated == 1{
	yspeed +=2
	if height>200 levitated = 0
}
if height> 1 {
	if levitated == 0{
    yspeed -=2
    if height+yspeed <=0  {
        height = 0
        yspeed = max(0,yspeed);
    }
	}
	if action = 1{
		motion_frame = min(50,motion_frame)
		motion_frame += 1
		x = lerp(start_x,target_x, ease_in_and_out(motion_frame / 50))
		z = lerp(start_z,target_z, ease_in_and_out(motion_frame / 50))
	}
}
else {
	motion_frame = 0
    height = 0
    yspeed = max(0,yspeed);
}

if !dead{
	if yspeed <= 0 {
		if image_angle !=0{
			if image_angle > 0 and image_angle -abs(yspeed) <= 0 {
				image_angle=0
			}else{
				image_angle-=abs(yspeed)
			}
			
		}
	}else{
		if image_angle !=180{
			if image_angle < 180 and image_angle +abs(yspeed) >= 180{
				image_angle=180
			}else{
				image_angle+=abs(yspeed)
			}
			
		}
	}
}
//死亡动作
if dead if action!= 5 seija_action_play(5)

if action = 1 and height>0 actPausing = 1

//body_back = 0
if !actPausing {
    switch action{
		case 0:
			body_back = 1
			seija_action_stand(speedModifier)
        break;
        case 1:
			seija_action_jump(speedModifier)
        break;
        case 2:
			body_back = 1
			seija_action_upthrow(speedModifier)
        break;
		case 3:
			body_back = 1
			seija_action_reverse(speedModifier)
        break;
		case 4:
			body_back = 1
			seija_action_downthrow(speedModifier)
        break;
		case 5:
			head_index = 1
			seija_action_faint(speedModifier)
        break;
    }
}

//动作计时器
actiontimer=alarm_go_value(actiontimer,speedModifier)
if action!=0 or dead actiontimer=90
if actiontimer=0{
	actiontimer = 90
	order+=1
	order = order mod 4
	var allow;
	if order == 2 {
		allow = 0;
		with Weapon if !loyal and party!=other.party  and !spectral allow = 1
		if !allow order += 1
	}if order == 3 {
		if !instance_exists(ReverseSatellite) order += 1
	}
	order = order mod 4
	switch order{
		case 0: seija_action_play(1);
			do {
				target_x = irandom(8)*80+level_left_border + level_border_width + 40
				target_z = irandom(LevelMain.row_count-1)*80+238
			} until (point_distance(x,z,target_x,target_z)>300)
			start_x = x
			start_z = z
		break;
		case 1: seija_action_play(2);
		break;
		case 2: seija_action_play(3);
		break;
		case 3: seija_action_play(4);
		break;
	}
	
}

height = max(0,height)


mode=1
if action=2 or action=3 or action=4 mode=2

shadow_x = x+lengthdir_y(-15,image_angle)
shadow_y=ground
shadow_xscale=max((400-height)/400,0)*(abs(lengthdir_x(sprite_height,image_angle+90))/sprite_height+1)
shadow_yscale=max((400-height)/400,0)

position_update(-leg_height)