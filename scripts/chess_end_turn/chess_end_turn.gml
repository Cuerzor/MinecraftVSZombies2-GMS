var side = argument0;

if (WeaponChess.game_over)
	exit;
	
with (WeaponChess)
{
	for (var i = 0; i < ds_list_size(discount_list); i++)
	{
		var discount_side = ChessSide.Left,
			discount_turns = 0;
		var map = ds_list_find_value(discount_list,i);
		discount_side = ds_map_find_value(map, "side");
		discount_turns = ds_map_find_value(map, "turns");
		
		if (discount_turns != -1 and side == discount_side)
		{
			discount_turns --;
			ds_map_set(map, "turns", discount_turns);
			if (discount_turns <= 0)
			{
				ds_list_delete(discount_list, i);
			}
		}
	}
}
chess_cards_update();
chess_ongoing_update();
chess_game_over_update();