//show_message("AI开始执行")
with (Familiar)
{
	danger = familiar_get_danger(id);
}
var self_danger = 0;
with (Hero)
{
	danger = 300;
	if (current_health <= 12)
		danger = 600;
	if (side == other.current_side)
		self_danger = danger;
}

with (WeaponChess)
{
	var card_list = ds_list_create();
	for (var i = 0; i < WeaponChess.max_card_number_in_hand; i++)
	{
		for (var card = 0; card < ChessType.Length; card++)
		{
			if (chess_card_type[current_side,i] == card)
			{
				ds_list_add(card_list, card)
				break;
			}
		}
	}
	
	var no_action_done;
	do 
	{
		no_action_done = true;
		#region 放置生产者
		if (chess_ai_play_card(ChessType.Furnace, card_list))
		{
			no_action_done = false;
		}
		if (chess_ai_play_card(ChessType.MoonlightSensor, card_list))
		{
			no_action_done = false;
		}
	
		#endregion
		#region 放置黑曜石
		if (chess_ai_play_card(ChessType.Obsidian, card_list))
		{
			no_action_done = false;
		}
		#endregion
		
		#region 吞噬者
		if (chess_ai_play_card(ChessType.Devourer, card_list))
		{
			no_action_done = false;
		}
		#endregion
		#region 放置发射器
		if (chess_ai_play_card(ChessType.Dispenser, card_list))
		{
			no_action_done = false;
		}
		#endregion
		#region 放置冲击活塞
		if (chess_ai_play_card(ChessType.Impiston, card_list))
		{
			no_action_done = false;
		}
		#endregion
		
		
		#region 放置小型发射器
		if (chess_ai_play_card(ChessType.SmallDispenser, card_list))
		{
			no_action_done = false;
		}
		#endregion
		
		#region 攻击
		//确认攻击名单
	
		with (Familiar)
		{
			if (side == WeaponChess.current_side)
			{
			
				var max_danger = -100,
					max_danger_defender = noone;
				with (Chess)
				{
					if (chess_get_attackable(other.id,id) and danger >= max_danger)
					{
						max_danger = danger;
						max_danger_defender = id;
					}
				}
				if (instance_exists(max_danger_defender))
				{
					if (side == WeaponChess.current_side and chess_get_attackable(id,max_danger_defender))
					{
						chess_attack(id,max_danger_defender)
						no_action_done = false;
					}
				}
			}
		}
	
		/*
		with (Familiar)
		{
			if (side != WeaponChess.current_side and danger >= self_danger)
			{
				defender_list[defender_number] = id;
				defender_number ++;
			}
		}*/
	
	#endregion
		#region 近战移动
	
		with (Familiar)
		{
			if (side == WeaponChess.current_side and attack_mode == ChessAttackMode.Melee and movable and !(attack_times > max_attack_times))
			{
				var max_danger = -100,
					max_danger_rank = -4,
					max_danger_row = -4,
					origin_row = row,
					origin_rank = rank;
				for (var place_rank = 1;place_rank <= 8;place_rank ++)
				{
					for (var place_row = 1;place_row <= WeaponChess.row_count;place_row ++)
					{
						row = origin_row;
						rank = origin_rank;
						if (chess_get_movable(id, place_rank,place_row))
						{
							row = place_row;
							rank = place_rank;
							var place_danger = -200;
							with (Chess)
							{
								if (side != other.side)
								{
									if (chess_get_attackable(other.id,id))
									{
										if (place_danger <= 0)
										{
											place_danger = 0;
										}
										place_danger += danger;
									}
								}
							}
							if (place_danger >= max_danger)
							{
								max_danger = place_danger;
								max_danger_rank = place_rank;
								max_danger_row = place_row;
							}
						}
					}
				}
				row = origin_row;
				rank = origin_rank;
				
				
				if (max_danger >= 0 and chess_get_movable(id, max_danger_rank,max_danger_row))
				{
					if (side == WeaponChess.current_side)
					{
						familiar_move(id,max_danger_rank,max_danger_row)
						no_action_done = false;
					}
				}
			}
		}
	
		/*
		with (Familiar)
		{
			if (side != WeaponChess.current_side and danger >= self_danger)
			{
				defender_list[defender_number] = id;
				defender_number ++;
			}
		}*/
	
	#endregion
	
	}until (no_action_done == true)
	ds_list_destroy(card_list);
}
