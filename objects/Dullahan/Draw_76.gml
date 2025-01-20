/// @description Insert description here
// You can write your code in this editor
event_inherited()
if riding{
	if (instance_exists(horse))
	{
		var f;
		f= (2*(sign(horse.image_xscale)==sign(horse.image_yscale))-1)
		x=horse.x+rotary_x(0,-18,horse.image_angle*f,horse.image_xscale,horse.image_yscale)
		height=horse.height+rotary_y(0,18,horse.image_angle*f,horse.image_xscale,horse.image_yscale)
		z=horse.z
	}
}