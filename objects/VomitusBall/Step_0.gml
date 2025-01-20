event_inherited()
hoffset = -sprite_height/2
if pausing exit;

yspeed -= 1;

var burst;
burst=part_emitter_create(global.ps_above)
part_emitter_region(global.ps_above,burst,x-40,x+40,y-40,y+40,ps_shape_ellipse,ps_distr_linear)

part_type_speed(global.partDotGravity, 0, 0, 0, 0);
part_type_direction(global.partDotGravity, 0, 0, 0, 0);
part_type_life(global.partDotGravity, 5, 15);
part_type_color_rgb(global.partDotGravity, 150, 150, 179, 179, 49, 49)
part_emitter_burst(global.ps_above,burst,global.partDotGravity,4 * global.ParticleModifier);
part_type_speed(global.partDotGravity, 0, 0, 0, 0);
part_type_direction(global.partDotGravity, 0, 0, 0, 0);
part_type_life(global.partDotGravity, 30, 30);
part_type_color_rgb(global.partDotGravity, 255, 255, 255, 255, 255, 255);
	
part_emitter_destroy(global.ps_above,burst)