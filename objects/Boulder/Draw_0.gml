event_inherited()
if (surface_exists(PartSurface))
{
draw_surface_part_ext(PartSurface,0,0,48,48+max(-48,min(0,height/image_yscale)),x-sprite_width/2,y-sprite_height/2,image_xscale,image_yscale,image_blend,image_alpha)
}