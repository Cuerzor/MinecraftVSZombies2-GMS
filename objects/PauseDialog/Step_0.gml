/// @description 在这里插入描述
// 你可以在此编辑器中写入代码

if dragging{
	x=mouse_x-drag_x
	y=mouse_y-drag_y
}


x = max(x,camera_get_view_x(view_camera[0]))
x = min(x,camera_get_view_x(view_camera[0])+camera_get_view_width(view_camera[0])-320)
y = max(y,camera_get_view_y(view_camera[0]))
y = min(y,camera_get_view_y(view_camera[0])+camera_get_view_height(view_camera[0])-320)

if instance_exists(button){
	button.x=x+60
	button.y=y+260
}