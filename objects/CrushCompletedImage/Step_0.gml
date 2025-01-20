/// @description Insert description here
// You can write your code in this editor
if (!fading)
{
	if (image_alpha < 1){
		image_xscale -=4/15;
		image_yscale -=4/15;
		image_alpha +=1/15;
		if (image_alpha == 1)
		{
			audio_play_sound(sndLargeExplosion,10,0)
			RumourCrusher.shake = 30;
			RumourCrusher.shake_size = 5;
			shake_time = 30;
			alarm[0]=60;
		}
	}
}
else
{
	if (image_alpha > 0){
		image_alpha -=1/15;
	}
	else
	{
		instance_destroy();
		RumourCrusher.exiting = true;
		color_screen_set_color(0, c_black);
		color_screen_set_alpha(0, 0);
		color_screen_set_alpha_speed(0, 1/60);
		color_screen_set_time(0, false, 63);
	}
}
shake_x = 0;
shake_y = 0;
if (shake_time > 0)
{
	shake_x = random_range(-8,8);
	shake_y = random_range(-8,8);
	shake_time -= 1;
}

