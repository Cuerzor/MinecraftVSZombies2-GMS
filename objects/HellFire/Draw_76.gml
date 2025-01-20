/// @description

// Inherit the parent event
event_inherited();

if (shining){
	var light_color = c_yellow;
	if (cursed_fire)
	{
		light_color = c_lime
	}
	var light_range = 40;
	
	if (LevelMain.difficulty == game_difficulty.Easy)
	{
		light_range += 80;
	}
	
	draw_light(x,y,light_range,light_range,light_color,1)
}