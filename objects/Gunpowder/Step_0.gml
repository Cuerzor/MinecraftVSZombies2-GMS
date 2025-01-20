event_inherited()

if (LevelMain.difficulty == game_difficulty.Easy)
{
	if (danger)
	{
		energy = 100;
	}
	else
	{
		energy = 75;
	}
}
else
{
	if (danger)
	{
		energy = 75;
	}
	else
	{
		energy = 50;
	}
}
	

if (danger)
{
	image_index = 1;
	disappear_timer = min(150, disappear_timer);
}
else
{
	image_index = 0;
	disappear_timer = min(300, disappear_timer);
}

if pausing exit;

disappear_timer = alarm_go(disappear_timer);
if (alarm_triggered(disappear_timer))
{
	var explode_range = 40,
		explode_damage = 150;
	
	if (LevelMain.difficulty == game_difficulty.Easy)
	{
		explode_damage = 100;
	}
	else if (LevelMain.difficulty == game_difficulty.Hard)
	{
		explode_damage = 300;
	}
	
	instance_destroy();
	explode(x,y,z,2, explode_range, explode_damage, DamageType.Normal, 1);
	
    audio_play_sound(choose(sndExplosion1,sndExplosion2,sndExplosion3,sndExplosion4),10,0)
	
	var pe;
    pe=part_emitter_create(global.ps_above)
    part_emitter_region(global.ps_above,pe,x-explode_range,x+explode_range,y-explode_range,y+explode_range,ps_shape_ellipse,ps_distr_gaussian)
    part_emitter_burst(global.ps_above,pe,global.partExplosion,explode_range / 2 * global.ParticleModifier)
    part_emitter_region(global.ps_above,pe,x-explode_range,x+explode_range,y-explode_range,y+explode_range,ps_shape_ellipse,ps_distr_invgaussian)
    part_emitter_burst(global.ps_above,pe,global.partSmoke,explode_range / 2 * global.ParticleModifier)
}

if (moving=1)
{
	x += (Energy.x+23-x)/5
	y += (Energy.y+23-y)/5
	if (point_distance(x,y,Energy.x+23,Energy.y+23) < 4)
	{

		image_xscale+=0.1
		image_yscale+=0.1
		image_alpha-=0.1
		if image_alpha <= 0 instance_destroy()
	}

    NoShadow=1
}
if LevelMain.minigame=2 and yspeed=0 
    event_perform(ev_mouse,ev_left_press)