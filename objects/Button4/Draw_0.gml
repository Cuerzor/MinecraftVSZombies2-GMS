x=camera_get_view_x(view_camera[0])+600

if y<camera_get_view_y(view_camera[0]) and (instance_exists(LevelMain)){
	if LevelMain.choosing=1 {
		y+=2.5
	}else{
		y=camera_get_view_y(view_camera[0])
	}
}
y = min(camera_get_view_y(view_camera[0]),y)
if (instance_exists(WeaponChess))
{
	y = max(camera_get_view_y(view_camera[0]),y)
}
event_inherited()
