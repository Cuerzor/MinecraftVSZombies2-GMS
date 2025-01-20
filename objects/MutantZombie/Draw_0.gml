
var h;
if height>= 0 h = 300
else h =256+height
if (surface_exists(part_surface))
{
	draw_surface_part_ext(part_surface,0,0,400,h,x-210*image_xscale,y-256,image_xscale,image_yscale,image_blend,image_alpha)
}
event_inherited()

