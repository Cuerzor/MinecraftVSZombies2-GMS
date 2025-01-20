event_inherited()

if stopped exit;

if charmed == 1 {
    if !ready event_user(0)
}


if ready{
    shinning_timer +=1
	shinning_timer = shinning_timer mod 20
	CountDown= alarm_go(CountDown)
	private_white_alpha = (sin(degtorad(shinning_timer*18-90)))/2+0.5;
}

if CountDown<=5
{
	basic_xscale+=0.1
	basic_yscale+=0.1
}


if CountDown<=0{
	audio_play_sound(choose(sndExplosion1,sndExplosion2,sndExplosion3,sndExplosion4),10,0)
	var sphere;
    sphere = bullet_create(x,z,32+height,GravitationSphere,0,0,0,0,party)
	if (bean == 0){
		audio_play_sound(sndGravitation,10,0)
		sphere.type = 0;
		sphere.live_timer = 5;
		if (global.OverwatchSoundOpen)
		{
			audio_play_sound(sndHalt,1000,0)
		}
	}else {
		audio_play_sound(sndGravitonSurge,10,0)
		sphere.type = 1;
		sphere.live_timer = 300;
		if (global.OverwatchSoundOpen)
		{
			audio_play_sound(sndOgonPogotovnosti,1000,0)
		}
	}
	dead = 1;
    deathReason = 2;
	instance_destroy()
}
if bean=1 {
    CountDown= min(30,CountDown)
    if ready=0 event_user(0)
}