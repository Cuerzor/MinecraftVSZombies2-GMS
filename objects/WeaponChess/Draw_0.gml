
if (debug_mode)
{
	draw_set_color(c_white)
	draw_text(0,72,"current_side = "+ string(current_side))
	draw_text(0,92,"display_current_side = "+ string(display_current_side))
}
draw_set_valign(fa_middle)

draw_sprite(sprEnergy,0,0,0)
draw_set_font(fntYahei12)
var scale = sin(energy_scale_a[own_side])* ((3*pi - energy_scale_a[own_side]) / (3*pi)) +1;
draw_text_transformed_outline(0,59,floor(display_energy[own_side]),c_white,1,c_black, scale, scale, 0)
draw_set_font(fntArial12)

draw_sprite(sprEnergy,0,528,0)
draw_set_font(fntYahei12)
var scale = sin(energy_scale_a[!own_side])* ((3*pi - energy_scale_a[!own_side]) / (3*pi)) +1;
draw_text_transformed_outline(528,59,floor(display_energy[!own_side]),c_white,1,c_black, scale, scale, 0)
draw_set_font(fntArial12)

draw_set_valign(fa_top)

#region 卡牌大图描述
if (showing_tooltip)
{
	var tip_scale = tooltip_scale;
	with (showing_obj)
	{
		var showing_type = 0;
		switch (other.showing_obj.object_index)
		{
			case FamiliarImage:
				showing_type = 1;
				break;
			case HeroPowerImage:
				showing_type = 2;
				break;
		}
		
		var center_x,center_y,left_x,top_y,scale = tip_scale;
		if (showing_type == 0)
		{
			center_x = x+24
			center_y = y+72 + 152
		}
		else if (showing_type == 1)
		{
			if (x > camera_get_view_x(view_camera[0]) + camera_get_view_width(view_camera[0])/2)
			{
				center_x = x - 40 - 158
			}
			else
			{
				center_x = x + 40 + 158
			}
			center_y = y
		}
		else if (showing_type == 2)
		{
			if (x > camera_get_view_x(view_camera[0]) + camera_get_view_width(view_camera[0])/2)
			{
				center_x = x - 40 - 137
			}
			else
			{
				center_x = x + 40 + 137
			}
			center_y = y
		}
		left_x = min(max(40,center_x - 158 * scale),800 - 40 - 144);
		top_y = min(max(40,center_y - 131 * scale),600 - 40 - 216);
		
		
		if (showing_type == 0)
		{
			var prog = WeaponChess.chess_card_load_progress[side,order],
				showing_price = price,
				showing_loadtime = load_time,
				showing_attack = attack,
				showing_health = weapon_health;
			draw_chess_large_tooltip(type,left_x + 131 * scale,top_y + 23 * scale,scale)
			draw_chess_large_card(type,left_x,top_y,scale,showing_price,max(0, showing_loadtime - prog), (showing_type == 0),showing_attack,attack_mode,showing_health)
		}
		else if (showing_type == 1)
		{
			var prog = 0,
				showing_price = chess_get_price(type),
				showing_loadtime = chess_get_loadtime(type),
				showing_attack = chess_get_attack(type),
				showing_health = chess_get_health(type);
			draw_chess_large_tooltip(type,left_x + 131 * scale,top_y + 23 * scale,scale)
			draw_chess_large_card(type,left_x,top_y,scale,showing_price,max(0, showing_loadtime - prog), (showing_type == 0),showing_attack,attack_mode,showing_health)
		}
		else if (showing_type == 2)
		{
			var prog = 0,
				showing_price = cost,
				showing_loadtime = 0,
				showing_attack = 0,
				showing_health = 0;
			draw_chess_power_tooltip(type,left_x,top_y,scale, showing_price)
		}
		
		if (showing_type != 2)
		{
			#region 词缀
		
		if (WeaponChess.showing_affix)
		{
			var text = ds_list_find_value(ChessTooltips, type);
			var affix_left_x = left_x,affix_top_y = top_y;
			if (center_x > camera_get_view_x(view_camera[0]) + camera_get_view_width(view_camera[0])/2)
			{
				affix_left_x = left_x - 176 * scale
			}
			else
			{
				affix_left_x = left_x + 293 * scale
			}
		
			var affix_y = affix_top_y;
			for (var i = 0; i < ChessAffixes.Length; i++)
			{
				var affix_keyword = chess_affix_get_keyword(i),
					affix = chess_affix_get_string(affix_keyword),
					affix_top_y = affix_y,
					explaination = chess_affix_get_explaination(affix_keyword),
					explaination_height = string_height(string(explaination));
				if (string_pos(affix_keyword, text) > 0)
				{
					draw_sprite_ext(sprAffixFrameTop,0,affix_left_x, affix_y,scale,scale,image_angle,image_blend,WeaponChess.affix_alpha);
					affix_y += 25 * scale;
					for (var affix_h = 0; affix_h < string_count("\n", explaination) + 1;affix_h++)
					{
						draw_sprite_ext(sprAffixFrameMiddle,0,affix_left_x, affix_y,scale,scale,image_angle,image_blend,WeaponChess.affix_alpha);
						affix_y += 14 * scale;
					}
					draw_sprite_ext(sprAffixFrameBottom,0,affix_left_x, affix_y,scale,scale,image_angle,image_blend,WeaponChess.affix_alpha);
					affix_y += 8 * scale;
				
					draw_set_color(c_white)
					draw_set_valign(fa_top)
					draw_set_halign(fa_left)
					draw_set_font(fntArial9)
					draw_set_alpha(WeaponChess.affix_alpha)
					draw_text_transformed(affix_left_x + 6 * scale, affix_top_y + 6 * scale, affix, scale,scale,image_angle);
					draw_text_transformed(affix_left_x + 7 * scale, affix_top_y + 6 * scale, affix, scale,scale,image_angle);
			
					draw_text_transformed(affix_left_x + 6 * scale, affix_top_y + 25 * scale, explaination, scale,scale,image_angle);
					draw_set_alpha(1)
				}
			}
		}
		#endregion
		}

		
	}
}
#endregion

