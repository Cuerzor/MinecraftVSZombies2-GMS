event_inherited()
if pausing exit;

destroy_timer = timer_go(destroy_timer);
if (alarm_triggered(destroy_timer))
{
	instance_destroy()
}

depth = -z-3
if rebounded=1{
    NoShadow=1
    if able=1 {
        xspeed=-xspeed/5*2
        zspeed=-zspeed/5*2
    }
    able=0
    yspeed-=0.25
    image_angle+=-lengthdir_x(position_get_speed(),point_direction(0,0,xspeed,zspeed))
    image_alpha-=0.05
    if image_alpha<=0 instance_destroy()
}

if energized {
	var emitter=part_emitter_create(partSystem);
	part_emitter_region(partSystem,emitter,x-10,x+10,y-10,y+10,ps_shape_ellipse,ps_distr_gaussian)
	part_emitter_burst(partSystem,emitter,global.partStatic,3)
	part_emitter_destroy(partSystem,emitter)
}