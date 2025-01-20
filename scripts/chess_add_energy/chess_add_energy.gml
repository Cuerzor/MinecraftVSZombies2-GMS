/// @param side
/// @param value
var side = argument0,
	value = argument1;

if (WeaponChess.game_over)
	exit;
with (WeaponChess)
{
	energy[side] += value;
}
chess_game_over_update();