/// @description
event_inherited();
depth = -z;

if (pausing) exit;

	
image_xscale += 0.1;
image_yscale = image_xscale;

image_alpha = 1 - image_xscale;
if (image_alpha <= 0)
{
	instance_destroy();
}


partSystem = ps_create(partSystem, depth);
part_type_color1(global.partCrack,c_dkgray);
part_particles_create(partSystem, x + lengthdir_x(random(16),random(360)), y + lengthdir_y(random(16),random(360)), global.partCrack, 4 * global.ParticleModifier);
part_type_color1(global.partCrack,c_white);

position_set(0, -sprite_width / 2);