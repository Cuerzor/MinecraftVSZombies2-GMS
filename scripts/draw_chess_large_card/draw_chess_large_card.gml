/// @param type
/// @param left_x
/// @param top_y
/// @param scale
/// @param price
/// @param loadtime
/// @param loadtime_have_color
/// @param attack
/// @param attack_mode
/// @param health
var type = argument0,
	left_x = argument1,
	top_y = argument2,
	scale = argument3,
	showing_price = argument4,
	showing_loadtime = argument5,
	loadtime_have_color = argument6,
	showing_attack = argument7,
	attack_mode = argument8,
	showing_health = argument9;
	
var origin_price = chess_get_price(type),
	origin_loadtime = chess_get_loadtime(type),
	origin_attack = chess_get_attack(type),
	origin_health = chess_get_health(type),
	price_text = string(showing_price),
	loadtime_text = string(showing_loadtime),
	attack_text = string(showing_attack),
	health_text = string(showing_health),
	name_text = chess_get_name(type),
	type_text = "";
if (chess_get_card_type(type) == ChessCardType.Spell)
{
	type_text = strSpell;
}
else
{
	switch (familiar_get_race(type))
	{
		case ChessRace.Mech:
			type_text = strMech;
			break;
		case ChessRace.Beast:
			type_text = strBeast;
			break;
		case ChessRace.Insect:
			type_text = strInsect;
			break;
		case ChessRace.Undead:
			type_text = strUndead;
			break;
	}
			
}
	
gpu_set_tex_filter(0);
var card_index = chess_get_card_index(type);
draw_sprite_ext(sprChessCardLarge,card_index,left_x,top_y,scale,scale,0,c_white,1);

var sur = WeaponChess.familiar_surface_list[| type]
if (surface_exists(sur))
{
	draw_surface_ext(sur,left_x,top_y+12*3*scale,1.8*scale * (5/9),1.8*scale * (5/9),0,c_white,1)
	shader_reset();
}
if (chess_get_card_type(type)==ChessCardType.Familiar) 
	draw_sprite_ext(sprChessFrameLarge,image_index,left_x + 72 * scale, top_y+3*36* scale,scale,scale,image_angle,image_blend,image_alpha);
		
//名称和材质
draw_set_valign(fa_middle)
draw_set_halign(fa_center)
draw_set_font(fntYahei18)
var wid = string_width(name_text);
draw_text_transformed_outline(left_x +72 * scale, top_y+16 * scale, name_text,c_white, 1, c_black,scale / max(1,wid / 100),scale / max(1,wid / 100),0)
wid = string_width(type_text);
draw_text_transformed_outline(left_x +72 * scale, top_y+196 * scale, type_text,c_white, 1, c_black,scale / max(1,wid / 100),scale / max(1,wid / 100),0)
		
//图标
draw_set_valign(fa_middle)
draw_set_halign(fa_center)
draw_set_font(fntYahei28)
var icon_x,icon_y,text_col = c_white;
#region 价格
icon_x = left_x + (-10)  * scale;
icon_y = top_y + 10* scale;
draw_sprite_ext(sprChessPriceLarge,0, icon_x, icon_y, scale, scale, 0, c_white, 1)
text_col = c_white;
if (showing_price > origin_price)
{
	text_col = c_red;
}
else if (showing_price < origin_price)
{
	text_col = c_lime;
}
draw_text_transformed_outline(icon_x, icon_y, price_text,text_col, 1, c_black,scale,scale,0)
#endregion
		
#region 冷却
icon_x = left_x + 143 * scale;
icon_y = top_y + 10* scale;
draw_sprite_ext(sprChessLoadtimeLarge,0, icon_x, icon_y, scale,scale,0,-1,1)
text_col = c_white;
if (loadtime_have_color == true)
{
	if (showing_loadtime > 0)
	{
		text_col = c_red;
	}
	else
	{
		text_col = c_lime;
	}
}
draw_text_transformed_outline(icon_x, icon_y, loadtime_text,text_col, 1, c_black,scale,scale,0)
#endregion
		
if (chess_get_card_type(type) != ChessCardType.Spell)
{
	#region 攻击力
	icon_x = left_x + 2 * scale;
	icon_y = top_y + 201* scale;
	draw_sprite_ext(sprChessAttackLarge,attack_mode, icon_x, icon_y, scale,scale,0,-1,1)
	text_col = c_white;
	if (showing_attack < origin_attack)
	{
		text_col = c_red;
	}
	else if (showing_attack > origin_attack)
	{
		text_col = c_lime;
	}
	draw_text_transformed_outline(icon_x, icon_y, attack_text,text_col, 1, c_black,scale,scale,0)
	#endregion
	
	#region 生命值
	icon_x = left_x + 143 * scale;
	icon_y = top_y + 201* scale;
	draw_sprite_ext(sprChessHealthLarge,0, icon_x, icon_y, scale,scale,0,-1,1)
	text_col = c_white;
	if (showing_health < origin_health)
	{
		text_col = c_red;
	}
	else if (showing_health > origin_health)
	{
		text_col = c_lime;
	}
	draw_text_transformed_outline(icon_x, icon_y, health_text,text_col, 1, c_black,scale,scale,0)
	#endregion
}
draw_set_valign(fa_top)
draw_set_halign(fa_left)
gpu_set_tex_filter(global.Texfilter);