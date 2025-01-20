/// @description

event_inherited();

if audio_exists(falling_audio){
	if (pausing) 
		audio_pause_sound(falling_audio);
	else 
		audio_resume_sound(falling_audio);
}


if (pausing) exit;

position_set(0,-32*image_yscale)

row=get_row(z-32)

partSystem = ps_create(partSystem, depth - 1);

if(height <= 0)
{
	height = 0;
	position_update(-32);
	
	with (HellFire)
	{
		if (x > other.x - 40 and x < other.x + 40 and row == other.row)
		{
			cursed_fire = true;
		}
	}
	
	audio_play_sound(sndMeteorLand, 10, 0)
	Camera.shake = 15;
	
	var pe = part_emitter_create(partSystem);
	part_emitter_region(partSystem, pe, x - 64, x + 64, y - 64, y + 64, ps_shape_ellipse, ps_distr_gaussian);
	part_emitter_burst(partSystem, pe, global.partCursedFire, 32 * global.ParticleModifier)
	
	part_type_color1(global.partDot,c_lime)
	part_type_direction(global.partDot,90,90,0,0)
	part_type_speed(global.partDot,1,3,0,0)
	part_type_life(global.partDot,5,15)
		
	part_emitter_burst(partSystem, pe, global.partDot, 32 * global.ParticleModifier)
		
	part_type_life(global.partDot,30,30)
	part_type_speed(global.partDot,0,0,0,0)
	part_type_direction(global.partDot,0,0,0,0)
	part_type_color1(global.partDot,c_white)
		
	part_emitter_burst(partSystem, pe, global.partExplosion, 32 * global.ParticleModifier)
	
	part_emitter_burst(partSystem, pe, global.partSmoke, 32 * global.ParticleModifier)
	instance_destroy()
}
else
{
	
	var pe = part_emitter_create(partSystem);
	part_emitter_region(partSystem, pe, x - 32, x + 32, y - 32, y + 32, ps_shape_ellipse, ps_distr_gaussian);
	part_emitter_burst(partSystem, pe, global.partCursedFire, 4 * global.ParticleModifier)
	
	part_type_color1(global.partDot,c_lime)
	part_type_direction(global.partDot,90,90,0,0)
	part_type_speed(global.partDot,1,3,0,0)
	part_type_life(global.partDot,5,15)
		
	part_emitter_burst(partSystem, pe, global.partDot, 4 * global.ParticleModifier)
		
	part_type_life(global.partDot,30,30)
	part_type_speed(global.partDot,0,0,0,0)
	part_type_direction(global.partDot,0,0,0,0)
	part_type_color1(global.partDot,c_white)
	
	
}

