/// @param type
/// @param card_list
var type = argument0,
	card_list = argument1,
	done = false;

//额外条件
var play_condition = true;

switch (type)
{
	case ChessType.SmallDispenser:
	case ChessType.MoonlightSensor:
		play_condition = (WeaponChess.time == 0);
		break;
	case ChessType.Furnace:
		play_condition = (WeaponChess.time == 1);
		break;
}


if (ds_list_find_index(card_list,type) >= 0 and play_condition)
{
	for (var card_pos = 0 ;card_pos < ds_list_size(card_list);card_pos++)
	{
		if (card_list[| card_pos] == type)
		{
			var original_price = chess_get_price(type),
				chess_price = max(0, original_price + chess_card_buffed_price[current_side,card_pos]);
			with (HeroPower)
			{
				while (chess_price > 0 and chess_card_loaded(other.current_side,card_pos) and owner.side == WeaponChess.current_side and ChessHeroPowerType.Knowledge and !used and cost < 25)
				{
					chess_use_hero_power(id,noone,true);
					chess_price = max(0, original_price + other.chess_card_buffed_price[other.current_side,card_pos]);
				}
			}
			
			if (type == ChessType.Devourer)
			{
				if (chess_card_playable(current_side, card_pos))
				{
					var max_danger = 300,
						max_danger_defender = noone;
					with (Familiar)
					{
						if (side != WeaponChess.current_side and danger >= max_danger and chess_get_castable(type, id))
						{
							max_danger = danger;
							max_danger_defender = id;
						}
					}
					if (instance_exists(max_danger_defender))
					{
						chess_play_spell(card_pos, max_danger_defender,1);
						done = true;
					}
				}
			}
			else
			{
				done = chess_ai_summon_familiar(type, card_list, card_pos);
			}
		}
	}
}
return done;