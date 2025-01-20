event_inherited()
/*
if (instance_exists(obj) and debuted)
{
	if (WeaponChess.operable)
	{
		#region 使用法术
		if (WeaponChess.pointing_type == ChessPointingType.Spell)
		{
			var spell_type = WeaponChess.pointing_from_type;
			if (chess_spell_target(spell_type) == ChessSpellTarget.AllFamiliar
				or (chess_spell_target(spell_type) == ChessSpellTarget.FriendlyFamiliar and side == WeaponChess.own_side))
			{
				chess_play_card(WeaponChess.own_side, handing_from.order);
				#region 吞噬者
				if spell_type == ChessType.Devourer{
					chess_animate(-210,ChessAnimation.DoubleSaw,noone,id,0,0)
					with (obj)
					{
						chess_destroy(1)
					}
					pickingClear = true;
				}
				#endregion 
			}
			#region 清除拿取物品
			if pickingClear{
				chess_ongoing_update();
				chess_game_over_update();
			}
			#endregion
		}
		#endregion
	}
}