if (placing_tip_type != ChessType.None)
{
	draw_chess_large_tooltip(placing_tip_type,placing_tip_x + 131,placing_tip_y + 23,1)
	draw_chess_large_card(placing_tip_type,placing_tip_x,placing_tip_y,1, placing_tip_cost, 0, 1, placing_tip_attack, placing_tip_attack_mode, placing_tip_health)
}

#region 绘制指向箭头
if (pointing_type != ChessPointingType.None and instance_exists(pointing_from))
{
	var point_x = pointing_from.x,
		point_y = pointing_from.y;
	if (pointing_type == ChessPointingType.Familiar or (pointing_type == ChessPointingType.Spell and chess_spell_target(pointing_from_type) != ChessSpellTarget.None))
	{
		point_x = pointing_from.x+24;
		point_y = pointing_from.y+36;
	}
	
	var draw_type = 0;
	if (pointing_type == ChessPointingType.Attack)
	{
		if (pointing_from.range_shape == ChessRangeShape.Circle)
		{
			draw_type = 1;
		}
	}
	
	if (draw_type == 0)
	{
		if (pointable)
		{
			draw_sprite(sprChessPointingCircle,0,mouse_x,mouse_y)
		}
		
		
		
		var	dir = point_direction(mouse_x, mouse_y, point_x, point_y),
			dis = point_distance(mouse_x, mouse_y, point_x, point_y);
	
		for (var i = 0; i < dis div 96; i++)
		{
			if (i == 0)
			{
				draw_sprite_ext(sprChessPointingLine, 0, point_x + lengthdir_x(max(0,i*96 + arrow_line_offset-96),180+dir), point_y + lengthdir_y(max(0,i*96+ arrow_line_offset-96),180+dir),max(0,min(1,arrow_line_offset/96)),1,180+dir,c_white,1)
			}
		
			if (i == dis div 96-1)
			{
				var ax = point_x + lengthdir_x(i*96 + arrow_line_offset,180+dir),
					ay = point_y + lengthdir_y(i*96 + arrow_line_offset,180+dir);
				draw_sprite_ext(sprChessPointingLine, 0, ax, ay,max(0,min(1,(point_distance(ax,ay,mouse_x,mouse_y)-32)/48)),1,180+dir,c_white,1)
			}
			else
			{
				draw_sprite_ext(sprChessPointingLine, 0, point_x + lengthdir_x(i*96 + arrow_line_offset,180+dir), point_y + lengthdir_y(i*96+ arrow_line_offset,180+dir),1,1,180+dir,c_white,1)
			}
		}
		draw_sprite_ext(sprChessPointingArrow, 0, mouse_x, mouse_y, 1,1,dir,c_white,1)
	}
	
}
draw_set_color(c_white)
#endregion

