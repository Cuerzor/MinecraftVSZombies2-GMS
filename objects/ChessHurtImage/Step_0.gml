depth += 0.1 * WeaponChess.animation_speed;
if (scale_a < 3*pi)
{
	scale_a += pi/5 * WeaponChess.animation_speed;
}
if (instance_exists(owner))
{
	x = owner.x;
	y = owner.y;
}
timer = timer_go_value(timer,WeaponChess.animation_speed);
image_alpha = min(1,timer / 60);
if (alarm_triggered(timer))
{
	instance_destroy()
}