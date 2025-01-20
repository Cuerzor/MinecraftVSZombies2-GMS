event_inherited()

if bean =1 {
    if !unable{
        shining = 1
    }else{
        shining = 0
    }
}

if shining == 1{
	draw_light(x,y,120+(LevelMain.difficulty == game_difficulty.Easy)*80,120+(LevelMain.difficulty == game_difficulty.Easy)*80,c_blue,1)
}


if stopped or is_time_stopping() exit;

	advance_timer  = alarm_go(advance_timer)
	if (alarm_triggered(advance_timer) and !advanced){
		advanced = 1
		audio_play_sound(sndScrew,10,0)
	}
	
	if advanced == 1 and round(image_index) <5 image_index += 1/3
	
    if LevelMain.clear=0 and LevelMain.choosing=0{
		if advanced == 0{
			if party==global.OwnParty {
				energy_add(3/144)
				if (LevelMain.difficulty == game_difficulty.Easy) 	energy_add(3/144)
			}
			else if global.GameMode == game_mode.PVE energy_add(-3/144)
		}else{
			if party==global.OwnParty {
				energy_add(5/144)
				if (LevelMain.difficulty == game_difficulty.Easy) 	energy_add(5/144)
			}
			else if global.GameMode == game_mode.PVE energy_add(-5/144)
		}
        
    }
    if bean=1{
		advance_timer = 1
		if party==global.OwnParty {
			energy_add(5/144)
			if (LevelMain.difficulty == game_difficulty.Easy) 	energy_add(5/144)
		}
		else if global.GameMode == game_mode.PVE energy_add(-5/144)
        
        if !lighted audio_play_sound(sndSparkle,10,0)
        lighted = 1
}

