/// @description 绘制传送门
// 你可以在此编辑器中写入代码

if exe=1 {
	gpu_set_texfilter(false);
	draw_sprite_ext(sprPortal,-1,0,0,40,30,0,-1,a)
	gpu_set_texfilter(global.Texfilter);
}