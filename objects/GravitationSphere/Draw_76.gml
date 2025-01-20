/// @description Insert description here
// You can write your code in this editor
if (live_timer<= 3)
{	
	light_alpha += 1/3;
	draw_light(x,y,120,120,c_white,light_alpha)
}
else if (live_timer >=297)
{
	light_alpha += 1/3;
	draw_light(x,y,120,120,c_white,light_alpha)
} 
else
	light_alpha =0