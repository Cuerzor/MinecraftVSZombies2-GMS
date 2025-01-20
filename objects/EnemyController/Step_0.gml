
pausing = (LevelMain.death or LevelMain.pausing or LevelMain.choosing)
timeline_running = 1
if mm_get_active(music)==1 and timeline_position < floor(mm_get_position(music)*30+217) 
	timeline_speed = floor(mm_get_position(music)*30+217)-timeline_position
else timeline_speed = 1
//if mm_get_position(music)> 0 and timeline_position > floor(mm_get_position(music)*30+217) timeline_position = floor(mm_get_position(music)*30+217)-timeline_position
if pausing{
    timeline_running = 0
    exit;
}

next_wave_timer = timer_go(next_wave_timer)
if (alarm_triggered(next_wave_timer))
{
	event_user(0)
}
///提前下一波
advance_wave_timer = timer_go(advance_wave_timer)
if (advance_wave_timer <= 0)
{
	if (start == 1 and remainLife <= maxHP*0.6)
	{
		event_user(0)
	}
}

//刷怪笼计时
spawner_release_timer = alarm_go(spawner_release_timer);
if (alarm_triggered(spawner_release_timer))
{
	with (Spawner)
	{
		event_user(0)
	}
}


if global.level == 2.11 and wave == 40 {
    if nightmare_timer = -4 nightmare_timer=330
    Nightmare.x= Camera.x
    Nightmare.z= Camera.y
    Nightmare.move_timer=150
}

if global.level == 3.03 or global.level=3.05 or global.level=3.07 or global.level=3.09  { 
	if get_next_level(3) <=code_to_level(global.level){
		
		if wave ==40 and character_start_timer < 0 and !Character.talking {
			if global.level == 3.03 {
				character_init()
				character_start_timer = 30;
				Character.wakasagihime = 1
			}
			if global.level == 3.05 {
				character_init()
				character_start_timer = 30;
				Character.sekibanki = 1
			}
			if global.level == 3.07 {
				character_init()
				character_start_timer = 30;
				Character.kagerou = 1
			}
			if global.level == 3.09 {
				character_init()
				character_start_timer = 30;
				Character.seija = 2
			}
	
		}if Character.talking {
			global.TimeStopping = 1
		}
	}
	else if  get_next_level(3) > code_to_level(global.level){
		if wave == 40{
            wave = 41;
            next_wave_timer = 1;
            if global.level != 3.09 with summon_zombie(15,3,1) summoner=1
            if global.level == 3.03 {
                music_play(mscWakasagihime);
                instance_create_depth(900,392,0,Wakasagihime)
            }
            if global.level == 3.05 {
                music_play(mscSekibanki);
                instance_create_depth(1000,392,0,Sekibanki)
            }
            if global.level == 3.07 {
                music_play(mscKagerou);
                instance_create_depth(1000,392,0,Kagerou)
            }
			if global.level == 3.09 {
                music_play(mscSeija);
                instance_create_depth(800,-100,0,Seija)
            }
        }
        
    }
    
    if wave != 40 is_time_stopping()
}

#region 开始对话
character_start_timer = timer_go(character_start_timer)
if (alarm_triggered(character_start_timer))
{
	var order;
	order = 11
	if global.level == 3.07 
	{
		order = 21
	}
	character_start(code_to_chapter(global.level), code_to_level(global.level),order)
}
#endregion

if open=1 and opened=0{
	wave = 1
    next_wave_timer = 540;
	
    if global.level=1.01 
		next_wave_timer = 1800;
    if LevelMain.minigame=4 or code_to_level(global.level) == 11 or LevelMain.minigame=2 
		next_wave_timer = 60;
    if total_rounds>0 
		next_wave_timer = 150;
	opened=1
}


if nightmare_timer > -4 nightmare_timer -= 1
if nightmare_timer = 0{
    audio_play_sound(sndGlassBreakBig,10,0)
    Camera.shake= 15
    var a,i,shard_x,shard_y;
    for(i = 0;i<180;i+=1){
        a=instance_create_depth(Nightmare.x+lengthdir_x(15,i*2),Nightmare.y+lengthdir_y(15,i*2),-820,DarkParticle);
        a.direction=i*2;
        a.speed =30;
    }for(i = 0;i<=21;i+=1){
        switch (i){
            case 0:shard_x = 205;shard_y = 0;break;
            case 1:shard_x = 421;shard_y = 0;break;
            case 2:shard_x = 460;shard_y = 0;break;
            case 3:shard_x = 423;shard_y = 22;break;
            case 4:shard_x = 411;shard_y = 13;break;
            case 5:shard_x = 429;shard_y = 11;break;
            case 6:shard_x = 440;shard_y = 244;break;
            case 7:shard_x = 420;shard_y = 307;break;
            case 8:shard_x = 30;shard_y = 327;break;
            case 9:shard_x = 0;shard_y = 315;break;
            case 10:shard_x = 0;shard_y = 272;break;
            case 11:shard_x = 0;shard_y = 132;break;
            case 12:shard_x = 0;shard_y = 171;break;
            case 13:shard_x = 77;shard_y = 220;break;
            case 14:shard_x = 110;shard_y = 201;break;
            case 15:shard_x = 114;shard_y = 190;break;
            case 16:shard_x = 76;shard_y = 51;break;
            case 17:shard_x = 0;shard_y = 5;break;
            case 18:shard_x = 69;shard_y = 10;break;
            case 19:shard_x = 95;shard_y = 36;break;
            case 20:shard_x = 175;shard_y = 0;break;
            case 21:shard_x = 65;shard_y = 0;break;
        }
        a=instance_create_depth(camera_get_view_x(view_camera[0])+shard_x,camera_get_view_y(view_camera[0])+shard_y,-840,SlenderShard);
        a.image_index = i
        a.direction=random(360);
        a.speed =random(15);
    }
    music_play(mscBeDone)
    LevelMain.snow_screen = 0
    wave = 41
}



if LevelMain.choosing=0 with Enemy if mode=0 instance_destroy()



//NoBean Level
if LevelMain.minigame=4{
    with Enemy BEAN=0
}


