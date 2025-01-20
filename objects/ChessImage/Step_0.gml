/// @description Insert description here
// You can write your code in this editor

position_set(0,-32)
scale_modifier = scale_attack_modifier * scale_summon_modifier;
image_xscale = scale_modifier;
if (object_index == FamiliarImage)
{
	image_xscale *= 0.9
}
image_yscale = image_xscale;
depth = - (scale_modifier-1)*10

mirror_light += WeaponChess.animation_speed/20;
mirror_light = mirror_light mod (2*pi)
if (stealth and debuted)
{
	if (previous_stealth != stealth)
	{
		audio_play_sound(sndChessStealthOn,10,0)
		previous_stealth = stealth;
	}
	stealth_angle += WeaponChess.animation_speed;
	stealth_angle = stealth_angle mod 360
}

if (instance_exists(obj))
{
	unable_attack = obj.unable_attack;
}else
{
	unable_attack = 1;
}
if (debuted)
{
	if (previous_health != current_health)
	{
		health_scale_a= 0;
		previous_health = current_health;
	}
	if (previous_attack != attack)
	{
		attack_scale_a= 0;
		previous_attack = attack;
	}
	if (health_scale_a < 3*pi)
	{
		health_scale_a += pi/7 * WeaponChess.animation_speed;
	}
	if (attack_scale_a < 3*pi)
	{
		attack_scale_a += pi/7 * WeaponChess.animation_speed;
	}
}
taunt_scale = min(1,taunt_scale)
if (taunt_scale < 1.2 and debuted and taunt and taunt_scale != 1)
{
	var add_value = 0.6 * WeaponChess.animation_speed;
	if (is_skip_over(taunt_scale,add_value,0))
	{
		audio_play_sound(sndChessTauntShieldUp,10,0)
		audio_play_sound(sndChessTauntShout,10,0)
	}
	taunt_scale += add_value;
}

pointed = 0;
can_be_attacked = 0;
var source = WeaponChess.pointing_from;
if (instance_position(mouse_x,mouse_y,id) and WeaponChess.playing)
{
	if (/*source != obj and*/ WeaponChess.pointing_type != ChessPointingType.Familiar)
	{
		pointed = 1;
	}
}

#region 获得无法攻击的理由
unable_advice = ChessAdvice.Unknown;
if (instance_exists(obj) and !WeaponChess.game_over)
{
	
	var chess = obj;
	#region 攻击
	
	if (WeaponChess.pointing_type == ChessPointingType.Attack)
	{
		if (instance_exists(source))
		{
			if (source.range_shape != ChessRangeShape.Circle or source == chess)
			{
				can_be_attacked = chess_get_attackable(source, chess);
				unable_advice = chess_get_unattackable_reason(source,chess);
				if (can_be_attacked and pointed)
				{
					WeaponChess.pointable = true;
				}
			}
		}
	}
	#endregion
	
	#region 法术
	else if (WeaponChess.pointing_type == ChessPointingType.Spell)
	{
		can_be_attacked = chess_get_castable(WeaponChess.pointing_from_type, chess)
		unable_advice = chess_get_uncastable_reason(WeaponChess.pointing_from_type, chess);
		if (can_be_attacked and pointed)
		{
			WeaponChess.pointable = true;
		}
	}
	#endregion
	
	#region 英雄技能
	else if (WeaponChess.pointing_type == ChessPointingType.HeroPower)
	{
		can_be_attacked = chess_get_power_usable(WeaponChess.pointing_from_type, chess)
		unable_advice = chess_get_power_unusable_resaon(WeaponChess.pointing_from_type, chess);
		if (can_be_attacked and pointed)
		{
			WeaponChess.pointable = true;
		}
	}
	#endregion
}
#endregion
