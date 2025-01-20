if clickable{
	if (false)
	{
	room_goto(roomStore)
	music_stop(music)
	global.Back=roomMainMenu
	global.PaperType=0
	}
	else
	{
		audio_play_sound(sndBuzzer,10,0)
		show_message("小游戏目前还没有制作！")
	}
}