#region 绘制使用卡牌数
draw_set_font(fntYahei16)
draw_set_valign(fa_bottom)

#region 己方卡牌使用数量
for(var shadow = 1;shadow >= 0;shadow --)
{
	var text = "",
		width = 0;
	
	draw_set_color(c_white)
	if (shadow)
		draw_set_color(make_color_rgb(color_get_red(draw_get_color()) / 3, color_get_green(draw_get_color()) / 3, color_get_blue(draw_get_color()) / 3))
	text = strPlayedCardsCount;
	draw_text(width + shadow,599 + shadow,text);
	width += string_width(text);

	draw_set_color(c_white)
	if (shadow)
		draw_set_color(make_color_rgb(color_get_red(draw_get_color()) / 3, color_get_green(draw_get_color()) / 3, color_get_blue(draw_get_color()) / 3))
	text = strColon;
	draw_text(width + shadow,599 + shadow,text);
	width += string_width(text);

	var card_count = display_used_cards_count[own_side];
	if (card_count < fatigue_limit - 10)
	{
		draw_set_color(c_white)
	}
	else if (card_count < fatigue_limit)
	{
		draw_set_color(c_orange)
	}
	else
	{
		draw_set_color(c_red)
	}
	if (shadow)
		draw_set_color(make_color_rgb(color_get_red(draw_get_color()) / 3, color_get_green(draw_get_color()) / 3, color_get_blue(draw_get_color()) / 3))
	text = string(card_count);
	draw_text(width + shadow,599 + shadow,text);
	width += string_width(text);

	draw_set_color(c_white)
	if (shadow)
		draw_set_color(make_color_rgb(color_get_red(draw_get_color()) / 3, color_get_green(draw_get_color()) / 3, color_get_blue(draw_get_color()) / 3))
	text = strSlash;
	draw_text(width + shadow,599 + shadow,text);
	width += string_width(text);

	draw_set_color(c_white)
	if (shadow)
		draw_set_color(make_color_rgb(color_get_red(draw_get_color()) / 3, color_get_green(draw_get_color()) / 3, color_get_blue(draw_get_color()) / 3))
	text = string(fatigue_limit);
	draw_text(width + shadow,599 + shadow,text);
	width += string_width(text);
}
#endregion

