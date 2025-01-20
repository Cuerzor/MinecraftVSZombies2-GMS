/// @param x
/// @param y
/// @param text
/// @param text_color
/// @param outline_size
/// @param outline_color
/// @param xscale
/// @param yscale
/// @param angle

var using_color = draw_get_color(),
	tx = argument0,
	ty = argument1,
	text = argument2,
	text_color = argument3,
	outline_size = argument4,
	outline_color =argument5,
	xscale = argument6,
	yscale = argument7,
	angle = argument8;

//draw_set_color(outline_color)
//draw_text_transformed(tx+rotary_x(-outline_size, 0, angle, 1, 1),				ty+rotary_y(-outline_size, 0, angle, 1, 1),				text, xscale, yscale, angle)
//draw_text_transformed(tx+rotary_x(-outline_size, -outline_size, angle, 1, 1),	ty+rotary_y(-outline_size, -outline_size, angle, 1, 1),	text, xscale, yscale, angle)
//draw_text_transformed(tx+rotary_x(-outline_size, outline_size, angle, 1, 1),	ty+rotary_y(-outline_size, outline_size, angle, 1, 1),	text, xscale, yscale, angle)
//draw_text_transformed(tx+rotary_x(outline_size, 0, angle, 1, 1),				ty+rotary_y(outline_size, 0, angle, 1, 1),				text, xscale, yscale, angle)
//draw_text_transformed(tx+rotary_x(outline_size, -outline_size, angle, 1, 1),	ty+rotary_y(outline_size, -outline_size, angle, 1, 1),	text, xscale, yscale, angle)
//draw_text_transformed(tx+rotary_x(outline_size, outline_size, angle, 1, 1),		ty+rotary_y(outline_size, outline_size, angle, 1, 1),	text, xscale, yscale, angle)
//draw_text_transformed(tx+rotary_x(0, -outline_size, angle, 1, 1),				ty+rotary_y(0, -outline_size, angle, 1, 1),				text, xscale, yscale, angle)
//draw_text_transformed(tx+rotary_x(0, outline_size, angle, 1, 1),				ty+rotary_y(0, outline_size, angle, 1, 1),				text, xscale, yscale, angle)		

shader_set_outline(outline_color, outline_size, 4096 * xscale, 4096 * yscale);
draw_set_color(text_color)
draw_text_transformed(tx,ty,text, xscale, yscale, angle)
draw_set_color(using_color)
shader_reset();