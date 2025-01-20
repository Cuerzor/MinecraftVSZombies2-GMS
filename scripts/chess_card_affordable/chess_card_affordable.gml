///@param side
///@param order
var side = argument0,
	order = argument1;
with (WeaponChess)
{
	if (game_over)
		return false;
	
	var chess_type = chess_card_type[side,order],
		original_price = chess_get_price(chess_type),
		chess_price = max(0, original_price + chess_card_buffed_price[side,order]);
	
	return (energy[side] >= chess_price);
}
return false;