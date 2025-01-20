event_inherited()



if pausing exit;
wolf_index += 1
wolf_index = wolf_index mod 6
//
actPausing=0

if dead and !LevelMain.clear{
    if music != mscTeruharijou {
        mm_play(mscTeruharijou)
        music = mscTeruharijou
        music_set_volume(0,1/60)
    }
    mm_set_volume(mscKagerou,mm_get_volume(mscKagerou)-1/60)
    if mm_get_volume(mscKagerou) <= 0 mm_stop(mscKagerou)
    EnemyController.wave = 42
	
}

var controlled;
controlled = 0
with Reverser{
    if summoner = 1 and !dead and party == other.party controlled = 1
}
if controlled =0 {
    if !dead audio_play_sound(sndMindClear,10,0)
    HP = 0
}



if height> 1 {
    yspeed -=2
    
    if height+yspeed <=0  {
        if yspeed<-10 if !dead {
            xspeed = 0
        }
        height = 0
        yspeed = max(0,yspeed);
    }
}
else {
    height = 0
    yspeed = max(0,yspeed);
}

if action == 3 or action == 4 head_sprite = sprKagerouHeadClosed
else  head_sprite = sprKagerouHead

if dead {
	if action < 3 {
		if xspeed>=0 kagerou_action_play(3)
		else kagerou_action_play(4)
	}
	if awake and action<5{
		if action == 3 kagerou_action_play(5)
		if action == 4 kagerou_action_play(6)
	}
}

if !actPausing {
    switch action{
		case 0:kagerou_action_stand(speedModifier)
        break;
        case 1:kagerou_action_transform_out(speedModifier)
        break;
		case 2:kagerou_action_transform_in(speedModifier)
        break;
        case 3:kagerou_action_faint_right(speedModifier)
        break;
		case 4:kagerou_action_faint_left(speedModifier)
        break;
		case 5:kagerou_action_wake_right(speedModifier)
        break;
		case 6:kagerou_action_wake_left(speedModifier)
        break;
    }
}

if dead {
	ready_to_charge = 0
	charging = 0
}

if charging and !dead {
	ready_to_charge = 0
	sprite_index = sprChargingKagerou
	var dis,dir,spd;
	dis = point_distance(x,z,charging_x,charging_z)
	dir = point_direction(x,z,charging_x,charging_z)
	if (LevelMain.difficulty == game_difficulty.Easy)
		spd = dis/10*speedModifier
	else if (LevelMain.difficulty == game_difficulty.Normal)
		spd = dis/7*speedModifier
	else if (LevelMain.difficulty == game_difficulty.Hard)
		spd = dis/3*speedModifier
	xspeed=lengthdir_x(spd,dir)
	zspeed=lengthdir_y(spd,dir)
	
	with (Object){
		var coled = 0;
		with other{
			if place_meeting(x,y-46,other.id) coled = 1
		}
		if party !=other.party and row == other.row and !dead and coled{
			behurt(spd*2,1,0,0)
		}
	}
	image_speed = speedModifier
	if point_distance(x,z,charging_x,charging_z)<=1{
		if charging_times<=0{
			charging = 0
			kagerou_action_play(1)
		}else{
			do{
				charging_x = irandom(600)+420
				charging_z = irandom(400)+160
			}until point_distance(x,z,charging_x,charging_z) >=300
			charging_times -= 1
			audio_play_sound(sndKagerouWolf,10,0)
		}
	}transform_index = 6
}else{
	xspeed *=6/7
	zspeed *=6/7
	sprite_index = sprKagerouBoss
	if ready_to_charge = 0 transform_index -= speedModifier
	else  {
		transform_index += speedModifier
		if transform_index == 6 charging = 1
	}
	
	transform_index  = clamp(transform_index,0,6)
	
}
	if transform_index > 0{
		skirt_sprite = sprKagerouSkirtTearing
		leg_height = 44-transform_index*3
	}else skirt_sprite = sprKagerouSkirt
	

actiontimer = alarm_go(actiontimer)
if action!=0 or dead or charging actiontimer=90
if alarm_triggered(actiontimer){
	kagerou_action_play(2)
}

height = max(0,height)



mode=1
if action=1 or action=2 or charging mode=2

shadow_x = x+lengthdir_x(sprite_height/2,image_angle+90)
shadow_y=ground

shadow_xscale = abs(lengthdir_x(sprite_height,image_angle+90))/sprite_height+1
shadow_xscale *= max((400-height)/400,0)
shadow_yscale=max((400-height)/400,0)


