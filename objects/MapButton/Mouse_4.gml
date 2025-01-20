if stop=0 {
	audio_play_sound(sndClick,10,0)
	if (room == roomTeruharijouMap and !global.TeruharijouLeft and get_next_level(3) >= 12)
	{
		character_init()
		with (Character)
		{
			raiko = 1;
			villager = 1;
			cuerzor = 1;
			sekibanki = 1;
			sekibanki_position = -1;
		}
		character_start(3,13,1)
	}
	else
	{
		global.Back=room
		room_goto(roomMainMap)
		music_stop(music)
	}
    
}

