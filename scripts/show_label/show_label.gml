/// @param category
/// @param type
/// @param x
/// @param y
/// @param [optional]
var category = 1,typ = 1,xx = 0,yy = 0,optional = 0;
if (argument_count >= 1)
{
	category = argument[0];
}
if (argument_count >= 2)
{
	typ = argument[1];
}
if (argument_count >= 3)
{
	xx = argument[2];
}
if (argument_count >= 4)
{
	yy = argument[3];
}
if (argument_count >= 5)
{
	optional = argument[4];
}
with (Label)
{
	showLabel=true;
	showType=category
	type=typ
	obj_x=xx
	obj_y=yy;
	if (category == 1)
		command = optional;
	else if (category == 3)
		rumour_card_state = optional;
}