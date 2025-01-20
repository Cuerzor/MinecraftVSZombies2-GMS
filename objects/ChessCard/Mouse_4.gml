var able = true;
if (!WeaponChess.free_operation)
{
	able = (WeaponChess.display_current_side == WeaponChess.own_side)
}
if WeaponChess.playing{
	if clickable and able and !WeaponChess.game_over{

	
		if type>0{
		    //Pickup
			if WeaponChess.pointing_type == ChessPointingType.None
			{
		        WeaponChess.pointing_from_type = type
				WeaponChess.pointing_from = id;
				if (chess_get_card_type(type) == ChessCardType.Spell)
				{
					WeaponChess.pointing_type = ChessPointingType.Spell;
				}
				else
				{
					WeaponChess.pointing_type = ChessPointingType.Familiar;
				}
		        audio_play_sound(sndPick,10,0)
		    }
			//Cancel
		    else if (WeaponChess.pointing_type == ChessPointingType.Familiar or WeaponChess.pointing_type == ChessPointingType.Spell)
			{
		        WeaponChess.pointing_clear = 1;
		        audio_play_sound(sndTap,10,0)
		    }
		}
	}

	else
	{
		audio_play_sound(sndBuzzer,10,0)
		//TxtBoxes
		var suc;
		suc=0

		if reloaded=0{
			//suc=show_text_box(1,0,90)
			if suc LevelMain.NOTIME=1
		}else if energy_enough=0{
			//suc=show_text_box(2,0,90)
			if suc LevelMain.NOME=1
		}
	}


}