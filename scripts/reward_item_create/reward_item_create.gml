/// @param x
/// @param z
/// @param height
/// @param certain
var mon=irandom(999),xx = argument0,zz = argument1, hh = argument2, certain = argument3;
if (certain)
{
	mon = irandom(120);
}
if mon<100 {
	item_create(xx,zz,hh,Emerald)
}
if mon>=100 and mon<120 {
	item_create(xx,zz,hh,Ruby)
}
if mon=120 {
	item_create(xx,zz,hh,Diamond)
}