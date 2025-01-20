event_inherited();
if pausing exit;

destroy_timer = timer_go(destroy_timer);
if (alarm_triggered(destroy_timer))
{
	instance_destroy();
}

if image_alpha<1{
    image_alpha+=1/21
    image_xscale-=4/21
    image_yscale-=4/21
    destroy_timer = 45;
    
    if image_alpha >= 1{
        audio_play_sound(sndFinalWave,10,0)
		with CoffinLid 
			out_timer = 30;
    }
}

