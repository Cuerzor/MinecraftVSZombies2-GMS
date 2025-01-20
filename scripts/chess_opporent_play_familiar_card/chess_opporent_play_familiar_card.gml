/// @param order
/// @param rank
/// @param row
var order = argument0,
	rank = argument1,
	row = argument2;

with (WeaponChess)
{
	var chess_type = chess_card_type[current_side,order],
		original_price = chess_get_price(chess_type),
		chess_price = original_price + chess_card_buffed_price[current_side,order];

	chess_price = max(0,chess_price);

	/*var familiar = familiar_create(chess_type, rank ,row, current_side, 1, chess_card_buffed_attack[order], chess_card_buffed_health[order]);
	var image = familiar_image_create(familiar);
	image.x = (order + 1)*48 + 24;
	image.y = -100;
	image.z = 36;*/
	var target = noone;
	with (ChessPlace)
	{
		if (rank == self.rank and row == self.row)
		{
			target = id;
		}
	}
	chess_play_card(current_side, order, target, true);
	chess_ongoing_update();
}