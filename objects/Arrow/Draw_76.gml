/// @description

// Inherit the parent event
event_inherited();

if (shining)
{
	if (fire_type == 1)
	{
		draw_light(x,y,40 * image_xscale,40 * image_yscale,c_yellow,1);
	}
	else if (fire_type == 2)
	{
		draw_light(x,y,40 * image_xscale,40 * image_yscale,c_lime,1);
	}
}