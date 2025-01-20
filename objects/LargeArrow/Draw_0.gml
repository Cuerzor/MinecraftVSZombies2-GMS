/// @description
draw_self();
if (fire_type == 1)
{
	draw_sprite_ext(sprFire, fire_image_index, x, y, image_xscale, image_yscale, image_angle,image_blend,image_alpha)
}
else if (fire_type == 2)
{
	draw_sprite_ext(sprCursedFire, fire_image_index, x, y, image_xscale, image_yscale, image_angle,image_blend,image_alpha)
}
