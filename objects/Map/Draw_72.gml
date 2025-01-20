/// @description Insert description here
// You can write your code in this editor

with BackButton{
	x=camera_get_view_x(view_camera[0])+16*camera_get_view_width(view_camera[0])/800
	y=camera_get_view_y(view_camera[0])+16*camera_get_view_height(view_camera[0])/600
}
with AlmanacButton{
	x=camera_get_view_x(view_camera[0])+118*camera_get_view_width(view_camera[0])/800
	y=camera_get_view_y(view_camera[0])+16*camera_get_view_height(view_camera[0])/600
}
with StoreButton{
	x=camera_get_view_x(view_camera[0])+(118+64)*camera_get_view_width(view_camera[0])/800
	y=camera_get_view_y(view_camera[0])+16*camera_get_view_height(view_camera[0])/600
}
with MapButton{
	x=camera_get_view_x(view_camera[0])+(118+64*2)*camera_get_view_width(view_camera[0])/800
	y=camera_get_view_y(view_camera[0])+16*camera_get_view_height(view_camera[0])/600
}
with SettingButton{
	x=camera_get_view_x(view_camera[0])+744*camera_get_view_width(view_camera[0])/800
	y=camera_get_view_y(view_camera[0])+16*camera_get_view_height(view_camera[0])/600
}