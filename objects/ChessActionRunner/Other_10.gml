/// @description 触发事件

if (instance_exists(owner))
{
	var play_animation = true,
		val;
	val[0] = value[0];
	val[1] = value[1];

	switch (action)
	{
		case ChessAction.ChangeCard:
		
			break;
		
		case ChessAction.ChangeFamiliarPosition:
		
			break;
		
		case ChessAction.DealDamage:
		
			break;
		
		case ChessAction.DestroyCharacter:
			#region 消灭角色
			var targets = chess_select_target(target,target_modifier,id,owner);
			for (var i = 0;i < array_length_1d(targets);i++)
			{
				with (targets[i])
				{
					chess_destroy(1);
				}
			}
			#endregion
			break;
		
		case ChessAction.GainEnergy:
			#region 获得机械能
			if (target_modifier = ChessTargetModifier.Self)
			{
				chess_add_energy(owner.side, value[0]);
			}
			else if (target_modifier = ChessTargetModifier.Enemy)
			{
				chess_add_energy(!owner.side, value[0]);
			}else
			{
				chess_add_energy(owner.side, value[0]);
				chess_add_energy(!owner.side, value[0]);
			}
		
		
			#endregion
			break;
		
		case ChessAction.GainAbility:
			#region 获得属性
			var targets = chess_select_target(target,target_modifier,id,owner);
			for (var i = 0;i < array_length_1d(targets);i++)
			{
				with (targets[i])
				{
					switch (val[0])
					{
						case ChessAttribute.MirrorShield:
							/*var no_create = mirror_shield;
							if (!no_create)
							{
								with (ChessBuff)
								{
									if (owner == targets[i] and buff_type == ChessAttribute.MirrorShield)
									{
										no_create = true;
									}
								}
							}
							if (!no_create)
							{
								chess_buff(id,ChessAttribute.MirrorShield,true)
							}*/
							mirror_shield = true;
							break;
					}
				}
			}
			break;
			#endregion
		
		case ChessAction.DestroyAbility:
			#region 摧毁属性
			var targets = chess_select_target(target,target_modifier,id,owner);
			for (var i = 0;i < array_length_1d(targets);i++)
			{
				/*
				with (ChessBuff)
				{
					if (owner == other.id and buff_type == val[0])
					{
						instance_destroy()
					}
				}*/
				with (targets[i])
				{
					for (var index = 0; index < ds_list_size(buffers);index++)
					{
						var list = ds_list_find_value(buffers,index),
							type = ds_list_find_value(list,0);
						if (type == val[0])
						{
							ds_list_delete(buffers,index)
						}
					}
					
					switch (val[0])
					{
						case ChessAttribute.Attack:
							break;
						case ChessAttribute.Health:
							break;
						case ChessAttribute.MirrorShield:
							mirror_shield = false;
							break;
						case ChessAttribute.Taunt:
							taunt = false;
							break;
						case ChessAttribute.Pounce:
							pounce = false;
							break;
						case ChessAttribute.Stealth:
							stealth = false;
							break;
					}
				}
				
			}
			break;
			#endregion
		case ChessAction.PassLoadtime:
		
			break;
		
		case ChessAction.RestoreHealth:
		
			break;
		
		case ChessAction.SensorYieldUp:
			if (value[0] >= 5)
			{
				animation = ChessAnimation.None;
				play_animation = false;
			}
			value[0]++;
		
			value[0] = min(5,value[0])
			if (value[0]>=5)
			{
				var targets = chess_select_target(target,target_modifier,id,owner);
				for (var i = 0;i < array_length_1d(targets);i++)
				{
					with (targets[i])
					{
						value[0]=25;
					}
				}
			}
			break;
	}
	previous_value[0] = value[0];
	previous_value[1] = value[1];

	if (play_animation = true)
	{
		var inserter = noone;
		if (event == ChessEvent.YourTurnStart or event == ChessEvent.EachTurnStart)
		{
			if (action == ChessAction.GainEnergy and instance_exists(inserter))
			{
				inserter = chess_animate_insert(inserter, 5, -210,ChessAnimation.Trigger,owner.image,id,0,0)
				inserter.insert_stop_animation = false;
			}
			else
			{
				inserter = chess_animate(-210,ChessAnimation.Trigger,owner.image,noone,id,0)
			}
			if (animation != ChessAnimation.None)
			{
				switch (animation)
				{
					case ChessAnimation.MoonPhase:
						chess_animate_insert(inserter, 30, -210 ,ChessAnimation.MoonPhase,owner.image,noone,id,0)
						break;
				}
			}
		}
	}
}