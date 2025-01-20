event_inherited()

if pausing exit;

image_index = speed_get_angle(xspeed, zspeed, yspeed);

if (fire_type > 0)
{
	fire_image_index ++;
	fire_image_index = fire_image_index mod 32;
	shining = true;
}
else
{
	shining = false;
}

xspeed+=xspeed/20
var pe,pe2;
pe=part_emitter_create(partSystem)
part_emitter_region(partSystem,pe,x-32,x-32,y+sin((x-ox)/10*pi)*32,y+sin((x-ox)/10*pi)*32,ps_shape_ellipse,ps_distr_linear)
part_emitter_burst(partSystem,pe,global.partSmoke,1)
pe2=part_emitter_create(partSystem)
part_emitter_region(partSystem,pe2,x-32,x-32,y-sin((x-ox)/10*pi)*32,y-sin((x-ox)/10*pi)*32,ps_shape_ellipse,ps_distr_linear)
part_emitter_burst(partSystem,pe2,global.partSmoke,1)

