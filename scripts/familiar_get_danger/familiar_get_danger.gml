/// @param familiar
var familiar = argument0,
	attribute_danger = 0,
	total_danger = 0,
	attack_priority = 0;
if (familiar.attack_mode != ChessAttackMode.None and familiar.attack > 0)
{
	attribute_danger += familiar.attack * 100;
	if (familiar.high_frequency_pulse)
	{
		attribute_danger *= 4;
	}
	else if (familiar.pulse)
	{
		attribute_danger *= 2;
	}
	if (familiar.lifesteal)
	{
		attribute_danger *= 1.5;
	}
	if (familiar.range_shape == ChessRangeShape.Ahead)
	{
		if (familiar.range < 8)
			attribute_danger *= (1 - familiar.range/8);
	}
	else if (familiar.range_shape == ChessRangeShape.Circle)
	{
		attribute_danger *= (1 - familiar.range/4);
	}
	
	attribute_danger += 300 * familiar.wither;
}
attribute_danger += 50 * familiar.max_health;
if (familiar.taunt)
{
	attribute_danger += 20 * familiar.current_health;
}
else
{
	attribute_danger += -40 * familiar.current_health;
}

var action_danger = 0;
with (ChessActionRunner)
{
	if (owner == other.id)
	{
		switch (action)
		{
			case ChessAction.DealDamage:
				#region 造成伤害
				var targets = chess_select_target(target, target_modifier, id, familiar);
				var friendly_count = 0, enemy_count = 0;
				for (var i = 0; i < array_length_1d(targets); i ++)
				{
					if (targets[i].side == familiar.side)
					{
						friendly_count ++;
					}else
					{
						enemy_count ++;
					}
				}
				action_danger += value[0]*(enemy_count - friendly_count)*40;
				break;
				#endregion
			case ChessAction.DestroyCharacter:
				#region 消灭角色
				var targets = chess_select_target(target, target_modifier, id, familiar);
				var friendly_count = 0, enemy_count = 0;
				for (var i = 0; i < array_length_1d(targets); i ++)
				{
					if (targets[i].side == familiar.side)
					{
						friendly_count ++;
					}else
					{
						enemy_count ++;
					}
				}
				action_danger += value[0]*(enemy_count - friendly_count)*100;
				break;
				#endregion
			case ChessAction.GainEnergy:
				#region 获取机械能
				if (target_modifier == ChessTargetModifier.Self)
				{
					action_danger += value[0]/25*10;
				}
				else if (target_modifier == ChessTargetModifier.Enemy)
				{
					action_danger += value[0]/25*(-10);
				}
				break;
				#endregion
			case ChessAction.GainAbility:
				#region 获取能力
				var targets = chess_select_target(target, target_modifier, id, familiar);
				var friendly_danger = 0, enemy_danger = 0;
				for (var i = 0; i < array_length_1d(targets); i ++)
				{
					if (targets[i].side == familiar.side)
					{
						friendly_danger += targets[i].danger;
					}else
					{
						enemy_danger += targets[i].danger;
					}
				}
				switch (value[0])
				{
					case ChessAttribute.MirrorShield:
						action_danger += (enemy_danger - friendly_danger)*0.75;
						break;
				}
				break;
				#endregion
			case ChessAction.RestoreHealth:
				#region 恢复生命值
				var targets = chess_select_target(target, target_modifier, id, familiar);
				var friendly_count = 0, enemy_count = 0;
				for (var i = 0; i < array_length_1d(targets); i ++)
				{
					if (targets[i].side == familiar.side)
					{
						friendly_count ++;
					}else
					{
						enemy_count ++;
					}
				}
				action_danger += value[0]+(enemy_count - friendly_count)*30;
				break;
				#endregion
		}
		switch (event)
		{
			case ChessEvent.DamageDealt:
				#region 造成伤害时
				if (familiar.high_frequency_pulse)
				{
					action_danger *= 4;
				}
				else if (familiar.pulse)
				{
					action_danger *= 2;
				}
				break;
				#endregion
			case ChessEvent.DamageTaken:
				#region 受到伤害时
				attack_priority += action_danger;
				break;
				#endregion
			case ChessEvent.EachTurnEnd: case ChessEvent.EachTurnStart:
				#region 每个回合开始/结束
				attack_priority *=1.5;
				break;
				#endregion
			case ChessEvent.YourTurnStart:
				#region 你的回合开始
				attack_priority *=0.75;
				break;
				#endregion
			case ChessEvent.YourTurnEnd: case ChessEvent.Ongoing:
				#region 你的回合结束
				attack_priority *=1;
				break;
				#endregion
		}
	}
}
total_danger = attribute_danger + action_danger;

var attackable = false;
with (Familiar)
{
	if (side != familiar.side)
	{
		if (chess_get_attackable(id,familiar))
		{
			attackable = true;
			break;
		}
	}
}
if (!attackable)
{
	total_danger += 100;
}

return total_danger;