event_inherited();
if pausing exit;

disappear_timer = timer_go(disappear_timer);
if (alarm_triggered(disappear_timer))
{
	disappear = true;
}

if image_alpha<1 and disappear=0{
    image_alpha+=1/7.5
    image_xscale-=1/15
    image_yscale-=1/15
}else {
    if sound_played == 0 audio_play_sound(sndHugeWave,10,0)
    sound_played = 1
}

if disappear == 1{
    image_alpha-=1/7.5
    if image_alpha<=0{
        audio_play_sound(sndSiren,10,0)
        instance_destroy()
    }
}

