if argument0>0{
    if argument0>100000{
        if mm_get_active(argument0)==0{   
            music_stop(music)
            mm_play(argument0)
        }
    }else {
        if !audio_is_playing(argument0){   
            music_stop(music)
            audio_play_sound(argument0,10,1)
        }
    }
    music=argument0
}
