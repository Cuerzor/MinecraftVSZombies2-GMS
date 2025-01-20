if collision_point(mouse_x,mouse_y,Adventure,1,0)=id and clickable{
    MainMenu.dark=1
    MainMenu.NoPlaying=1
    audio_play_sound(sndLoseMusic,10,0)
    music_stop(music)
    MainMenu.alarm[0]=150
}

