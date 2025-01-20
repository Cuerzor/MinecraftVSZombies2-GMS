/// @param type
/// @param left_x
/// @param top_y
/// @param scale
var type = argument0,
	left_x = argument1,
	top_y = argument2,
	scale = argument3;

gpu_set_tex_filter(0);
//工具提示
		
draw_sprite_ext(sprChessTooltip,image_index,left_x, top_y,scale,scale,image_angle,image_blend,image_alpha);
		
draw_set_valign(fa_top)
draw_set_halign(fa_center)
draw_set_font(fntArial9)
draw_set_color(c_black)
		
var text = ds_list_find_value(ChessTooltips, type),
	separated_text = chess_tooltip_separate(text),
	tip = separated_text[0],
	keywords = separated_text[1];
		
draw_text_transformed(left_x + 75 * scale, top_y + 18 * scale, tip, scale,scale,image_angle);
draw_text_transformed(left_x + 75 * scale, top_y + 18 * scale, keywords, scale,scale,image_angle);
draw_text_transformed(left_x + 76 * scale, top_y + 18 * scale, keywords, scale,scale,image_angle);
		
draw_set_color(c_white)
draw_set_font(fntArial12);
gpu_set_tex_filter(global.Texfilter);