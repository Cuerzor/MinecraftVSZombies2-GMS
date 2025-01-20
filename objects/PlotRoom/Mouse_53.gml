/// @description Insert description here
// You can write your code in this editor
if (global.PlotPlace == 1)
{
	if (chapter_over and over_alpha>= 1 and global.TeruharijouLeft == 0)
	{
		color_screen_set_color(0, c_black);
		color_screen_set_alpha(0, 0);
		color_screen_set_alpha_speed(0, 1/60);
		color_screen_set_time(0, false, 90);
		music_set_volume(-1,-1/60)
		alarm[1] = 90
		global.TeruharijouLeft = 1;
		save_write_user(userPath, UserSave.TeruharijouLeft,1);
	}
}