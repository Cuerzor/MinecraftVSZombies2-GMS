/// @description

// Inherit the parent event

if (cell_form)
{
	position_update(-32 * image_yscale);
	row = -1;
}
else
{
	position_update(-118 * image_yscale);
	row = -4;
}


image_xscale = xscale_sign * xscale_value;
shadow_x = x;
shadow_y = ground;
if (cell_form)
{
	shadow_xscale=1 * image_xscale
	shadow_yscale=1 * image_yscale
}
else
{
	shadow_xscale=6 * image_xscale;
	shadow_yscale=4 * image_yscale;
}

event_inherited();

