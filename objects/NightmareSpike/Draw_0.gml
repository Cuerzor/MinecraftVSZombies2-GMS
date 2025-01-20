if !instance_exists(Nightmare) instance_destroy()
if LevelMain.death = 2{
    draw_set_color(make_color_rgb(173,12,12))
    draw_rectangle(0,0,room_width,room_height,0)
    draw_set_color(c_white)
}
with Nightmare{
    draw_sprite_ext(sprNightmareSpike,0,camera_get_view_x(view_camera[0])-120+spike_expand,0,1,1,0,c_white,1)
    draw_sprite_ext(sprNightmareSpike,1,camera_get_view_x(view_camera[0])+camera_get_view_width(view_camera[0])-spike_expand,0,1,1,0,c_white,1)
}

