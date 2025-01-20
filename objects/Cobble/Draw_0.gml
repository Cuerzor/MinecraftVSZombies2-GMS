event_inherited()
//draw_surface_part(PartSurface,0,0,x+sprite_width/2,ground+zspeed,0,0)
if (surface_exists(PartSurface))
{
	draw_surface_part_ext(PartSurface,0,0,16,16+max(-16,min(0,height/image_yscale)),x-sprite_width/2-2*image_xscale,y-sprite_height/2-2*image_yscale,image_xscale,image_yscale,image_blend,image_alpha)
}