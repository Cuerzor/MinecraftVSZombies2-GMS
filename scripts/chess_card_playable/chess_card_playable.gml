/// @param side
/// @param order
var side = argument0,
	order = argument1;
with (WeaponChess)
{
	if (game_over)
		return false;

	return (chess_card_affordable(side,order) and chess_card_loaded(side,order));
}
return false;