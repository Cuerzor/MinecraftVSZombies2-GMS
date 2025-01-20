event_inherited()
if (exploded)
{
	draw_sprite(sprChessCrater,0,x,y)
	exit;
}

draw_set_color(c_white)

var spr = sprQuestion;

var xsc = image_xscale,
	ysc = image_yscale,
	ang = image_angle,
	col = image_blend,
	alp = image_alpha;
	
	
var face = 1;
//if (side != WeaponChess.own_side)
//{
//	face = -1
//}

if (can_be_attacked)
{
	draw_sprite_ext(sprChessLight,0,x + shake_x,y + shake_y,xsc,ysc,ang,c_orange,alp)
}
if (pointed)
{
	draw_sprite_ext(sprChessLight,0,x + shake_x,y + shake_y,xsc,ysc,ang,c_white,alp)
}
if (!unable_attack and side == WeaponChess.own_side and debuted)
{
	attackable_lime += 0.05;
	attackable_lime = attackable_lime mod 1;
	draw_sprite_ext(sprChessLight,0,x + shake_x,y + shake_y,xsc*face*(1+attackable_lime/3)*0.9,ysc*(1+attackable_lime/3)*0.9,ang,c_lime,alp*(1-attackable_lime))
}
//draw_circle(x + shake_x,y + shake_y,38*xsc,0)


var sur = WeaponChess.hero_surface_list[| type]
if (sur != undefined and surface_exists(sur))
{
	draw_surface_ext(sur,x + rotary_x(-40, -46, ang, xsc, ysc) * face + shake_x,y + rotary_y(-40, -46, ang, xsc, ysc) + shake_y,xsc * face * (5/9),ysc * (5/9),ang,col,alp)
}

if (surface_exists(image_surface))
{
	draw_surface_ext(image_surface,x + rotary_x(-40, -46, ang, xsc, ysc) + shake_x,y + rotary_y(-40, -46, ang, xsc, ysc) + shake_y,xsc,ysc,ang,col,alp)
}
draw_sprite_ext(sprChessHeroFrameLarge,0,x + shake_x,y + shake_y,xsc/1.8,ysc/1.8,ang,col,alp)



draw_set_halign(fa_center)
draw_set_valign(fa_middle)
draw_set_font(fntYahei12)
if (debuted)
{
	var ax = x + shake_x,
		ay = y + shake_y,
		text_col = c_white;
	
	//攻击力
	if (attack > 0 and attack_mode != ChessAttackMode.None)
	{
		ax = x + shake_x + rotary_x(-27,32,ang,xsc,ysc);
		ay = y + shake_y + rotary_y(-27,32,ang,xsc,ysc);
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
	}
	//生命值
	ax = x + shake_x + rotary_x(27,32,ang,xsc,ysc);
	ay = y + shake_y + rotary_y(27,32,ang,xsc,ysc);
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
}

draw_set_font(fntArial12)
draw_set_halign(fa_left)
draw_set_valign(fa_top)