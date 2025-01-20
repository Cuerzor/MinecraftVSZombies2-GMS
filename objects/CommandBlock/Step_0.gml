event_inherited()
depth = -z- 3

if stopped exit;

nobean = 1;
change_timer = timer_go(change_timer);
image_speed = (change_timer <= 27 and !stopped);
if (change_timer == 27)
{
	audio_play_sound(sndDataStream,10,0)
}
if (alarm_triggered(change_timer))
{
	with (weapon_create(x,z,card_get_weapon(change_into)))
	{
		command = true;
	}
	part_type_color_rgb(global.partBinary,0,255,0,255,0,255);
	part_particles_create(partSystem,x,y,global.partBinary,30*global.ParticleModifier);
	part_type_color1(global.partBinary,c_white);
	dead = 1
	deathReason = 2;
	instance_destroy()
	
}