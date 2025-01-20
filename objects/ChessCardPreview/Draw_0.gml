/// @description Insert description here
// You can write your code in this editor
if (direct == 0)
{
	x = 56-(56-x) * 0.7
}
else
{
	x = 456-(456-x) * 0.7
}
y = 144-(144-y) * 0.7
image_xscale = point_distance(x,y,400-144,0) / point_distance(400-144,0,56,144)
image_yscale = image_xscale;

if (!is_hero_power)
{
	draw_chess_large_tooltip(type,x + 131*image_xscale,y + 23*image_yscale,image_xscale);
	draw_chess_large_card(type,x,y,image_xscale, cost, 0, 1, 0, ChessAttackMode.None, 0);
}
else
{
	draw_chess_power_tooltip(type,x, y,image_xscale,cost);
}