/// @param instance
var ins = argument0;

if (!instance_exists(ins))
{
	return -1;
}

var	spr = ins.sprite_index,
	xx = ins.x;

var xoff = sprite_get_xoffset(spr),
	spr_w = sprite_get_width(sprite_index);

return xx + (spr_w - xoff);
	
