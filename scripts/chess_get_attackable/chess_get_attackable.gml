/// @param attacker
/// @param defender
var attacker = argument0,
	defender = argument1,
	attackable = false;
	
if (WeaponChess.game_over)
	return false;
	
if (instance_exists(attacker) and instance_exists(defender))
{
	
	attacker.unable_attack = chess_get_unable_attack(attacker)
	
	var attacker_able_to_attack = true,
		defender_able_to_be_attacked = true;
	
	attacker_able_to_attack = (attacker.attack > 0 and attacker.attack_mode != ChessAttackMode.None and !attacker.unable_attack and attacker.current_health > 0);
	
	if (attacker.range_shape != ChessRangeShape.Circle)
	{
		defender_able_to_be_attacked = ((!defender.stealth or attacker.attack_mode == ChessAttackMode.Melee) and defender.current_health > 0);
	}
	
	if (attacker_able_to_attack and defender_able_to_be_attacked)
	{
		#region 前方
		if(attacker.range_shape == ChessRangeShape.Ahead)
		{
			var allowed = true;
			if (attacker.object_index == Familiar and defender.object_index == Familiar)
			{
				allowed = (defender.row == attacker.row);
			}
			
			if (attacker != defender and attacker.side != defender.side and allowed) 
			{
				var in_range = 0;
				if (defender.side == ChessSide.Right)
				{
					if (defender.x > attacker.x)
					{
						if (defender.x <= attacker.x + (attacker.range*80 + 10)) 
							in_range = 1;
					}
					//嘲讽阻挡
					with (Chess)
					{
						var blocked = false;
						if (attacker.object_index == Familiar and object_index == Familiar)
						{
							blocked = (row == attacker.row);
						}
						if (taunt and x < defender.x and x > attacker.x and side == defender.side and id != defender.id and blocked)
						{
							in_range = 0;
						}
					}
				}
				else
				{
					if (defender.x < attacker.x)
					{
						if (defender.x >= attacker.x - (attacker.range*80 + 10)) 
							in_range = 1;
					}
					//嘲讽阻挡
					with (Chess)
					{
						var blocked = false;
						if (attacker.object_index == Familiar and object_index == Familiar)
						{
							blocked = (row == attacker.row);
						}
						if (taunt and x > defender.x and x < attacker.x and side == defender.side and id != defender.id and blocked)
						{
							in_range = 0;
						}
					}
				}
					
				if (in_range)
				{
					attackable = 1;
				}
			}
			
		}
		#endregion
		#region 圆中一个
		else if(attacker.range_shape == ChessRangeShape.OneInCircle)
		{
			var allowed = false;
			if (attacker.object_index == Familiar and defender.object_index == Hero)
			{
				if (defender.side == ChessSide.Right)
					allowed = attacker.rank == 8
				else if (defender.side == ChessSide.Left)
					allowed = attacker.rank == 1
			}
			else if (attacker.object_index == Familiar and defender.object_index == Familiar)
			{
				allowed = round(point_distance(attacker.rank,attacker.row,defender.rank,defender.row)) <= attacker.range
			}
			
			
			if (attacker != defender and attacker.side != defender.side and allowed) 
			{
				attackable = 1;
			}
		}
		#endregion
		#region 圆
		else if(attacker.range_shape == ChessRangeShape.Circle)
		{
			attackable = 1;
		}
		#endregion
	}
}
return attackable;