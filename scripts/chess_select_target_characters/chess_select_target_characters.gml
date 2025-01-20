/// @param modifier
/// @param runner
/// @param chess
var modifier = argument0,
	runner = argument1,
	chess = argument2,
	characters, 
	character_number = 0,
	runner_side = chess.side;
characters[character_number] = noone;
if (instance_exists(chess))
{
	switch (modifier)
	{
		case ChessTargetModifier.Ahead:
			#region 前方
			if (chess.side == WeaponChess.own_side)
			{
				with (Chess)
				{
					if (rank <= chess.rank + runner.target_number and row == chess.row)
					{
						characters[character_number] = id;
						character_number ++;
						if (character_number >= runner.target_number)
							return characters;
					}
				}
			}
			else
			{
				with (Chess)
				{
					if (rank >= chess.rank - runner.target_number and row == chess.row)
					{
						characters[character_number] = id;
						character_number ++;
						if (character_number >= runner.target_number)
							return characters;
					}
				}
			}
			#endregion
			break;
		case ChessTargetModifier.All:
			#region 所有
			with (Chess)
			{
				characters[character_number] = id;
				character_number ++;
				if (character_number >= runner.target_number)
					return characters;
			}
			#endregion
			break;
		case ChessTargetModifier.Chosen:
			#region 选定的
			characters[character_number] = runner.target_chess;
			character_number ++;
			if (character_number >= runner.target_number)
				return characters;
			#endregion
			break;
		case ChessTargetModifier.Enemy:
			#region 敌方
			with (Chess)
			{
				if (side != runner_side)
				{
					characters[character_number] = id;
					character_number ++;
					if (character_number >= runner.target_number)
						return characters;
				}
			}
			#endregion
			break;
		case ChessTargetModifier.Other:
			#region 其他
			with (Chess)
			{
				if (id != chess)
				{
					characters[character_number] = id;
					character_number ++;
					if (character_number >= runner.target_number)
						return characters;
				}
			}
			#endregion
			break;
		case ChessTargetModifier.Self:
			#region 友方
			with (Chess)
			{
				if (side == runner_side)
				{
					characters[character_number] = id;
					character_number ++;
					if (character_number >= runner.target_number)
						return characters;
				}
			}
			#endregion
			break;
		case ChessTargetModifier.Surrounding:
			#region 周围的
			with (Chess)
			{
				if (row <= chess.row +1 and row >= chess.row -1 and rank <= chess.rank + 1 and rank >= chess.rank +1)
				{
					characters[character_number] = id;
					character_number ++;
					if (character_number >= runner.target_number)
						return characters;
				}
			}
			#endregion
			break;
		case ChessTargetModifier.VerticallyAdjacent:
			#region 垂直相邻
			with (Chess)
			{
				if (row <= chess.row +1 and row >= chess.row -1 and rank == chess.rank)
				{
					characters[character_number] = id;
					character_number ++;
					if (character_number >= runner.target_number)
						return characters;
				}
			}
			#endregion
			break;
	}
}
return characters;