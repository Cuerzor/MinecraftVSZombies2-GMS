/// @param start_rank
/// @param rank_length
/// @param direction
/// @param priority
/// @param argument0
/// @param argument1
var position,
	start_rank = argument[0],
	rank_length = argument[1],
	direct = argument[2],
	priority = argument[3],
	argu0 = 0,
	argu1 = 0;
if (priority == ChessLocationPriority.Danger)
{
	argu0 = ChessRangeShape.Ahead;
	argu1 = 9;
}
if (argument_count < 4)
{
	show_error("chess_ai_locate()中的参数数量小于4！",0)
}
if (argument_count > 4)
{
	argu0 = argument[4];
}
if (argument_count > 5)
{
	argu1 = argument[5];
}
with (WeaponChess)
{
	var place_rank = -4,
		place_row = -4,
		no_familiar,
		chess_rank,
		end_rank,
		in_range,
		max_danger = -100,
		max_danger_rank = -4,
		max_danger_row = -4;
	if (current_side == ChessSide.Left)
	{
		#region 左方
		chess_rank = start_rank;
		
		in_range = false;
		max_danger = -100;
		max_danger_rank = -4;
		max_danger_row = -4;
		
		if (direct == ChessLocationDirection.RearToFront)
		{
			end_rank = start_rank + rank_length - 1;
			in_range = chess_rank <= end_rank;
		}
		else if (direct == ChessLocationDirection.FrontToRear)
		{
			end_rank = start_rank - rank_length + 1;
			in_range = chess_rank >= end_rank;
		}
		
		
		if (priority == ChessLocationPriority.None)
		{
			#region 无优先度
			while (in_range)
			{
				for (var chess_row = 1;chess_row <= row_count;chess_row++)
				{
					
					no_familiar = true;
					with (Familiar)
					{
						if (rank == chess_rank and row == chess_row)
						{
							no_familiar = false;
							continue;
						}
					}
					if (no_familiar)
					{
						place_rank = chess_rank;
						place_row = chess_row;
						break;
					}
				}
				if (no_familiar)
					break;

				if (direct == ChessLocationDirection.RearToFront)
				{
					chess_rank ++;
					in_range = chess_rank <= end_rank;
				}
				else if (direct == ChessLocationDirection.FrontToRear)
				{
					chess_rank --;
					in_range = chess_rank >= end_rank;
				}
			}
			#endregion
		}
		else if (priority == ChessLocationPriority.Danger)
		{
			#region 危险度
			while (in_range)
			{
				for (var chess_row = 1;chess_row <= row_count;chess_row++)
				{
					no_familiar = true;
					with (Familiar)
					{
						if (rank == chess_rank and row == chess_row)
						{
							no_familiar = false;
						}
					}
					if (no_familiar)
					{
						var familiar_danger = 0;
						if (argu0 == ChessRangeShape.Ahead)
						{
							with (Familiar)
							{
								if (rank > chess_rank and rank <= chess_rank + argu1 and side != WeaponChess.current_side and row == chess_row)
								{
									familiar_danger += danger;
								}
							}
								
							if (familiar_danger > max_danger)
							{
								max_danger = familiar_danger;
								max_danger_rank = chess_rank;
								max_danger_row = chess_row;
							}
						}
					}
				}
				
				if (direct == ChessLocationDirection.RearToFront)
				{
					chess_rank ++;
					in_range = chess_rank <= end_rank;
				}
				else if (direct == ChessLocationDirection.FrontToRear)
				{
					chess_rank --;
					in_range = chess_rank >= end_rank;
				}
			}
			place_rank = max_danger_rank;
			place_row = max_danger_row;
			#endregion
		}
		#endregion
	}
	else if (current_side == ChessSide.Right)
	{
		#region 右方
		chess_rank = 9-start_rank;
		
		in_range = false;
		if (direct == ChessLocationDirection.RearToFront)
		{
			end_rank = (9-start_rank) - rank_length + 1;
			in_range = chess_rank >= end_rank;
		}
		else if (direct == ChessLocationDirection.FrontToRear)
		{
			end_rank = (9-start_rank) + rank_length - 1;
			in_range = chess_rank <= end_rank;
		}
		
		
		if (priority == ChessLocationPriority.None)
		{
			#region 无优先度
			while (in_range)
			{
				for (var chess_row = 1;chess_row <= row_count;chess_row++)
				{
					
					no_familiar = true;
					with (Familiar)
					{
						if (rank == chess_rank and row == chess_row)
						{
							no_familiar = false;
							continue;
						}
					}
					if (no_familiar)
					{
						place_rank = chess_rank;
						place_row = chess_row;
						break;
					}
				}
				if (no_familiar)
					break;
					
				if (direct == ChessLocationDirection.RearToFront)
				{
					chess_rank --;
					in_range = chess_rank >= end_rank;
				}
				else if (direct == ChessLocationDirection.FrontToRear)
				{
					chess_rank ++;
					in_range = chess_rank <= end_rank;
				}
			}
			#endregion
		}
		else if (priority == ChessLocationPriority.Danger)
		{
			#region 危险度
			while (in_range)
			{
				for (var chess_row = 1;chess_row <= row_count;chess_row++)
				{
					no_familiar = true;
					with (Familiar)
					{
						if (rank == chess_rank and row == chess_row)
						{
							no_familiar = false;
						}
					}
					if (no_familiar)
					{
						var familiar_danger = 0;
						if (argu0 == ChessRangeShape.Ahead)
						{
							with (Familiar)
							{
								if (rank < chess_rank and rank >= chess_rank - argu1 and side != WeaponChess.current_side and row == chess_row)
								{
									familiar_danger += danger;
								}
							}
								
							if (familiar_danger > max_danger)
							{
								max_danger = familiar_danger;
								max_danger_rank = chess_rank;
								max_danger_row = chess_row;
							}
						}
					}
				}
				
				if (direct == ChessLocationDirection.RearToFront)
				{
					chess_rank --;
					in_range = chess_rank >= end_rank;
				}
				else if (direct == ChessLocationDirection.FrontToRear)
				{
					chess_rank ++;
					in_range = chess_rank <= end_rank;
				}
			}
			place_rank = max_danger_rank;
			place_row = max_danger_row;
			#endregion
		}
		#endregion
	}
	position[0] = place_rank;
	position[1] = place_row;
}
return position;
