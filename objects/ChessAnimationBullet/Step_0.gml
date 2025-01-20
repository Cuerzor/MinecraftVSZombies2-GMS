passed_time += WeaponChess.animation_speed;
x = origin_x + (target_x - origin_x)/time * passed_time
y = origin_y + (target_y - origin_y)/time * passed_time


if (passed_time > time)
{
	instance_destroy();
	switch (sprite_index)
	{
		case sprArrow:
			audio_play_sound(sndBowHit,10,0);
			break;
	}
}
image_angle = point_direction(origin_x, origin_y, target_x, target_y);