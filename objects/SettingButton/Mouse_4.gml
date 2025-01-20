if !stop{
audio_play_sound(sndClick,10,0)
var dia;
dia=instance_create_depth(camera_get_view_x(view_camera[0])+240,camera_get_view_y(view_camera[0])+140,-190,MenuDialog)
dia.type=1
with LevelButton stop=1
Map.stop=1
}

