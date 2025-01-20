event_inherited()
if (!debuted)
	depth = -860
mask_index = sprChessHeroFrameMask
//pointed = 0;
//can_be_attacked = 0;
//var source = WeaponChess.pointing_from;
//if (instance_position(mouse_x,mouse_y,id))
//{
//	if (/*source != obj and*/ WeaponChess.pointing_type != ChessPointingType.Familiar)
//		pointed = 1;
//}

//if (instance_exists(obj))
//{
	
//	var chess = obj;
//	#region 攻击
	
//	if (WeaponChess.pointing_type == ChessPointingType.Attack)
//	{
		
//		if (instance_exists(source))
//		{
//			if(source.range_shape == ChessRangeShape.Ahead)
//			{
//				#region 前方
//				if (source != chess and source.side != chess.side and chess.row == source.row) 
//				{
//					var in_range = 0;
//					in_range = source.range > 4; 
//					//前方器械的阻挡
//					/*
//					with (Chess)
//					{
//						if (x > chess.x and x < source.x and side == chess.side and id != chess.id and source.row == row)
//						{
//							in_range = 0;
//						}
//					}*/
					
					
//					if (in_range)
//					{
//						can_be_attacked = 1;
//					}
//				}
//				#endregion
//			}
//		}
//	}
//	#endregion
//}

#region 动画
if (WeaponChess.pointing_from == obj and WeaponChess.pointing_type == ChessPointingType.Attack or in_attacking)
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

if (!WeaponChess.animation_playing and debuted)
{
	x = origin_x + (x - origin_x) /2*1.5* WeaponChess.animation_speed;
	z = origin_z + (z - origin_z) /2*1.5* WeaponChess.animation_speed;
}


#endregion

#region 死亡效果
if (current_health <= 0 and !instance_exists(ChessAnimator))
{
	dead = true;
}
if (dead)
{
	if (crackle_index == 0)
	{
		audio_play_sound(sndChessHeroCrack,10,0)
		switch (type)
		{
			case ChessHeroType.Villager:
				audio_play_sound(sndCrazy,1000,0)
				break;
		}
	}
	crackle_index ++;
	crackle_index = min(9,crackle_index)
	dead_timer = timer_go(dead_timer);
	if (alarm_triggered(dead_timer))
	{
		WeaponChess.shake_time = 30;
		WeaponChess.shake_size = 16;
		audio_play_sound(sndChessHeroExplode,10,0)
		repeat(50*global.ParticleModifier)
		{
			var len = 30,
				dir = random(360);
			chess_particle_create(x,y,-100,ChessParticleType.Dust,lengthdir_x(len,dir),lengthdir_y(len,dir),0.5,0.5)
			
		}
		repeat(10*global.ParticleModifier)
		{
			var len = random_range(30,20)
				dir = random(360);
			chess_particle_create(x,y,-100,ChessParticleType.Crack,lengthdir_x(len,dir),lengthdir_y(len,dir),4,4)
		}
		
		if (WeaponChess.victory)
		{
			audio_play_sound(sndChessVictoryJingle,10,0);
		}
		else
		{
			audio_play_sound(sndChessDefeatJingle,10,0);
		}
		
		exploded = true;
		WeaponChess.animation_speed = 0.1;
		WeaponChess.slow_timer = 6;
		
		WeaponChess.game_over_timer = 90;
	}
	if (exploded)
	{
		depth = 100
	}
}
#endregion