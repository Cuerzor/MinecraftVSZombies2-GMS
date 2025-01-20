ps_clear()
if room=roomMainMap {
    music_play(mscGensokyo)
    if !global.GensokyoFound {
		layer_background_alpha(layer_background_get_id(layer_get_id("Background")),0)
        global.Plot = 13.01
        global.GensokyoFound=1
        save_write_user(userPath, UserSave.GensokyoEntered,1)
    }
    if global.KourindouFound and !global.ReadyToTeruharijou {
        global.Plot = 13.02
        global.ReadyToTeruharijou=1
        save_write_user(userPath, UserSave.ReadyToTeruharijou,1)
    }
    x=420
    y=315
}
if room=roomHalloweenMap {
    with LevelButton{
        if level=get_next_level(1){
            other.x=x+28
            other.y=y+20
			camera_set_view_pos(view_camera[0],x-camera_get_view_border_x(view_camera[0]),x-camera_get_view_border_y(view_camera[0]))
        }
    }
    if get_next_level(1)=12 instance_create_depth(2226,1130,1,Dreamkey)
}else if room=roomDreamlandMap {
    with LevelButton{
        if level=get_next_level(2) {
            other.x=x+28
            other.y=y+20
			camera_set_view_pos(view_camera[0],x-camera_get_view_border_x(view_camera[0]),x-camera_get_view_border_y(view_camera[0]))
        }
    }
}if room=roomTeruharijouMap {
    music_play(mscTeruharijouMap)
    with LevelButton{
        if level=get_next_level(3) {
            other.x=x+28
            other.y=y+20
			camera_set_view_pos(view_camera[0],x-camera_get_view_border_x(view_camera[0]),x-camera_get_view_border_y(view_camera[0]))
        }
    }
}
if room=roomMausoleumMap {
    music_play(mscMausoleumMap)
    with LevelButton{
        if level==get_next_level(4) {
            other.x=x+28
            other.y=y+20
			camera_set_view_pos(view_camera[0],x-camera_get_view_border_x(view_camera[0]),x-camera_get_view_border_y(view_camera[0]))
        }
    }
}
if (global.MapTransition == 1)
{
	transition = 1;
	black_alpha = 1;
	global.MapTransition = 0;
}else if (global.MapTransition == 0){
	warp_alpha=1
	if !audio_is_playing(sndTravel) audio_play_sound(sndTravel,10,0)
	event_user(0);
}

global.LastMap = room_to_map(room);
save_write_user(userPath, UserSave.LastMap,global.LastMap)

