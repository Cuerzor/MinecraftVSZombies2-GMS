/// @description Insert description here
// You can write your code in this editor
shake = 0
chapter_over = false;
over_alpha = 0
switch (global.PlotPlace)
{
	case 1:
		color_screen_set_color(0, c_black);
		color_screen_set_alpha(0, 1);
		color_screen_set_alpha_speed(0, -1/60);
		color_screen_set_time(0, false, 60);
		alarm[0]= 90
		break;
	case 2:
		alarm[0]= 30
		global.MausoleumVisited = 1;
		save_write_user(userPath, UserSave.MausoleumVisited,1);
		break;
}