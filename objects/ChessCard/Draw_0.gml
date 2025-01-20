#region 器械象棋下
if (instance_exists(WeaponChess))
{
	var text_col,prog = WeaponChess.chess_card_load_progress[order];
	
	draw_self()
	//绘制器械
	/*
	if (!chess_is_spell(type))
		draw_circle(x+24,y+36,22,0)
	
	if sprite_exists(spr) {
		if (command)
			shader_set(shdrCommandBlock);
		if spr==sprLilyPad
			draw_sprite_ext(spr,img,x+24,y+20,0.6,0.6,0,-1,1)
		else if spr==sprTeslaCoil
			draw_sprite_ext(spr,img,x+24,y+47,0.3,0.3,0,-1,1)
		else if spr==sprStoneFence
			draw_sprite_ext(spr,img,x+24,y+36,0.48,0.48,0,-1,1)
		else
			draw_sprite_ext(spr,img,x+24,y+36,0.6,0.6,0,-1,1)
		shader_reset();
	}*/
	var sur = WeaponChess.familiar_surface_list[| type]
	if (surface_exists(sur))
	{
		if (command)
			shader_set(shdrCommandBlock);
		draw_surface_ext(sur,x,y+12,0.6 * (5/9),0.6 * (5/9),0,c_white,1)
		shader_reset();
	}
	if (chess_get_card_type(type) == ChessCardType.Familiar)
		draw_sprite_ext(sprChessFrameLarge,0,x+24,y+36,1/3,1/3,0,-1,1)
	
	//遮盖
	if (!clickable){
		draw_sprite_ext(sprCardDark,0,x,y,image_xscale,image_yscale,image_angle,image_blend,image_alpha)
	}
       
	var price_text = string(display_price),
		loadtime_text = string(display_load_time),
		attack_text = string(display_attack),
		health_text = string(display_health);
	
	draw_set_font(fntArial9)
	//绘制价格
	draw_set_valign(fa_top)
	draw_set_halign(fa_left)
	text_col = c_white;
	if (display_price > original_price)
	{
		text_col = c_red;
	}
	else if (display_price < original_price)
	{
		text_col = c_lime;
	}
	draw_text_outline_ext(x+3,y,price_text,text_col,1,c_black)
	
	//绘制冷却
	draw_set_halign(fa_right)
	text_col = c_white;
	if (display_load_time > 0)
	{
		text_col = c_red;
	}
	else if (display_load_time <= 0)
	{
		text_col = c_lime;
	}
	draw_text_outline_ext(x+44,y,loadtime_text,text_col,1,c_black)
	
	if (chess_get_card_type(type) == ChessCardType.Familiar)
	{
		//绘制攻击力
		draw_set_halign(fa_left)
		text_col = c_white;
		if (display_attack < base_attack)
		{
			text_col = c_red;
		}
		else if (display_attack > base_attack)
		{
			text_col = c_lime;
		}
		draw_text_outline_ext(x+3,y+58,attack_text,text_col,1,c_black)
	
		//绘制生命值
		draw_set_halign(fa_right)
		text_col = c_white;
		if (display_health < base_health)
		{
			text_col = c_red;
		}
		else if (display_health > base_health)
		{
			text_col = c_lime;
		}
		draw_text_outline_ext(x+44,y+58,health_text,text_col,1,c_black)
	
	}
	
	if (WeaponChess.pointing_from == id)
	{
		draw_set_color(c_lime)
		draw_rectangle(x,y,x+47,y+71,1)
		draw_set_color(c_white)
	}

	draw_set_valign(fa_top)
	draw_set_halign(fa_left)
	 
	
}
#endregion


draw_set_halign(fa_left)
draw_set_font(fntArial12)



