/// @param x
/// @param y
/// @param depth
/// @param type
/// @param xspeed
/// @param yspeed
/// @param xscale
/// @param yscale
var xx = argument0,yy = argument1,dpth = argument2,ty = argument3,xsp = argument4,ysp = argument5,
	xsc = argument6,ysc = argument7;
var par = instance_create_depth(xx,yy, dpth, ChessParticle);
with (par)
{
	type = ty;
	xspeed = xsp;
	yspeed = ysp;
	image_xscale = xsc;
	image_yscale = ysc;
}
return par;