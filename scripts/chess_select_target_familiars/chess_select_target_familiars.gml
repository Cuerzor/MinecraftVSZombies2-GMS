/// @param modifier
/// @param runner
/// @param familiar
var modifier = argument0,
	runner = argument1,
	familiar = argument2,
	familiars, 
	familiar_number = 0,
	runner_side = familiar.side;
familiars[familiar_number] = noone;
if (instance_exists(familiar))
{
	switch (modifier)
	{
		case ChessTargetModifier.Ahead:
			#region 前方
			if (familiar.side == WeaponChess.own_side)
			{
				with (Familiar)
				{
					if (rank <= familiar.rank + runner.target_number and row == familiar.row)
					{
						familiars[familiar_number] = id;
						familiar_number ++;
						if (familiar_number >= runner.target_number)
							return familiars;
					}
				}
			}
			else
			{
				with (Familiar)
				{
					if (rank >= familiar.rank - runner.target_number and row == familiar.row)
					{
						familiars[familiar_number] = id;
						familiar_number ++;
						if (familiar_number >= runner.target_number)
							return familiars;
					}
				}
			}
			#endregion
			break;
		case ChessTargetModifier.All:
			#region 所有
			with (Familiar)
			{
				familiars[familiar_number] = id;
				familiar_number ++;
				if (familiar_number >= runner.target_number)
					return familiars;
			}
			#endregion
			break;
		case ChessTargetModifier.Chosen:
			#region 选定的
			familiars[familiar_number] = runner.target_chess;
			familiar_number ++;
			if (familiar_number >= runner.target_number)
				return familiars;
			#endregion
			break;
		case ChessTargetModifier.Enemy:
			#region 敌方
			with (Familiar)
			{
				if (side != runner_side)
				{
					familiars[familiar_number] = id;
					familiar_number ++;
					if (familiar_number >= runner.target_number)
						return familiars;
				}
			}
			#endregion
			break;
		case ChessTargetModifier.Other:
			#region 其他
			with (Familiar)
			{
				if (id != familiar)
				{
					familiars[familiar_number] = id;
					familiar_number ++;
					if (familiar_number >= runner.target_number)
						return familiars;
				}
			}
			#endregion
			break;
		case ChessTargetModifier.Self:
			#region 友方
			with (Familiar)
			{
				if (side == runner_side)
				{
					familiars[familiar_number] = id;
					familiar_number ++;
					if (familiar_number >= runner.target_number)
						return familiars;
				}
			}
			#endregion
			break;
		case ChessTargetModifier.Surrounding:
			#region 周围的
			with (Familiar)
			{
				if (row <= familiar.row +1 and row >= familiar.row -1 and rank <= familiar.rank + 1 and rank >= familiar.rank -1)
				{
					familiars[familiar_number] = id;
					familiar_number ++;
					if (familiar_number >= runner.target_number)
						return familiars;
				}
			}
			#endregion
			break;
		case ChessTargetModifier.VerticallyAdjacent:
			#region 垂直相邻
			with (Familiar)
			{
				if (row <= familiar.row +1 and row >= familiar.row -1 and rank == familiar.rank)
				{
					familiars[familiar_number] = id;
					familiar_number ++;
					if (familiar_number >= runner.target_number)
						return familiars;
				}
			}
			#endregion
			break;
	}
}
return familiars;