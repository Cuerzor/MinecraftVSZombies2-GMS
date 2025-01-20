/// @description
event_inherited();
depth = 30;

if (pausing)
	exit;

fade_timer = timer_go(fade_timer);
if (fade_timer <= 0)
{
	image_alpha -= 1/30;
}
if (image_alpha <= 0)
{
	instance_destroy();
}