/// @description Insert description here
// You can write your code in this editor

if (RumourCrusher.game_stage > 0)
{
	sprite_index = sprCrushContinue;
}
else
{
	sprite_index = sprCrushStart;
}

if (stage == 0)
{
	if (x<400){
		if (x + 80 > 400)
		{
			x = 400
			audio_play_sound(sndCrushStart,10,0)
		}
		else{
			x += 80
		}
	}
	else
	{
		x = (x - 430) / 1.5 + 430;
		phantom_x += (30-phantom_x)/10
		light_x += 10
	}
	
}
if (stage == 1)
{
	x += 80
	if (x > 800 + 128)
	{
		instance_create_depth(400,300,depth,CrushTitleImage);
		instance_destroy()
	}
}