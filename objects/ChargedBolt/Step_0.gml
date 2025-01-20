event_inherited()



if pausing exit;



turning_timer ++;
if (turning_timer >= 10)
{
	zspeed = choose(-3,0,3);
	turning_timer = 0;
}

if (!audio_is_playing(sndChargedBolt1) and !audio_is_playing(sndChargedBolt2) and !audio_is_playing(sndChargedBolt3))
{
	audio_play_sound(choose(sndChargedBolt1, sndChargedBolt2, sndChargedBolt3),10,0);
}