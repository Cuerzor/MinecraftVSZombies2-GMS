/// @description 溅射

var burst;
burst=part_emitter_create(global.ps_above)
part_emitter_region(global.ps_above,burst,x-40,x+40,y-40,y+40,ps_shape_ellipse,ps_distr_linear)
	
part_type_speed(global.partDotGravity, 3, 5, 0, 0);
part_type_direction(global.partDotGravity, 45, 135, 0, 0);
part_type_life(global.partDotGravity, 5, 15);
part_type_color_rgb(global.partDotGravity, 150, 150, 179, 179, 49, 49)
part_emitter_burst(global.ps_above,burst,global.partDotGravity,30 * global.ParticleModifier);
part_type_speed(global.partDotGravity, 0, 0, 0, 0);
part_type_direction(global.partDotGravity, 0, 0, 0, 0);
part_type_life(global.partDotGravity, 30, 30);
part_type_color_rgb(global.partDotGravity, 255, 255, 255, 255, 255, 255);
	
part_emitter_destroy(global.ps_above,burst)

var vomitus = instance_create_depth(x, z, 11, Vomitus);
with (vomitus)
{
	position_init(other.z, 0);
	party = other.party;
}

instance_destroy()
