/// @param type
/// @param left_x
/// @param top_y
/// @param scale
/// @param price
var type = argument0,
	left_x = argument1,
	top_y = argument2,
	scale = argument3,
	showing_price = argument4;
	
var origin_price = chess_get_power_cost(type),
	price_text = string(showing_price),
	name_text = ds_list_find_value(ChessHeroPowerNames, type);
	
if (!is_string(name_text))
{
	name_text = "错误：名称不存在";
}
gpu_set_tex_filter(0);
//工具提示
		
draw_sprite_ext(sprChessHeroPowerTooltip,0,left_x, top_y,scale,scale,image_angle,image_blend,image_alpha);
		
//框
draw_sprite_ext(sprChessHeroPowerPictures,type,left_x + 72 * scale,top_y + 48 * scale,scale,scale,0,c_white,1)
draw_sprite_ext(sprChessHeroPowerFrame,0,left_x + 72 * scale,top_y + 48 * scale,scale,scale,0,c_white,1)

//价格
draw_set_halign(fa_center)
draw_set_valign(fa_middle)
draw_set_font(fntYahei12)

var ax = left_x + 72 * scale + 0,
	ay = top_y + 48 * scale + 28 * scale,
	text_col = c_white;

draw_sprite_ext(sprChessPrice,0,ax,ay,scale,scale,0,c_white,1)
if (showing_price > origin_price)
{
	text_col = c_red
}
else if (showing_price < origin_price)
{
	text_col = c_lime
}
draw_text_transformed_outline(ax,ay,showing_price,text_col, 1, c_black, scale, scale, 0)


//名称和材质
draw_set_valign(fa_top)
draw_set_halign(fa_center)
draw_set_font(fntYahei18)
var wid = string_width(name_text);
draw_text_transformed_outline(left_x +72 * scale, top_y+96 * scale, name_text,c_white, 1, c_black,scale / max(1,wid / 100),scale / max(1,wid / 100),0)
		
		
draw_set_valign(fa_top)
draw_set_halign(fa_center)
draw_set_font(fntArial9)
draw_set_color(c_black)
		
		
var text = ds_list_find_value(ChessHeroPowerTooltips, type),
	separated_text = chess_tooltip_separate(text),
	tip = separated_text[0],
	keywords = separated_text[1];
		
draw_text_transformed(left_x + 200 * scale, top_y + 18 * scale, tip, scale,scale,image_angle);
draw_text_transformed(left_x + 200 * scale, top_y + 18 * scale, keywords, scale,scale,image_angle);
draw_text_transformed(left_x + 201 * scale, top_y + 18 * scale, keywords, scale,scale,image_angle);
		
draw_set_color(c_white)
draw_set_font(fntArial12);
gpu_set_tex_filter(global.Texfilter);