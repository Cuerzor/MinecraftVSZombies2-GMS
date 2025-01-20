if (surface_exists(part_surface))
{
	
	if (height < 0)
	{
		draw_surface_part_ext(part_surface, 0, 0, 256, 128 + height, x-128, y-128,1,1,c_white,1 )	
	}
	else
	{
		draw_surface_ext(part_surface, x-128, y-128, 1,1,0,c_white,1)
	}
	
}
event_inherited()