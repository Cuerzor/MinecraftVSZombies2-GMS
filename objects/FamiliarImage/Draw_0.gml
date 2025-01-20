event_inherited()
#region 绘制圆圈

if (instance_exists(obj))
{
	if (WeaponChess.pointing_from == obj)
	{
		var draw_type = 0;
		if (WeaponChess.pointing_type == ChessPointingType.Attack)
		{
			if (obj.range_shape == ChessRangeShape.Circle)
			{
				draw_type = 1;
			}
		}
		if (draw_type == 1)
		{
			if (able_to_aoe)
			{
				draw_set_color(c_lime)
			}
			else
			{
				draw_set_color(c_orange)
			}
			draw_set_alpha(0.5)
			draw_circle(obj.x,obj.y,obj.range*80+40,0)
			draw_set_alpha(1)
			for (var i = 0;i<10;i++)
			{
				draw_circle(obj.x,obj.y,obj.range*80+40-i,1)
			}
		}
	}
}
draw_set_color(c_white)
#endregion

var spr = sprQuestion;
if (sprite_exists(chess_get_sprite(type)))
{
	spr = chess_get_sprite(type);
}

var xsc = image_xscale,
	ysc = image_yscale,
	ang = image_angle,
	col = image_blend,
	alp = image_alpha;
	
/*if (stealth)
{
	xsc *= 0.8;
	ysc *= 0.8;
}*/
	
var face = 1;
if (side != WeaponChess.own_side)
{
	face = -1
}
if (taunt and debuted)
{
	var scale = max(0,taunt_scale);
	draw_sprite_ext(sprChessTaunt,0,x + shake_x,y + shake_y,xsc/1.8*scale,ysc/1.8*scale,ang,col,alp)
}

if (can_be_attacked and !WeaponChess.game_over)
{
	draw_sprite_ext(sprChessLight,0,x + shake_x,y + shake_y,xsc,ysc,ang,c_orange,alp)
}
else if (side != WeaponChess.own_side)
{
	draw_sprite_ext(sprChessLight,0,x + shake_x,y + shake_y,xsc,ysc,ang,c_red,alp)
}
if (pointed)
{
	draw_sprite_ext(sprChessLight,0,x + shake_x,y + shake_y,xsc,ysc,ang,c_white,alp)
}
if (!unable_attack and side == WeaponChess.own_side and debuted and !WeaponChess.game_over)
{
	attackable_lime += 0.05 * WeaponChess.animation_speed;
	attackable_lime = attackable_lime mod 1;
	draw_sprite_ext(sprChessLight,0,x + shake_x,y + shake_y,xsc*face*(1+attackable_lime/3)*0.9,ysc*(1+attackable_lime/3)*0.9,ang,c_lime,alp*(1-attackable_lime))
}
draw_sprite_ext(sprChessLight,0,x + shake_x,y + shake_y,xsc,ysc,ang,c_lime,pounce_light_alpha)
//draw_circle(x + shake_x,y + shake_y,38*xsc,0)

var sur = WeaponChess.familiar_surface_list[| type]
if (sur != undefined and surface_exists(sur))
{
	draw_surface_ext(sur,x + rotary_x(-40, -40, ang, xsc, ysc) * face + shake_x,y + rotary_y(-40, -40, ang, xsc, ysc) + shake_y,xsc * face * (5/9),ysc * (5/9),ang,col,alp)
}

if (surface_exists(image_surface))
{
	draw_surface_ext(image_surface,x + rotary_x(-40, -40, ang, xsc, ysc) + shake_x,y + rotary_y(-40, -40, ang, xsc, ysc) + shake_y,xsc,ysc,ang,col,alp)
}
draw_sprite_ext(sprChessFrameLarge,0,x + shake_x,y + shake_y,xsc/1.8,ysc/1.8,ang,col,alp)



draw_set_halign(fa_center)
draw_set_valign(fa_middle)
draw_set_font(fntYahei12)

var ax = x + shake_x,
	ay = y + shake_y,
	text_col = c_white;
	
//攻击力
ax = x + shake_x + rotary_x(-27,27,ang,xsc,ysc);
ay = y + shake_y + rotary_y(-27,27,ang,xsc,ysc);
draw_sprite_ext(sprChessAttack,attack_mode,ax,ay,xsc,ysc,ang,col,alp)
if (attack < base_attack)
{
	text_col = c_red
}
else if (attack > base_attack)
{
	text_col = c_lime
}
var scale = sin(attack_scale_a)* ((3*pi - attack_scale_a) / (3*pi)) +1;
draw_text_transformed_outline(ax,ay,attack,text_col, 1, c_black, scale*xsc, scale*ysc, 0)

//生命值
ax = x + shake_x + rotary_x(27,27,ang,xsc,ysc);
ay = y + shake_y + rotary_y(27,27,ang,xsc,ysc);
draw_sprite_ext(sprChessHealth,0,ax,ay,xsc,ysc,ang,col,alp)

text_col = c_white
if (current_health > base_max_health)
{
	text_col = c_lime
}
if (current_health < max_health)
{
	text_col = c_red
}
var scale = sin(health_scale_a)* ((3*pi - health_scale_a) / (3*pi)) +1;
draw_text_transformed_outline(ax,ay,current_health,text_col, 1, c_black,scale*xsc, scale*ysc, 0)


if (debuted)
{
	#region 触发器
	if (has_trigger)
	{
		ax = x + shake_x + rotary_x(0,32,ang,xsc,ysc);
		ay = y + shake_y + rotary_y(0,32,ang,xsc,ysc);
		
		draw_sprite_ext(sprLight, 0, ax, ay, xsc * trigger_light_scale, ysc * trigger_light_scale, ang, c_yellow, alp)
		
		draw_sprite_ext(sprChessTrigger, 0, ax, ay, xsc, ysc, ang, col, alp);
	}
	#endregion

	#region 月相
	if (have_moon)
	{
		ax = x + shake_x + rotary_x(0,-28,ang,xsc,ysc);
		ay = y + shake_y + rotary_y(0,-28,ang,xsc,ysc);
		
		draw_sprite_ext(sprChessMoonPhase, min(5,moon_phase), ax, ay, xsc, ysc, ang, col, alp);
		shader_set_pure_color(make_color_rgb(203,182,237))
		draw_sprite_ext(sprChessMoonPhase, 5, ax, ay, xsc, ysc, ang, col, moon_alpha * alp);
		shader_reset()
	}
	#endregion
}

draw_set_font(fntArial12)
draw_set_halign(fa_left)
draw_set_valign(fa_top)