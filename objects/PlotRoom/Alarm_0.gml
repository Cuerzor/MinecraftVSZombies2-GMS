/// @description Insert description here
// You can write your code in this editor
switch (global.PlotPlace)
{
	case 1:
		character_init()
		character_start(global.PlotPlace, 0, 1)
		break;
	case 2:
		character_init()
		with (Character)
		{
			shou = 1;
			shou_position =-1;
			nazrin = 1;
			nazrin_position = -1;
			villager = 1;
			villager_position = 1;
			cuerzor = 1;
			sekibanki = 1;
		}
		character_start(global.PlotPlace, 0, 1)
		break;
}