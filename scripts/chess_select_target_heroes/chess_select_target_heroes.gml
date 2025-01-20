/// @param modifier
/// @param runner
/// @param hero
var modifier = argument0,
	runner = argument1,
	hero = argument2,
	heroes, 
	hero_number = 0,
	runner_side = hero.side;
heroes[hero_number] = noone;
if (instance_exists(hero))
{
	switch (modifier)
	{
		case ChessTargetModifier.All:
			#region 所有
			with (Hero)
			{
				heroes[hero_number] = id;
				hero_number ++;
				if (hero_number >= runner.target_number)
					return heroes;
			}
			#endregion
			break;
		case ChessTargetModifier.Chosen:
			#region 选定的
			heroes[hero_number] = runner.target_chess;
			hero_number ++;
			if (hero_number >= runner.target_number)
				return heroes;
			#endregion
			break;
		case ChessTargetModifier.Enemy:
			#region 敌方
			with (Hero)
			{
				if (side != runner_side)
				{
					heroes[hero_number] = id;
					hero_number ++;
					if (hero_number >= runner.target_number)
						return heroes;
				}
			}
			#endregion
			break;
		case ChessTargetModifier.Other:
			#region 其他
			with (Hero)
			{
				if (id != hero)
				{
					heroes[hero_number] = id;
					hero_number ++;
					if (hero_number >= runner.target_number)
						return heroes;
				}
			}
			#endregion
			break;
		case ChessTargetModifier.Self:
			#region 友方
			with (Hero)
			{
				if (side == runner_side)
				{
					heroes[hero_number] = id;
					hero_number ++;
					if (hero_number >= runner.target_number)
						return heroes;
				}
			}
			#endregion
			break;
	}
}
return heroes;