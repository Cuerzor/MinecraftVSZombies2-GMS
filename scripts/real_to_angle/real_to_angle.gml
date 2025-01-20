/// @param val

var val = argument0;
while (val < 0)
{
	val += 360;
}
val = val mod 360;

return val;