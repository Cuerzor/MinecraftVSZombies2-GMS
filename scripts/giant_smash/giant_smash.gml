/// @param center_x
/// @param center_z
/// @param xscale
/// @param angle_range
/// @param max_distance

var center_x = argument0,
	center_z = argument1,
	xsc = argument2,
	angle_range = argument3,
	max_distance = argument4;
Camera.shake = 15;
Camera.shake_size = 15;
audio_play_sound(sndSmash, 10, false);
			
// 特效
instance_create_depth(center_x, center_z, 30, GiantCrack);
for (var tier = 0; tier < 3; tier ++)
{
	var dust_speed = max_distance / 7;
				
	dust_speed -= tier * 7;
				
	for (var single = 0; single <= angle_range / 3; single ++)
	{
		var dir;
		if (xsc > 0)
		{
			dir = 180 - angle_range;
			dir += angle_range * 2 * single / (angle_range / 3);
		}
		else
		{
			dir = angle_range;
			dir -= angle_range * 2 * single / (angle_range / 3);
		}
	
		var dust = instance_create_depth(center_x, center_z, 0, GiantDust);
		with (dust)
		{
			position_init(center_z, 0);
			xspeed = lengthdir_x(dust_speed, dir);
			zspeed = lengthdir_y(dust_speed, dir);
		}
	}
}
			
with (Object)
{
	if (height < 20)
	{
		var distance = point_distance(x, z, center_x, center_z),
			direct = point_direction(center_x, center_z, x, z);
						
		var in_direction = false;
		if (xsc > 0)
			in_direction = (direct >= 180 - angle_range and direct <= 180 + angle_range);
		else
			in_direction = (direct <= angle_range or direct >= 360 - angle_range);
					
					
		if (distance < 40 * abs(xsc))
		{
			behurt(maximum, 0, DamageType.Normal, true);
		}
					
		if (distance < max_distance * abs(xsc) and in_direction)
		{
			var damage = 150;
			if (LevelMain.difficulty == game_difficulty.Easy)
				damage -= 50;
			else if (LevelMain.difficulty == game_difficulty.Hard)
				damage += 100;
							
			behurt(damage, 0, DamageType.Normal, true);
		}
	}
}