/// @param x
/// @param z
/// @param height
/// @param bullet
/// @param damage
/// @param xspeed
/// @param yspeed
/// @param zspeed
/// @param party

var bul_y = argument1 - argument2, bul = instance_create_depth(argument0, bul_y, 0, argument3);
with (bul)
{
	position_init(argument1, argument2)
}
bul.damage = argument4;
bul.xspeed = argument5;
bul.yspeed = argument6;
bul.zspeed = argument7;
bul.party = argument8;
return bul;