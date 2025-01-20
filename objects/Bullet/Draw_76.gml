/// @description 绘制影子
// 你可以在此编辑器中写入代码

if NoGravity 
	position_set(1,hoffset) 
else 
	position_set(0,hoffset)
shadow_x=x
shadow_y=ground

draw_shadow()