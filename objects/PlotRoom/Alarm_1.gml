/// @description Insert description here
// You can write your code in this editor
switch (global.PlotPlace)
{
	case 1:
		room_goto(roomMainMap);
		music_set_volume(1,0);
		break;
	case 2:
		global.entering = 1;
		music_stop_all()
		room_goto(roomInterlude);
		music_set_volume(1,0);
		break;
}