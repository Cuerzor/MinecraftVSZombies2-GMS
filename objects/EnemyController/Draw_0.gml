

if LevelMain.clear=2 or LevelMain.transition == 1{
	draw_set_color(c_black)
    draw_set_alpha(LevelMain.warp_alpha)
    draw_rectangle(camera_get_view_x(view_camera[0]),camera_get_view_y(view_camera[0]),camera_get_view_x(view_camera[0])+camera_get_view_width(view_camera[0]),camera_get_view_y(view_camera[0])+camera_get_view_height(view_camera[0]),0)
    draw_set_alpha(1)
	draw_set_color(c_white)
}

if LevelMain.times<=1 or LevelMain.death == 3{
	draw_set_color(c_black)
    draw_set_alpha(LevelMain.death_alpha)
    draw_rectangle(camera_get_view_x(view_camera[0]),camera_get_view_y(view_camera[0]),camera_get_view_x(view_camera[0])+camera_get_view_width(view_camera[0]),camera_get_view_y(view_camera[0])+camera_get_view_height(view_camera[0]),0)
    draw_set_alpha(1)
	draw_set_color(c_white)
    if LevelMain.death_alpha<0.5 LevelMain.death_alpha+=0.02
}