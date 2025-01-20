/// @description
var dir = point_direction(x,y,xprevious,yprevious),
	dis = point_distance(x,y,xprevious,yprevious);
for (var i = 15; i >= 0; i--)
{
	var scale = 1 - i/16;
	draw_sprite_ext(sprite_index,image_index, x + lengthdir_x(dis * (i + 1)/16, dir), y + lengthdir_y(dis * (i + 1)/16, dir), scale, scale, 0, c_white, scale)
}
draw_self()
