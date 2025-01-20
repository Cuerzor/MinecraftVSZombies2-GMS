/// @description
event_inherited();
if (pausing) exit;

scale_a ++;
image_xscale = lerp(0, 1, ease_out(scale_a / 30));
image_yscale = image_xscale;
image_alpha = lerp(1, 0, ease_out(scale_a / 45));

if (image_alpha <= 0)
{
	instance_destroy();
}