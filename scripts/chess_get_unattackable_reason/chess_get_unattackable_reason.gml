/// @param attacker
/// @param defender

var attacker = argument0,
	defender = argument1;
	
if (instance_exists(attacker) and instance_exists(defender) )
{
	if (attacker != defender and attacker.side != defender.side)
	{
		with (attacker)
		{
			if (attack_times >= max_attack_times )
				return ChessAdvice.JobsDone;
			if (attack_mode == ChessAttackMode.None)
				return ChessAdvice.UnableAttack;
			if (attack <= 0 and attack_mode != ChessAttackMode.Destruction and attack_mode != ChessAttackMode.Special) 
				return ChessAdvice.NoAttack;
				
			if (object_index == Familiar)
			{
				if (in_dormancy and !pounce) 
					return ChessAdvice.NeedOneTurnPreparation;
			}
		}
		if(attacker.range_shape == ChessRangeShape.Ahead)
		{
			#region 前方
			if (attacker.object_index == Familiar and defender.object_index == Familiar)
			{
				if (defender.row != attacker.row)
				{
					return ChessAdvice.OutOfRange;
				}
			}
			
			var in_range = 0;
			if (defender.side == ChessSide.Right)
			{
				if (defender.x > attacker.x)
				{
					if (defender.x <= attacker.x + (attacker.range*80 + 10)) 
						in_range = 1;
				}
				
				if (!in_range)
					return ChessAdvice.OutOfRange;
					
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
						return ChessAdvice.BehindTaunt;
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
				
				if (!in_range)
					return ChessAdvice.OutOfRange;
				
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
						return ChessAdvice.BehindTaunt;
					}
				}
			}
			#endregion
		}
		else if(attacker.range_shape == ChessRangeShape.OneInCircle)
		{
			if (point_distance(attacker.x,attacker.z,defender.x,defender.z) >= 40+80*attacker.range) 
			{
				return ChessAdvice.OutOfRange;
			}
		}
		else if(attacker.range_shape == ChessRangeShape.Circle)
		{
			return ChessAdvice.Unknown;
		}
		
		if (defender.stealth)
			return ChessAdvice.Stealth;
	}
	else
	{
		if (attacker.side != defender.side)
		{
			return ChessAdvice.ChooseAnEnemy;
		}
	}
}
return ChessAdvice.Unknown;