#region 己方卡牌使用数量
draw_set_halign(fa_right)
for(var shadow = 1;shadow >= 0;shadow --)
{
	var text = "",
		width = 0;
		
	draw_set_color(c_white)
	if (shadow)
		draw_set_color(make_color_rgb(color_get_red(draw_get_color()) / 3, color_get_green(draw_get_color()) / 3, color_get_blue(draw_get_color()) / 3))
	text = string(fatigue_limit);
	draw_text(799 - width + shadow,599 + shadow,text);
	width += string_width(text);
	
	draw_set_color(c_white)
	if (shadow)
		draw_set_color(make_color_rgb(color_get_red(draw_get_color()) / 3, color_get_green(draw_get_color()) / 3, color_get_blue(draw_get_color()) / 3))
	text = strSlash;
	draw_text(799 - width + shadow,599 + shadow,text);
	width += string_width(text);
	
	var card_count = display_used_cards_count[!own_side];
	if (card_count < fatigue_limit - 10)
	{
		draw_set_color(c_white)
	}
	else if (card_count < fatigue_limit)
	{
		draw_set_color(c_orange)
	}
	else
	{
		draw_set_color(c_red)
	}
	if (shadow)
		draw_set_color(make_color_rgb(color_get_red(draw_get_color()) / 3, color_get_green(draw_get_color()) / 3, color_get_blue(draw_get_color()) / 3))
	text = string(card_count);
	draw_text(799 - width + shadow,599 + shadow,text);
	width += string_width(text);
	
	draw_set_color(c_white)
	if (shadow)
		draw_set_color(make_color_rgb(color_get_red(draw_get_color()) / 3, color_get_green(draw_get_color()) / 3, color_get_blue(draw_get_color()) / 3))
	text = strColon;
	draw_text(799 - width + shadow,599 + shadow,text);
	width += string_width(text);
	
	draw_set_color(c_white)
	if (shadow)
		draw_set_color(make_color_rgb(color_get_red(draw_get_color()) / 3, color_get_green(draw_get_color()) / 3, color_get_blue(draw_get_color()) / 3))
	text = strPlayedCardsCount;
	draw_text(799 - width + shadow,599 + shadow,text);
	width += string_width(text);
}
draw_set_halign(fa_left)
#endregion

draw_set_valign(fa_top)
draw_set_color(c_white)
draw_set_font(fntArial12)
#endregion

#region 黑屏
draw_set_color(c_black);
draw_set_alpha(black_alpha);
draw_rectangle(0,0,room_width,room_height,0);
draw_set_color(c_white);
draw_set_alpha(1);
#endregion

#region 绘制英雄名字和VS
draw_set_font(fntArial12)
draw_set_halign(fa_center);
draw_set_valign(fa_top);

draw_set_alpha(hero_name_alpha)
var self_type = ChessHeroType.Villager,
	opponent_type = ChessHeroType.Villager;
with (HeroImage)
{
	if (side == other.own_side)
	{
		self_type = type;
	}
	if (side != other.own_side)
	{
		opponent_type = type;
	}
}
draw_text_outline_ext(240,420,chess_get_hero_name(self_type),c_white,1,c_black);
draw_text_outline_ext(560,420,chess_get_hero_name(opponent_type),c_white,1,c_black);

draw_set_valign(fa_middle);
draw_set_font(fntYahei28)
draw_text_outline_ext(400,320,"VS",c_red,1,c_black);

draw_set_alpha(1)

draw_set_halign(fa_left);
draw_set_valign(fa_top);

#endregion

#region 绘制建议

if (advice_timer > 0)
{
	draw_set_alpha(0.5)
	draw_set_color(c_black)
	draw_rectangle(-100,492,900,552,0)
	draw_set_color(c_white)
	draw_set_alpha(1)

	draw_set_halign(fa_center)
	draw_set_valign(fa_middle)
	draw_set_font(fntYahei28)
	var drwx,drwy,txt;
	drwx=400
	drwy=522
	txt = chess_get_advice_string(unable_advice);

	draw_set_color(c_black)
	draw_text(drwx+3,drwy+3,txt)

	draw_set_color(make_color_rgb(165,120,20))
	draw_text(drwx,drwy,txt)

	draw_set_color(c_white)
	draw_set_font(fntArial12)
	draw_set_halign(fa_left)
	draw_set_valign(fa_top)
	
}
#endregion


