/// @description Insert description here
// You can write your code in this editor
event_inherited();
with (EnemyController) 
	next_wave_timer = 2;

if (pausing) exit;

fade_timer = timer_go(fade_timer);
if (alarm_triggered(fade_timer))
{
	fading = 1;
}

if (!fading)
{
	image_alpha +=1/60;
	image_alpha = min(1,image_alpha);
}
else
{
	image_alpha -=1/60;
	if (image_alpha <= 0)
	{
		EnemyController.next_wave_timer = 1;
		instance_destroy()
	}
}