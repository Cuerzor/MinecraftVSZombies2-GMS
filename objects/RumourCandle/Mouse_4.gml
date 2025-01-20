if !stop and open{
	if (room == roomMainMap){
	    audio_play_sound(sndBuzzer,10,0)
	    show_message("目前关卡正在开发中！")
	}else {
		music_set_volume(-1, -1/30)
		Map.entering_crusher = 1
		switch room{
			case roomTeruharijouMap:
	            global.CrusherLevel = 1
				break;
			case roomMausoleumMap:
	            global.CrusherLevel = 2
				break;
	    }
	}
}
