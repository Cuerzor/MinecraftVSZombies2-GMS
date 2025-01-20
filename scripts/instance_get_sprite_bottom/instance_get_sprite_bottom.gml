/// @param instance
var ins = argument0;

if (!instance_exists(ins))
{
	return -1;
}

var	spr = ins.sprite_index,
	yy = ins.y;

var yoff = sprite_get_yoffset(spr),
	spr_h = sprite_get_height(sprite_index);

return yy + (spr_h - yoff);
	