#region 绘制游戏结束标题
if (game_over == true)
{
	var self_type = ChessHeroType.Villager;
	with (HeroImage)
	{
		if (side == other.own_side)
		{
			self_type = type;
		}

	}
	
	if (!victory)
	{
		draw_sprite_ext(sprChessGameOverWhiteFlag,0,400,300 - 83 * game_over_screen_scale,game_over_screen_scale, game_over_screen_scale, 0, c_white, 1)
	}
	
	draw_sprite_ext(sprChessGameOverPole,0,400-40 * game_over_screen_scale, 300 - 59  * game_over_screen_scale, game_over_screen_scale, game_over_screen_scale, 0, c_white, 1)
	if (victory)
	{
		draw_sprite_ext(sprChessGameOverPole,0,400+40 * game_over_screen_scale, 300 - 59  * game_over_screen_scale, -1 * game_over_screen_scale, game_over_screen_scale, 0, c_white, 1)
		draw_sprite_ext(sprChessGameOverBanner,0,400-120 * game_over_screen_scale, 300 - 64  * game_over_screen_scale, game_over_screen_scale, game_over_screen_scale, 0, c_white, 1)
		draw_sprite_ext(sprChessGameOverBanner,0,400+120 * game_over_screen_scale, 300 - 64  * game_over_screen_scale, game_over_screen_scale, game_over_screen_scale, 0, c_white, 1)
	}
	else
	{
		draw_sprite_ext(sprChessGameOverBanner,1,400-120 * game_over_screen_scale, 300 - 64  * game_over_screen_scale, game_over_screen_scale, game_over_screen_scale, 0, c_white, 1)
		draw_sprite_ext(sprChessGameOverPoleDefeat,0,400+40 * game_over_screen_scale, 300 - 59  * game_over_screen_scale, game_over_screen_scale, game_over_screen_scale, 0, c_white, 1)
	}
	
	
	var sur = hero_surface_list[| self_type]
	if (sur != undefined and surface_exists(sur))
	{
		draw_surface_ext(sur,400 - 72 * game_over_screen_scale,300 - 83 * game_over_screen_scale,game_over_screen_scale,game_over_screen_scale,0,c_white,1)
	}
	draw_sprite_ext(sprChessHeroFrameLarge,0,400,300,game_over_screen_scale,game_over_screen_scale,0,c_white,1)
	
	if (victory)
	{
		draw_sprite_ext(sprChessGameOverCrown,0,400,300 - 83 * game_over_screen_scale,game_over_screen_scale, game_over_screen_scale, 0, c_white, 1)
	}
	
	var board_angle = 0;
	if (!victory)
		board_angle = -15;
	
	draw_sprite_ext(sprChessGameOverBoard,0,400,300 + 115 * game_over_screen_scale,game_over_screen_scale,game_over_screen_scale,board_angle,c_white,1)
	
	draw_set_font(fntYahei18)
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	var game_over_text = "胜利！";
	if (!victory)
		game_over_text = "战败！";
	draw_text_transformed_outline(400,300 + 115 * game_over_screen_scale, game_over_text,c_white,1,c_black,game_over_screen_scale,game_over_screen_scale,board_angle)
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	draw_set_font(fntArial12)
	
}

#endregion

#region 绘制奖励
if (showing_reward != ChessRewardType.None)
{
	switch (showing_reward)
	{
		case ChessRewardType.Necrotombstone:
			draw_sprite_ext(sprCardItem,0,400,300,reward_scale,reward_scale,0,c_white,1)
			draw_sprite_ext(sprNecrotombstone,0,400,300,reward_scale*135/64,reward_scale*135/64,0,c_white,1)
			break;
	}
	
	draw_set_font(fntYahei18)
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_text_transformed_outline(400,300 + 128, "获得奖励！",c_white,1,c_black,1,1,0)
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	draw_set_font(fntArial12);
}

#endregion