event_inherited()
var pickingClear = 0,
	handing_from = WeaponChess.pointing_from;
if (instance_exists(obj) and debuted)
{
	if (WeaponChess.operable and !WeaponChess.game_over)
	{
		#region 使用法术
		if (WeaponChess.pointing_type == ChessPointingType.Spell)
		{
			var spell_type = WeaponChess.pointing_from_type;
			if (chess_spell_target(spell_type) == ChessSpellTarget.AllFamiliar or 
				chess_spell_target(spell_type) == ChessSpellTarget.FriendlyFamiliar or 
				chess_spell_target(spell_type) == ChessSpellTarget.EnemyFamiliar)
			{
				if (can_be_attacked)
				{
					chess_cards_update();
					chess_pointing_clear();
					chess_ongoing_update();
					chess_play_spell(handing_from.order, obj,0)
					pickingClear = true;
					chess_game_over_update();
				}
				else
				{
					chess_show_advice(unable_advice);
				}
			}
			#region 清除拿取物品
			if pickingClear
			{
				chess_ongoing_update();
				chess_game_over_update();
			}
			#endregion
		}
		#endregion
		#region 使用英雄技能
		else if (WeaponChess.pointing_type == ChessPointingType.HeroPower)
		{
			var power_type = WeaponChess.pointing_from_type;
			if (chess_power_target(power_type) == ChessSpellTarget.AllFamiliar or 
				chess_power_target(power_type) == ChessSpellTarget.FriendlyFamiliar or 
				chess_power_target(power_type) == ChessSpellTarget.EnemyFamiliar)
			{
				if (can_be_attacked)
				{
					chess_cards_update();
					chess_pointing_clear();
					chess_ongoing_update();
					handing_from.image.used = true;
					chess_use_hero_power(handing_from, obj, 0)
					pickingClear = true;
					chess_game_over_update();
				}
				else
				{
					chess_show_advice(unable_advice);
				}
			}
			#region 清除拿取物品
			if pickingClear
			{
				chess_ongoing_update();
				chess_game_over_update();
			}
			#endregion
		}
		#endregion
	}
}