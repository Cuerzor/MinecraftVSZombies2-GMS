/// @description Insert description here
// You can write your code in this editor

position_set(0,-32)

if (type == 4)
{
	var reel_x, reel_y, reel_angle, line_x, line_y;
	reel_x = x + rotary_x(-10, -4, image_angle, image_xscale, image_yscale);
	reel_y = y + rotary_y(-10, -4, image_angle, image_xscale, image_yscale);
	reel_angle = image_angle + ballista_line_length / 24 * 360;
	line_x = x + rotary_x(-11, -5, image_angle, image_xscale, image_yscale);
	line_y = y + rotary_y(-11, -5, image_angle, image_xscale, image_yscale);
	
	draw_sprite_ext(sprBallistaReel, 0, reel_x, reel_y, image_xscale , image_yscale, reel_angle,image_blend, image_alpha)
	draw_sprite_ext(sprBallistaBody, 0, x, y, image_xscale , image_yscale, image_angle,image_blend, image_alpha)
	
	draw_set_color(c_white)
	draw_line(line_x,line_y,line_x + ballista_line_length,line_y)
	
	reel_x = x + rotary_x(-13, -1, image_angle, image_xscale, image_yscale);
	reel_y = y + rotary_y(-13, -1, image_angle, image_xscale, image_yscale);
	draw_sprite_ext(sprBallistaReel, 0, reel_x, reel_y, image_xscale , image_yscale, reel_angle,image_blend, image_alpha)
	
	draw_set_color(c_black)
	var string_x,string_y;
	string_x = x + rotary_x(21, -13, image_angle, image_xscale, image_yscale);
	string_y = y + rotary_y(21, -13, image_angle, image_xscale, image_yscale);
	draw_line(string_x,string_y,line_x + ballista_line_length,line_y)
	string_x = x + rotary_x(5, 3, image_angle, image_xscale, image_yscale);
	string_y = y + rotary_y(5, 3, image_angle, image_xscale, image_yscale);
	draw_line(string_x,string_y,line_x + ballista_line_length,line_y)
	
	draw_set_color(c_white)
	
	if (have_bolt == 1)
		draw_sprite_ext(sprCrossbowBolt, 0, x + rotary_x(6 + ballista_line_length, -4, image_angle, image_xscale, image_yscale), y + rotary_y(6 + ballista_line_length, -4, image_angle, image_xscale, image_yscale), image_xscale , image_yscale, image_angle,image_blend, image_alpha)
	
}
else
{
	draw_self()
}