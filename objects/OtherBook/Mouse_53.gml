/// @description 解除浏览模式
if (exploring)
{
	audio_play_sound(sndTap,10,0);
	exploring = false;
}
else
{
	if (type == 27)
	{
		if (mouse_check_button_pressed(mb_left) and point_in_rectangle(mouse_x,mouse_y,460,50,460 + 256,50 + 192))
		{
			audio_play_sound(sndTap,10,0);
			exploring = true;
		}
	}
}