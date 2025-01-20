/// @param type
/// @param side
var count = 0,
	chess_type = argument0,
	chess_side = argument1;
with (Familiar)
{
	if (type == chess_type and side == chess_side)
	{
		count ++;
	}
}
return count;