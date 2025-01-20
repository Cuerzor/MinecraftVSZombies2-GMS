event_inherited();
if (pausing) exit;
image_angle-=3 * sign(image_xscale)
image_alpha-=1/15

if image_alpha<=0 instance_destroy()

