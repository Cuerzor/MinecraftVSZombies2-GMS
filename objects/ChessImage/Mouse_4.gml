if (instance_exists(obj) and debuted and WeaponChess.playing)
{
	if (WeaponChess.operable and !WeaponChess.game_over)
	{
		var able = true;
		if (!WeaponChess.free_operation)
		{
			able = (side == WeaponChess.own_side);
		}
		if (WeaponChess.pointing_type == ChessPointingType.None and able)
		{
			if (!unable_attack){
				if WeaponChess.playing{
					if type>0{
					    //Pickup
						if WeaponChess.pointing_type == ChessPointingType.None
						{
					        WeaponChess.pointing_from_type = type
							WeaponChess.pointing_from = obj;
							WeaponChess.pointing_type = ChessPointingType.Attack;
					    }
					}
				}
			}
			else
			{
				audio_play_sound(sndBuzzer,10,0)
				//TxtBoxes
				if (instance_exists(obj))
				{
					if (obj.attack_times >= obj.max_attack_times)
					{
						chess_show_advice(ChessAdvice.JobsDone);
					}else if (obj.attack_mode == ChessAttackMode.None)
					{
						chess_show_advice(ChessAdvice.UnableAttack);
					}
					else if (obj.in_dormancy)
					{
						chess_show_advice(ChessAdvice.NeedOneTurnPreparation);
					}else if (obj.attack <= 0)
					{
						chess_show_advice(ChessAdvice.NoAttack);
					}
				}
			}
		}
		#region 攻击
		else if (WeaponChess.pointing_type == ChessPointingType.Attack)
		{
			var source = WeaponChess.pointing_from, pickingClear = 0;
			
			if (source == obj)
			{
				pickingClear = 1;
				audio_play_sound(sndChessCancelAttack,10,0)
			}
			
			if (source.range_shape != ChessRangeShape.Circle)
			{
				#region 提示信息
				if (!can_be_attacked and source != obj)
				{
					chess_show_advice(unable_advice);
				}
				#endregion

				#region 进行攻击
	
	
			
				
				if (can_be_attacked and instance_exists(source)) {
					source.image.in_attacking = 1;
				
					chess_attack(source,obj)
				
					pickingClear = 1;
				}
				#endregion
			}
			
			#region 清除拿取物品
				if pickingClear
				{
					chess_pointing_clear()
					chess_ongoing_update()
				}
				#endregion
		}
		#endregion
	}
}