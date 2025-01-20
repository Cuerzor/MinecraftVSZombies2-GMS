with (WeaponChess)
{
	for (var i = 0; i < max_card_number_in_hand; i++)
	{
		chess_card_buffed_price[ChessSide.Left,i] = 0;
		chess_card_buffed_price[ChessSide.Right,i] = 0;
	}
	for (var i = 0; i < ds_list_size(discount_list); i++)
	{
		var discount_side = ChessSide.Left,
			discount_value = 0,
			discount_percent = false,
			discount_familiar = false,
			discount_spell = false,
			discount_weapon = false,
			discount_turns = 0,
			discount_infinity = false,
			discount_times = 0;
		var map = ds_list_find_value(discount_list,i);
		discount_side = ds_map_find_value(map, "side");
		discount_value = ds_map_find_value(map, "value");
		discount_percent = ds_map_find_value(map, "is_percent");
		discount_familiar = ds_map_find_value(map, "familiar_able");
		discount_spell = ds_map_find_value(map, "spell_able");
		discount_weapon = ds_map_find_value(map, "weapon_able");
		discount_turns = ds_map_find_value(map, "turns");
		discount_infinity = ds_map_find_value(map, "infinity");
		discount_times = ds_map_find_value(map, "times");
			
		if (discount_turns <= 0 or (discount_times <= 0 and !discount_infinity))
		{
			ds_list_delete(discount_list, i);
			continue;
		}
			
		for (var discount_order = 0; discount_order < max_card_number_in_hand; discount_order++)
		{
			var card_type = chess_get_card_type(chess_card_type[discount_side,discount_order]);
			if ((card_type == ChessCardType.Familiar and discount_familiar) or 
				(card_type == ChessCardType.Spell and discount_spell) or
				(card_type == ChessCardType.Weapon and discount_weapon))
			{
				if (!discount_percent)
				{
					chess_card_buffed_price[discount_side,discount_order] -= discount_value;
				}
			}
		}
	}
}

with (ChessCard)
{
	var side = WeaponChess.own_side;
	type				= WeaponChess.chess_card_type[side,order];
	buffed_attack		= WeaponChess.chess_card_buffed_attack[side,order];
	buffed_health		= WeaponChess.chess_card_buffed_health[side,order];
	buffed_price		= WeaponChess.chess_card_buffed_price[side,order];
	buffed_load_time	= WeaponChess.chess_card_buffed_load_time[side,order];
	command				= WeaponChess.chess_card_command[side,order];
	original_price		= chess_get_price(type);
	base_attack			= chess_get_attack(type);
	base_health			= chess_get_health(type);
	base_load_time		= chess_get_loadtime(type);
	display_price		= max(0,original_price + buffed_price);
	display_attack		= max(0,base_attack + buffed_attack);
	display_health		= max(0,base_health + buffed_health);
	display_load_time	= max(0,base_load_time + buffed_load_time - WeaponChess.chess_card_load_progress[side,order]);
}