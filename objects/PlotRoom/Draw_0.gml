/// @description Insert description here
// You can write your code in this editor
if (global.PlotPlace == 1)
{
	draw_sprite(sprTeruharijouLeft,0,0,0)
	if (chapter_over)
	{
		draw_sprite_ext(sprChapterOver,0,400,300,1,1,0,c_white,over_alpha)
	}
}
if (global.PlotPlace == 2)
{
	draw_sprite(sprMyourenjiCemetery,0,0,0)
}