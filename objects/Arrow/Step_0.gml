event_inherited()
row=get_row(z+lengthdir_y(16,image_angle))

if (pausing) exit;
if (fire_type > 0)
{
	fire_image_index ++;
	fire_image_index = fire_image_index mod 32;
	shining = true;
}
else
{
	shining = false;
}