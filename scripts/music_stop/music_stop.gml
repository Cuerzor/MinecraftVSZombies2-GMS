/// @param music

if argument0>0{
    if argument0>100000{
        mm_stop(argument0)
        music = -4
    }else {
        audio_stop_sound(argument0)
        music = -4
    }
}
