for(var i = 0; i < color_number; i ++)
{
	if (time[i] > 0 or constant[i])
	{
		if (!constant[i])
			time[i] --;
		alpha[i] += alpha_speed[i];
		alpha[i] = clamp(alpha[i], 0, 1);
		
		draw_set_alpha(alpha[i]);
		draw_set_color(color[i]);
		draw_rectangle(camera_get_view_x(view_camera[0]),camera_get_view_y(view_camera[0]),camera_get_view_x(view_camera[0])+camera_get_view_width(view_camera[0]),camera_get_view_y(view_camera[0])+camera_get_view_height(view_camera[0]),0);
		draw_set_alpha(1);
		draw_set_color(c_white);
	}
	else
	{
		color_screen_over(i);
	}
	
}


/*
white_alpha += white_alpha_speed
white_alpha = max(0,white_alpha)
white_alpha = min(1,white_alpha)
black_alpha += black_alpha_speed
black_alpha = max(0,black_alpha)
black_alpha = min(1,black_alpha)



if black or black == -1{
    if black> 0 black -= 1
    draw_set_alpha(black_alpha)
    draw_rectangle_color(camera_get_view_x(view_camera[0]),camera_get_view_y(view_camera[0]),camera_get_view_x(view_camera[0])+camera_get_view_width(view_camera[0]),camera_get_view_y(view_camera[0])+camera_get_view_height(view_camera[0]),c_black,c_black,c_black,c_black,0)
}else{
    black_alpha_speed=0
    black_alpha=1
}

if white or white == -1{
    if white> 0 white -= 1
    draw_set_alpha(white_alpha)
    draw_rectangle_color(camera_get_view_x(view_camera[0]),camera_get_view_y(view_camera[0]),camera_get_view_x(view_camera[0])+camera_get_view_width(view_camera[0]),camera_get_view_y(view_camera[0])+camera_get_view_height(view_camera[0]),c_white,c_white,c_white,c_white,0)
}else{
    white_alpha_speed=0
    white_alpha=1
}

draw_set_alpha(1)

