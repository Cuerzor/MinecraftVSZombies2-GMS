/// @description Insert description here
// You can write your code in this editor

if (global.PlotPlace == 1)
{
	if (chapter_over)
	{
		over_alpha += 1/60;
		over_alpha = min(over_alpha,1)
	}
}

if (shake> 0){
    camera_set_view_pos(view_camera[0],random_range(-shake_size/2, shake_size/2),random_range(-shake_size/2, shake_size/2));
    shake -= 1
}
else
{
    camera_set_view_pos(view_camera[0],0,0)
}