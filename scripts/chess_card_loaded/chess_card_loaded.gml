/// @param side
/// @param order
var side = argument0,
	order = argument1;
with (WeaponChess)
{
	if (game_over)
		return false;
	
	var chess_type = chess_card_type[side,order],
		original_loadtime = chess_get_loadtime(chess_type),
		chess_loadtime = max(0, original_loadtime + chess_card_buffed_load_time[side,order]);
		
	
	return (chess_card_load_progress[side,order] >= chess_loadtime);
}
return false;