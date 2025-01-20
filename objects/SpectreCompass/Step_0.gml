/// @description Insert description here
// You can write your code in this editor
pointer_angle += pointer_speed;
pointer_angle = pointer_angle mod 360

existing_time ++;
if (existing_time < 15)
{
	y = lerp(original_y, 300, ease_out(existing_time / 15))
}
else if (existing_time >= 60 and existing_time < 120)
{
	wing_speed ++;
	wing_angle += wing_speed;
	if (wing_angle >= 180)
	{
		wing_speed *= -2/5;
		wing_angle = 360 - wing_angle;
	}
	var target_angle = 0;
	if (WeaponChess.current_side == ChessSide.Left)
	{
		target_angle = 180;
	}
	pointer_speed += sign(target_angle - pointer_angle) * 1;
	if (sign(target_angle -(pointer_angle + pointer_speed)) != sign(target_angle -(pointer_angle)))
	{
		pointer_speed *= 2/5;
	}
}
else if (existing_time >= 120)
{
	pointer_speed = 0;
	text_alpha ++;
	text_alpha = min(1,text_alpha)
}
if (existing_time > 180)
{
	y = lerp(300, 680, ease_in(existing_time - 180 / 15))
	if (existing_time > 195)
	{
		instance_destroy()
	}
}

if (existing_time == 60)
{
	audio_play_sound(sndSpectreCompassEnd,10,0);
}