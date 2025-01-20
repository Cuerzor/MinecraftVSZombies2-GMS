event_inherited()

whistled=0

if instance_exists(HellChariot){
	var paused;
	paused = 1;
	with HellChariot{
		if mode == 1 and pausing == false {
			paused = 0
		}
		
	}
	
	if audio_exists(train_sound){
		if paused audio_pause_sound(train_sound)
		else audio_resume_sound(train_sound)
	}else {
		if !paused train_sound = audio_play_sound(sndTrain,10,1)
	}
}else {
	audio_stop_sound(train_sound)
}
pausing = (LevelMain.death or LevelMain.pausing)
if pausing exit;

if drop=1{
	item_create(dropx,dropz,1,ClearItem)
    drop=0
}

if wave< totalWave {
	dropped =0
	if LevelMain.endless next_round_timer = 1800
}


if (instance_exists(Zombie) 
or instance_exists(SpellZombie) 
or instance_exists(WickedHermitZombie) 
or instance_exists(EmperorZombie))
and LevelMain.choosing=0 and LevelMain.stage != 13 {
	zombie_cry_timer = alarm_go(zombie_cry_timer)
	if alarm_triggered(zombie_cry_timer){
		zombie_cry_timer=150
		audio_play_sound(choose(sndZombie1,sndZombie2,sndZombie3),10,0)
	}
}else zombie_cry_timer = 1

remainLife=0
EnemyNumber=0

with (Enemy)
{
	if (party!=global.OwnParty and (harmless = 0 or object_index == Pot) and !dead)
	{
	    other.remainLife+=max(0,HP)
	    other.EnemyNumber+=1
	}
}

if remainLife =0 with ReverseSatellite 
{
	leaving =1
}

if global.level=3.11{
	//辉针城辉光照耀
    if wave=16 {
        if (!title_created)
		{
			next_wave_timer = 2;
		}
		if (remainLife <= 0)
		{
			if (Shader.dispersing == 0)
			{
				Shader.dispersing = 1;
			}
			if (Shader.cloud_x<= 300 and !title_created)
			{
				instance_create_depth(level_center_x,300,-810,LevelTitle)
				title_created = true;
			}
		}
    }
}

//无尽

if LevelMain.endless{
	if wave==totalWave+1 {
		next_round_timer = alarm_go(next_round_timer)
		if (remainLife<=0 or alarm_triggered(next_round_timer)) and dropped=0{
			show_text_box(100,1,150)
			audio_play_sound(sndHugeWave,10,0)
			dropped=1
			rounds+=1
			next_wave_timer = -1
			advance_wave_timer = -1;
			EnemyController_enemy_endless_set()
		}
	}
}


if wave=totalWave+1 and remainLife<=0 and dropped=0{
    if global.level=1.11 or global.level=2.11 or global.level=3.03 or global.level=3.05 
	or global.level=3.07 or global.level=3.09 or global.level=3.11{
        wave=40
    }else{
		if !LevelMain.endless{
			drop = 1
			dropped=1
		}
    }
}



if (global.level=1.11 or global.level=2.11 or global.level=3.03 or global.level=3.05 
or global.level=3.07 or global.level=3.09) and wave=41 
    dropped = 0

if (global.level=1.11 or global.level=3.03 or global.level=3.05 
or global.level=3.07 or global.level=3.09) and wave=42 and remainLife<=0 and dropped=0{
    drop = 1
    dropped = 1
}


//不存在怪物时加速计时
if EnemyNumber=0 and wave!=1 {
    //并不是一大波
    if start=1 and next_wave_timer > 30{
        next_wave_timer = 30
        if LevelMain.minigame=4 
			next_wave_timer = 15
    }
    //一大波来临时
    if start=2 and next_wave_timer > 60{
        next_wave_timer = 60;
    }
}

if wave>totalWave and EnemyNumber=0 and !LevelMain.endless
{
    with Mine 
		open=0
    with Furnace 
		produce_timer=150
}

