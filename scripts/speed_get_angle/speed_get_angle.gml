/// @param xspeed
/// @param zspeed
/// @param yspeed
var xspd = argument0,
	zspd = argument1,
	yspd = argument2,
	
	
var spd = point_distance(0,0,xspd,zspd);

if (spd == 0)
{
	spd = 0.01;
}
var	dir = point_direction(0,0,xspd,zspd);
return dir + lengthdir_x(arctan(yspd/spd),dir);