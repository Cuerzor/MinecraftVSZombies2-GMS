if !stop and (image_index!=2 or (get_next_level(4) > 9 and level >= 10 and room == roomMausoleumMap))
{
	if (level == 12 and room == roomMausoleumMap)
	{
	    audio_play_sound(sndBuzzer,10,0)
	    show_message("目前关卡正在开发中！")
	}
	else 
	{
		var allow;
		allow = 1
		if (level == 12 and room == roomMausoleumMap)
		{
			allow = show_question("目前正在开发中，若继续进行游戏则不会记录当前游戏记录，且完成后也不会有任何奖励。是否继续？")
		}
		if allow {
			music_stop(music)
			global.portaling=1
			switch room{
				case roomHalloweenMap:
					level_goto(roomHalloween, 1+level/100)
					break;
				case roomDreamlandMap:
					level_goto(roomDreamland, 2+level/100)
					break;
				case roomTeruharijouMap:
					global.level=3+level/100
		            if level!=6 
						level_goto(roomTeruharijou, 3+level/100)
		            else 
						room_goto(roomDancingRoom)
					break;
				case roomMausoleumMap:
					global.level=4+level/100
					if level!=6 
						level_goto(roomMausoleum, 4+level/100)
		            else 
						room_goto(roomMausoleumChess)
				
					break;
			}
		}
	}
}

/* */
/*  */
