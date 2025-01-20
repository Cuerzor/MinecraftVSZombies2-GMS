/// @description 在这里插入描述
// 你可以在此编辑器中写入代码
draw_self()
draw_set_font(fntArial12)
if room != roomMainMap draw_text_transformed(camera_get_view_x(view_camera[0])+16*camera_get_view_width(view_camera[0])/800,
	camera_get_view_y(view_camera[0])+16*camera_get_view_height(view_camera[0])/600+40*camera_get_view_width(view_camera[0])/800,
	"按住并拖动鼠标右键以移动视野！"+chr(13)+"滑动鼠标滚轮以缩放视野！",
	camera_get_view_width(view_camera[0])/800,
	camera_get_view_height(view_camera[0])/600,0)