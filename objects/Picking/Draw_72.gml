/// @description 同步位置
// You can write your code in this editor
x=mouse_x
y=mouse_y
with LevelMain{
	if showLevelName and (minigame=4 or stage == 13){
        other.type=-4
        if stage == 13 {
            other.x = camera_get_view_x(view_camera[0])+205
            other.y = min(other.y,camera_get_view_y(view_camera[0])+560)
            other.y = max(other.y,camera_get_view_y(view_camera[0])+160)
        }
	}
}