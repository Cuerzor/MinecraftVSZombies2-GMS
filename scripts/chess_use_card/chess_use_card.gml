///@param side
///@param card_pos
///@param target
///@param show_preview
var side = argument0,
	card_pos = argument1,
	target = argument2,
	show_preview = argument3;
	
with (WeaponChess)
{
	chess_card_load_progress[side,card_pos] = 0;
	used_cards_count[side] ++;
	var card_count_pluser_animator = chess_animate(-200,ChessAnimation.AddCardsCount,noone,noone,side,0);
	
	
	#region 使用卡牌
	var card_type = chess_card_type[side,card_pos],
		card_buffed_attack = chess_card_buffed_attack[side,card_pos],
		card_buffed_health = chess_card_buffed_health[side,card_pos],
		original_price = chess_get_price(card_type),
		chess_price = original_price + chess_card_buffed_price[side,card_pos];
	
	var standing_familiar = noone,
		standing_type = ChessType.None,
		play_rank = 0,
		play_row = 0;
	
	if (instance_exists(target) and target.object_index != Hero)
	{
		play_rank = target.rank;
		play_row = target.row;
	}
	
	
	with (Familiar)
	{
		if (rank == play_rank and row == play_row)
		{
			standing_familiar = id;
			standing_type = type;
		}
	}
	
	if (chess_get_card_type(card_type) == ChessCardType.Familiar)
	{
		//驱动发射器
		if (card_type=14 and standing_type == ChessType.Drivenser)
		{
			with (standing_familiar)
			{
				chess_buff(id, ChessAttribute.Attack, 3);
				chess_animate(-210,ChessAnimation.MechanismUpgrade,id,noone,0,0)
			}
		}
		//一般器械
		else if (card_type<101 and standing_type=0)
		{
			var familiar = familiar_create(card_type, play_rank , play_row, side, 1, card_buffed_attack, card_buffed_health);
			var image = familiar_image_create(familiar);
			image.x = card_pos * 48 + 48 + 24;
			image.z = 36;
			if (side == own_side)
			{
				chess_animate_realtime(-830,ChessAnimation.PlayingFamiliarCard,image, noone, show_preview, chess_price)
				card_count_pluser_animator.playing = true;
				audio_play_sound(sndChessFamiliarSummon,10,0)
			}
			else
			{
				chess_animate(-830,ChessAnimation.PlayingFamiliarCard,image, noone, show_preview, chess_price)
			}
			familiar_detect_place(familiar);
		}
		/*//紫卡
		else if handing_type>100 
		{
			var base_weapon,w;
			switch(handing_type)
			{
				case 101: wpn=Snipenser;base_weapon=Dispenser
				break;
				case 102: wpn=AntiGravityBlock;base_weapon=GravityBlock
				break;
				case 103: wpn=GoldenDropper;base_weapon=WoodenDropper
				break;
				case 115: wpn=DiamondSpikes;base_weapon=SpikeBlock
				break;
			}
    
			with (base_weapon) 
			if roomPlace=other.id{
				HP=0
				deathReason=2
				dead = 1;
				w=instance_create_depth(x,y,0,wpn)
				w.row=other.row
				w.roomPlace=other.id
				with w position_init(other.z,other.height)
            
			}
			pickingClear=1
		}*/
		
	}
	else if (chess_get_card_type(card_type) == ChessCardType.Spell)
	{
		var inserter = noone;
		if (show_preview)
		{
			inserter = chess_animate(-1100,ChessAnimation.ShowCardPreview,noone,target.image,chess_price,card_type);
		}
	
		switch (card_type) 
		{
			case ChessType.MineTNT:
				#region 地雷TNT
				if (instance_exists(inserter))
				{
					chess_animate_insert(inserter, 45, 0, ChessAnimation.LayingMine,target,noone,0,0)
				}
				else
				{
					chess_animate(0, ChessAnimation.LayingMine,target,noone,0,0)
				}
				
				with (target)
				{
					mined = true;
				}
				#endregion 
				break;
			case ChessType.Devourer:
				#region 吞噬者
				if (instance_exists(inserter))
				{
					chess_animate_insert(inserter, 45,-210,ChessAnimation.DoubleSaw,noone,target.image,0,0)
				}
				else
				{
					chess_animate(-210,ChessAnimation.DoubleSaw,noone,target.image,0,0)
				}
				with (target)
				{
					chess_destroy(1);
				}
				break;
				#endregion 
		}
	}
	#endregion
	
	if (used_cards_count[side] > fatigue_limit)
	{
		var hero = noone;
		with (Hero)
		{
			if (self.side == side)
			{
				hero = id;
			}
		}
		if (instance_exists(hero))
		{
			var dmg = used_cards_count[side] - fatigue_limit;
			chess_deal_damage(noone, hero, dmg, noone)
			chess_animate(-200,ChessAnimation.Fatigue,noone,hero.image,dmg,0)
		}
	}
}

chess_cards_update();
chess_pointing_clear();
chess_ongoing_update();
chess_game_over_update();