/// @param instance
var ins = argument0;

if (!instance_exists(ins))
{
	return 0;
}

var	spr = ins.sprite_index,
	xx = ins.x;

var xoff = sprite_get_xoffset(spr);

return xx - xoff;
	
