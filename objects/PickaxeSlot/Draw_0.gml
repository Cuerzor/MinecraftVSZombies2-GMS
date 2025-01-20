/// @description 在这里插入描述
// 你可以在此编辑器中写入代码
x=level_left_border + 528
var lvl = global.level;
	
if (code_to_level(lvl)!=11 and lvl != -1)
{
	if (LevelMain.choosing)
	{
		x=camera_get_view_x(view_camera[0])+(global.CardSlots+1)*48 
	}
	else
	{
		x=camera_get_view_x(view_camera[0])+48
		with (Card)
		{
			if (!scroll_mode) other.x += 48
		}
	}
}

draw_self()
if !empty{
	draw_sprite(sprPickaxe,0,x+18,y+18)
}