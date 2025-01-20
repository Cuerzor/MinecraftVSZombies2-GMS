event_inherited()

if sprite_exists(chess_get_sprite(type))
{
	mask_index = sprChessFrame
}else
{
	mask_index = sprEmpty;
}

if (previous_pounce != pounce and pounce)
{
	audio_play_sound(sndChessPounce,10,0)
	pounce_light_alpha = 1;
	previous_pounce = pounce;
}
pounce_light_alpha -= 1/15;
pounce_light_alpha = max(0,pounce_light_alpha);



var source = WeaponChess.pointing_from;
if (instance_position(mouse_x,mouse_y,id))
{
	if (/*source != obj and*/ WeaponChess.pointing_type != ChessPointingType.Familiar)
	{
		pointed = 1;
	}
}

if (instance_exists(obj) and !WeaponChess.game_over)
{
	
	var chess = obj;

	#region 范围攻击
	able_to_aoe = false;
	if (!pointed)
	{
		if (WeaponChess.pointing_from == obj and WeaponChess.pointing_type == ChessPointingType.Attack)
		{
			switch (obj.range_shape)
			{
				case ChessRangeShape.Circle:
					if (point_distance(mouse_x,mouse_y,obj.x,obj.y) < obj.range*80+40)
					{
						able_to_aoe = true;
					}
					break;
			}
		}
	}
	#endregion
}

#region 动画
if ((WeaponChess.pointing_from == obj and WeaponChess.pointing_type == ChessPointingType.Attack) or in_attacking)
{
	if (scale_attack_modifier < 1.2)
	{
		scale_attack_modifier += 0.02 * WeaponChess.animation_speed;
	}
}
else
{
	scale_attack_modifier -= 0.1 * WeaponChess.animation_speed;
	
	scale_attack_modifier = max(1,scale_attack_modifier);
}

if (!WeaponChess.animation_playing)
{
	x = origin_x + (x - origin_x) /2*1.5* WeaponChess.animation_speed;
	z = origin_z + (z - origin_z) /2*1.5* WeaponChess.animation_speed;
}


#endregion

#region 死亡效果
if (dead)
{
	shake_x = random_range(-3,3);
	shake_y = random_range(-3,3);
	if (dead_timer = 15)
	{
		if (!audio_is_playing(sndChessFamiliarDestroy))
		{
			audio_play_sound(sndChessFamiliarDestroy,10,0)
		}
	}
	dead_timer = timer_go(dead_timer);
	if (alarm_triggered(dead_timer))
	{
		if (taunt)
		{
			audio_play_sound(sndChessTauntShieldBreak,10,0)
		}
		repeat(10*global.ParticleModifier)
		{
			chess_particle_create(x,y,-100,ChessParticleType.Dust,random_range(-3,3),random_range(-3,3),0.5,0.5)
			chess_particle_create(x,y,-100,ChessParticleType.Crack,random_range(-6,6),random_range(-6,6),2,2)
		}
		instance_destroy()
	}
}
#endregion



