///@param side
///@param card_pos
///@param target
///@param show_preview
var side = argument0,
	card_pos = argument1,
	target = argument2,
	show_preview = argument3;
	
with (WeaponChess)
{
	if (game_over)
		exit;
		
	var chess_type = chess_card_type[side,card_pos],
		original_price = chess_get_price(chess_type),
		chess_price = original_price + chess_card_buffed_price[side,card_pos];
	energy[side] -= chess_price;
	
	
	for (var i = 0; i < ds_list_size(discount_list); i++)
	{
		var discount_infinity = false,
			discount_times = 0;
		var map = ds_list_find_value(discount_list,i);
		discount_infinity = ds_map_find_value(map, "infinity");
		discount_times = ds_map_find_value(map, "times");
			
		if (!discount_infinity)
		{
			discount_times --;
			ds_map_set(map, "times", discount_times);
			if (discount_times <= 0)
			{
				ds_list_delete(discount_list, i);
			}
		}
	}
	chess_animate(0,ChessAnimation.EnergyCost,noone,noone,chess_price,side);
	chess_use_card(side, card_pos, target, show_preview);
}

chess_cards_update();
chess_pointing_clear();
chess_ongoing_update();
chess_game_over_update();