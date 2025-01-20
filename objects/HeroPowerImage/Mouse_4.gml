if (instance_exists(obj))
{
	if (WeaponChess.operable and !WeaponChess.game_over and WeaponChess.playing)
	{
		var able = true;
		if (!WeaponChess.free_operation)
		{
			able = (obj.owner.side == WeaponChess.own_side);
		}
		if (WeaponChess.pointing_type == ChessPointingType.None and able)
		{
			if (usable){
				if type!= ChessHeroPowerType.None{
					if (chess_power_target(type) != ChessSpellTarget.None)
					{
						//Pickup
						if WeaponChess.pointing_type == ChessPointingType.None
						{
						    WeaponChess.pointing_from_type = type
							WeaponChess.pointing_from = obj;
							WeaponChess.pointing_type = ChessPointingType.HeroPower;
						}
					}
					else
					{
						#region 使用英雄技能
						chess_cards_update();
						chess_ongoing_update();
						used = true;
						chess_use_hero_power(obj, noone, 0)
						chess_cards_update();
						chess_ongoing_update();
						chess_game_over_update();
						#endregion
					}
				}
			}
			else
			{
				audio_play_sound(sndBuzzer,10,0)
				//TxtBoxes
				if (instance_exists(obj))
				{
					if (used)
						chess_show_advice(ChessAdvice.HeroPowerOnce);
					if (WeaponChess.energy[obj.owner.side] < cost)
						chess_show_advice(ChessAdvice.NotEnoughEnergy);
				}
			}
		}
	}
}