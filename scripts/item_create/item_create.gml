/// @param x
/// @param z
/// @param height
/// @param type
var h,item;
h=max(argument2,0)
item = instance_create_depth(argument0,argument1-h-1,-720,argument3)
with(item){
	position_init(argument1,h)
	xspeed=random_range(-5/sqrt(2),5/sqrt(2))
	if x>=camera_get_view_x(view_camera[0])+700 xspeed=-5/sqrt(2)
	if x<=camera_get_view_x(view_camera[0])+100 xspeed=5/sqrt(2)
	yspeed = sqrt(25-sqr(xspeed))
	
	position_update(-32)
}
return item;