event_inherited()
if bean{
	if audio_exists(quake_sound){
		if stopped audio_pause_sound(quake_sound)
		else audio_resume_sound(quake_sound)
	}else {
		if !stopped quake_sound = audio_play_sound(sndEarthquake,10,0)
	}
}else{
	audio_stop_sound(quake_sound)
}

if stopped exit;

restore_timer = alarm_go(restore_timer);
if (alarm_triggered(restore_timer))
{
	ready = true;
}

image_index = !ready

if drived = 1 {
    ready = 0
    drived = 0
    restore_timer = 600
    Camera.shake= 15
    audio_play_sound(sndLightningAttack,10,0)
    with Enemy {
        if height <= 0 and NoGravity = 0{
            fallSpeed = 20
            row_changing = 1
			knockback_speed += 4
            if row <= 1 row_changing_direction = 1
            else if row >= LevelMain.row_count row_changing_direction = -1
            else row_changing_direction = choose(1,-1)
            
            if row_changing_direction = -1 row_changing_z = z-80
            else row_changing_z = z+80
        }
    }
}

if bean == 1{
    ready = 1
    Camera.shake= 2
    Camera.shake_size= 10
    if quake_timer <= 0 {
        quake_timer = 120
    }
    with Object{
        if height <= 0 and NoGravity = 0 and party != other.party and !dead{
            behurt(maxHP/240,1,0,1)
        }
    }
}
quake_timer=timer_go(quake_timer)
if quake_timer=0{
    bean = 0
}

