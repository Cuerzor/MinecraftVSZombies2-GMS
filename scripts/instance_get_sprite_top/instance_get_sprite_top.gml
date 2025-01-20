/// @param instance
var ins = argument0;

if (!instance_exists(ins))
{
	return 0;
}

var	spr = ins.sprite_index,
	yy = ins.y;

var yoff = sprite_get_yoffset(spr);

return yy - yoff;
	
