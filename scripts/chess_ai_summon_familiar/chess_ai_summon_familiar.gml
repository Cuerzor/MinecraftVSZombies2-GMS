///@param type
///@param card_list
///@param card_pos

var type = argument0,
	card_list = argument1,
	card_pos = argument2,
	done = false;

//额外循环条件
var able = true;
switch (type)
{
	case ChessType.SmallDispenser:
	case ChessType.Dispenser:
	case ChessType.Obsidian:
		able = (chess_familiar_number_side(type,current_side) < WeaponChess.row_count);
		break;
	case ChessType.Furnace:
	case ChessType.MoonlightSensor:
		able = (chess_familiar_number_side(ChessType.Furnace,current_side) + chess_familiar_number_side(ChessType.MoonlightSensor,current_side) < WeaponChess.row_count )
		break;
	case ChessType.Impiston:
		able = (chess_familiar_number_side(type,current_side) < 2 and energy[current_side] > 75);
		break;
}
			
while (chess_card_playable(current_side,card_pos) and able)
{
	//自定义定位参数
	var start_rank = 1,
		rank_length = 1,
		locate_direction = ChessLocationDirection.FrontToRear,
		priority = ChessLocationPriority.None,
		value0 = ChessRangeShape.Ahead,
		value1 = 9;
					
	switch (type)
	{
		case ChessType.SmallDispenser:
			start_rank = 3;
			rank_length = 1;
			locate_direction = ChessLocationDirection.FrontToRear;
			priority = ChessLocationPriority.Danger;
			value1 = 3;
			break;
		case ChessType.MoonlightSensor:
			start_rank = 1;
			rank_length = 2;
			locate_direction = ChessLocationDirection.RearToFront;
			priority = ChessLocationPriority.None;
			break;
		case ChessType.Obsidian:
			start_rank = 4;
			rank_length = 1;
			locate_direction = ChessLocationDirection.FrontToRear;
			priority = ChessLocationPriority.Danger;
			break;
		case ChessType.Impiston:
		case ChessType.Dispenser:
			start_rank = 2;
			rank_length = 2;
			locate_direction = ChessLocationDirection.RearToFront;
			priority = ChessLocationPriority.Danger;
			break;
	}
				
	// 开始定位
	var card_position = chess_ai_locate(start_rank, rank_length, locate_direction, priority, value0, value1)
	if (card_position[0] > 0 and card_position[1] > 0)
	{
		chess_opporent_play_familiar_card(card_pos,card_position[0],card_position[1]);
		done = true;
	}
	else
	{
		break;
	}
}
return done;