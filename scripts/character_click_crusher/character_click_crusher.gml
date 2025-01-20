switch place{
	case 0:
		character_over(0);
		break;
	
    case 1:
		#region 第一章
		switch time{
            case 0:
				switch order{
					case 1:case 3:case 12:character_say(6);break;
					case 2:character_say(-1);character_effect(sndStrike1,0,15);break;
					case 4:character_say(-1);character_effect(-4,0,15,1);break;
					case 5:case 6:case 9:case 11:character_say(-1);break;
					case 7:character_say(6);character_change_image(6,4);break;
					case 8:character_say(6);character_change_image(6,2);break;
					case 10:showBubble = 0;alarm[0]=30;order = 11;rumour_card_operate_have(1);break;
					case 13:character_say(6);character_change_image(6,0);break;
					case 14:character_over(1);break;
				}
				break;
			case 1:
				switch order{
					case 1:case 2:case 3:character_say(7);break;
					case 4:character_say(-1);break;
					case 5:character_over(0);break;
				}
				break;
			case 2:
				switch order{
					case 1:case 2:case 6:case 8:character_say(-1);break;
					case 3:case 7:character_say(8);character_change_image(8,1);break;
					case 4:character_say(8);character_change_image(8,0);break;
					case 5:character_say(8);break;
					case 9:character_get_card(3, character_over, 0);break;
				}
				break;
			case 3:
				switch order{
					case 1:case 2:character_say(-1);break;
					case 3:character_over(0);break;
				}
				break;
			case 4:
				switch order{
					case 1:character_say(7);break;
					case 2:character_say(-1);character_effect(sndQuestion,1,0) break;
					case 3:character_say(8);character_change_image(8,1);break;
					case 4:character_say(8);break;
					case 5:showBubble = false;character_create(6,0,1);order = 6;character_leave(8) break;
					case 6:character_say(6);character_change_image(6,1);rumour_candle_burn(50);break;
					case 7:character_say(-1);break;
					case 8:character_over(0);break;
				}
				break;
			case 5:
				switch order{
					case 1:case 2:case 8:character_say(7);break;
					case 3:case 5:case 7:case 10:case 12:case 13:character_say(-1);break;
					case 4:character_say(7);character_effect(sndQuestion,1,0);music_set_volume(-1,-1/30);break;
					case 6:character_say(7);character_effect(-4,0,15,2);break;
					case 9:character_say(7);character_effect(sndQuestion,1,0);break;
					case 11:character_say(7);character_change_image(7,6);break;
					case 14:character_get_card(4, character_over, 0);music_set_volume(-1,1/30);break;
				}
				break;
			case 6:
				switch order{
					case 1:character_say(8);character_change_image(8,1);break;
					case 2:character_say(-1);break;
					case 3:character_over(0);break;
				}
				break;
			case 7:
				switch order{
					case 1:character_say(-1);character_effect(sndShakien,0,15);break;
					case 2:character_say(7);character_effect(sndQuestion,1,0);character_change_image(7,1);music_set_volume(-1,-1/30);break;
					case 3:character_say(8);character_effect(sndQuestion,1,0);character_change_image(8,1);break;
					case 4:character_say(4);character_effect(sndQuestion,1,0);character_change_image(4,2);break;
					case 5:showBubble = false;character_create(6,0,1);order = 6;character_leave(8);break;
					case 6:character_say(-1);character_effect(-4,0,15,2);break;
					case 7:character_say(-1);character_effect(sndStrike1,0,15,2);break;
					case 8:character_say(4);break;
					case 9:character_say(-1);rumour_candle_burn(50);break;
					case 10:character_over(0);music_set_volume(-1,1/30);break;
				}
				break;
			case 8:
				switch order{
					case 1:character_say(7);break;
					case 2:character_say(7);character_effect(sndQuestion,0,0);character_change_image(7,6);break;
					case 3:character_say(-1);break;
					case 4:character_over(0);break;
				}
				break;
			case 9:
				switch order{
					case 1:case 9:case 13:case 17:character_say(-1);break;
					case 2:case 5:case 12:case 16:character_say(8);break;
					case 3:case 7:character_say(-1);character_effect(sndStrike1,0,15);break;
					case 4:case 10:case 14:character_say(8);character_change_image(8,1);break;
					case 6:character_say(8);character_change_image(8,0);character_effect(sndQuestion,1,0);break;
					case 8:character_say(8);character_change_image(8,5);break;
					case 11:case 15:character_say(8);character_change_image(8,0);break;
					case 18:character_get_card(5, character_over, 0);music_set_volume(-1,1/30);break;
				}
				break;
			case 10:
				switch order{
					case 1:case 2:character_say(-1);break;
					case 3:character_over(0);break;
				}
				break;
			case 11:
				switch order{
					case 1:case 5:case 6:case 8:character_say(-1);break;
					case 2:character_say(7);character_change_image(7,5);break;
					case 3:case 4:character_say(8);character_change_image(8,1);break;
					case 7:showBubble = false;character_create(6,0,1);order = 8;break;
					case 9:character_over(3);break;
				}
				break;
			case 12:
				switch order{
					case 1:case 2:case 3:character_say(7);break;
					case 4:character_say(-1);break;
					case 5:character_over(0);break;
				}
				break;
			case 13:
				switch order{
					case 3:character_say(-1);break;
					case 1:case 2:character_say(8);character_change_image(8,1);break;
					case 4:character_over(0);break;
				}
				break;
			case 14:
				switch order{
					case 1:case 2:character_say(-1);break;
					case 3:character_over(0);break;
				}
				break;
			case 15:
				switch order{
					case 1:case 2:character_say(-1);break;
					case 3:character_over(0);break;
				}
				break;
			case 16:
				switch order{
					case 1:character_say(-1);break;
					case 2:character_say(6);character_change_image(6,1);break;
					case 3:character_say(6);character_effect(sndCrush,0,15);break;
					case 4:character_over(2);break;
				}
				break;
			
        }
		break;
		#endregion
		
	case 2:
		#region 第二章
		switch (time)
		{
			#region 开场
            case 0:
				switch (order)
				{
					case 1: case 3: case 8: 
						character_say(CharacterType.Cuerzor);
						break;
						
					case 2: case 9: case 10: case 11: 
						character_say(CharacterType.Self);
						break;
						
					case 4:
						character_say(CharacterType.Self);
						rumour_card_operate(RumourCardType.SeigaWithChisel, RumourCardAction.Show);
						rumour_card_operate(RumourCardType.SeigaWithoutChisel, RumourCardAction.Show);
						break;
						
					case 5:
						character_say(CharacterType.Self);
						rumour_card_operate(RumourCardType.SeigaWithChisel, RumourCardAction.Show);
						rumour_card_operate(RumourCardType.SeigaWithoutChisel, RumourCardAction.Show);
						rumour_card_operate(RumourCardType.Chisel, RumourCardAction.Show);
						break;
						
					case 6:
						character_say(CharacterType.Cuerzor);
						rumour_card_operate(RumourCardType.SeigaWithChisel, RumourCardAction.Show);
						rumour_card_operate(RumourCardType.SeigaWithoutChisel, RumourCardAction.Show);
						rumour_card_operate(RumourCardType.Chisel, RumourCardAction.Show);
						rumour_card_operate(RumourCardType.NewspaperOfTheif, RumourCardAction.Show);
						break;
						
					case 7:
						character_say(CharacterType.Self);
						character_effect(sndQuestion,0,0,0);
						break;
						
					case 12:
						character_over(1);
						break;
				}
				break;
			#endregion
			
			#region 有簪青娥 + 无簪青娥
            case 1:
				switch (order)
				{				
					case 1: case 3:
						character_say(CharacterType.Self);
						break;
						
					case 2:
						showBubble = false;
						order = 3;
						character_create(CharacterType.Miko,0,1);
						break;

					case 4:
						character_over(0);
						break;
				}
				break;
			#endregion
			
			#region 簪子的下落 + 无簪青娥
            case 2:
				switch (order)
				{				
					case 1: case 3: case 6:
						character_say(CharacterType.SeigaWithoutChisel);
						break;
						
					case 2: case 5: case 7: case 8:
						character_say(CharacterType.Self);
						break;

					case 4:
						character_say(CharacterType.SeigaWithoutChisel);
						character_change_image(CharacterType.SeigaWithoutChisel,3)
						break;
						
					case 9:
						character_over(0);
						break;
				}
				break;
			#endregion
			
			#region 簪子的下落 + 有簪青娥
            case 3:
				switch (order)
				{				
					case 1: case 3: 
						character_say(CharacterType.Seiga);
						break;
						
					case 2: case 4: 
						character_say(CharacterType.Self);
						break;
						
					case 5:
						character_over(0);
						break;
				}
				break;
			#endregion
			
			#region 偷盗案的报纸 + 无簪青娥
            case 4:
				switch (order)
				{				
					case 2: case 4:
						character_say(CharacterType.SeigaWithoutChisel);
						break;
						
					case 1: case 6: case 8:
						character_say(CharacterType.Self);
						break;

					case 3: 
						character_say(CharacterType.Self);
						character_show(CharacterItem.Newspaper, -1, -1);
						break;

					case 5:
						character_say(CharacterType.SeigaWithoutChisel);
						character_change_image(CharacterType.SeigaWithoutChisel, 1);
						character_effect(sndDamage1, 1, 15);
						music_set_volume(0, 0);
						break;
						
					case 7:
						character_say(CharacterType.SeigaWithoutChisel);
						character_change_image(CharacterType.SeigaWithoutChisel, 0);
						break;
						
					case 9:
						RumourCrusher.switches[0] = true;
						character_over(0);
						music_set_volume(-1, 1/30);
						break;
				}
				break;
			#endregion
			
			#region 偷盗案的报纸 + 有簪青娥
            case 5:
				switch (order)
				{				
					case 1: 
						character_say(CharacterType.Seiga);
						character_effect(sndQuestion,1,0);
						break;
					
					case 2:
						character_say(CharacterType.Self);
						character_effect(sndTwinkle,1,0);
						break;
						
					case 3: case 5: 
						character_say(CharacterType.Seiga);
						break;
						
					case 4: case 6:
						character_say(CharacterType.Self);
						break;
						
					case 7:
						character_over(0);
						break;
				}
				break;
			#endregion
			
			#region 偷盗案的报纸 + 簪子的下落
            case 6:
				switch (order)
				{				
					case 1:
						if (RumourCrusher.switches[0] == true)
						{
							showBubble = false;
							order ++;
							character_create(CharacterType.Cuerzor,0,1);
						}
						else
						{
							character_over(0);
						}
						break;
						
					case 2: case 9: case 11: case 13: case 14: case 15:
						character_say(CharacterType.Cuerzor);
						break;
					
					case 3: case 16:
						character_say(CharacterType.Self);
						break;
						
					case 4: case 6:
						character_say(CharacterType.Self);
						character_effect(sndTwinkle, 1, 0);
						break;
						
					case 5: case 7:
						character_say(CharacterType.Self);
						character_effect(sndQuestion, 1, 0);
						break;
						
					case 8:
						showBubble = false;
						order ++;
						character_create(CharacterType.Sekibanki,0,-1);
						break;
						
					case 10:
						character_say(CharacterType.Self);
						character_effect(sndDamage1, 0, 15);
						break;
						
					case 12:
						character_say(CharacterType.Cuerzor);
						RumourCrusher.researchable = true;
						break;
						
					case 17:
						character_over(0);
						break;
				}
				break;
			#endregion
			
			#region 调查报纸的照片
            case 7:
				switch (order)
				{				
					case 1: case 2: case 3: case 4: case 5: case 6: case 7: case 8: case 9: case 11: 
					case 12: case 13:   
						character_say(CharacterType.Self);
						break;
						
					case 10:
						character_say(CharacterType.Self);
						character_effect(sndQuestion,1,0);
						break;
						
					case 14:
						
						rumour_update_card(RumourCardType.NewspaperOfTheif, 1, character_over, 0);
						break;
				}
				break;
			#endregion
			
			#region 调查报纸的其他地方
            case 8:
				switch (order)
				{				
					case 1: case 2:
						character_say(CharacterType.Self);
						break;

					case 3:
						character_over(0);
						break;
				}
				break;
			#endregion
			
			#region 偷盗案的报纸（2） + 簪子的下落
            case 9:
				switch (order)
				{				
					case 1:
						character_say(CharacterType.Self);
						break;
						
					case 2:
						character_over(0);
						break;
				}
				break;
			#endregion
			
			#region 偷盗案的报纸（2） + 有簪青娥
            case 10:
				switch (order)
				{				
					case 1: 
						character_say(CharacterType.Seiga);
						character_effect(sndQuestion, 1, 0);
						break;
						
					case 2:
						character_say(CharacterType.Miko);
						audio_sound_pitch(character_effect(sndQuestion, 1, 0), 1.25);
						break;
						
					case 3:
						character_say(CharacterType.Sekibanki);
						audio_sound_pitch(character_effect(sndQuestion, 1, 0), 1.5);
						break;
						
					case 4:
						character_say(CharacterType.Self);
						break;

					case 5:
						character_say(CharacterType.Miko);
						rumour_candle_burn(50);
						break;

					case 6:
						character_over(0);
						break;
				}
				break;
			#endregion
			
			#region 偷盗案的报纸（2） + 无簪青娥
            case 11:
				switch (order)
				{				
					case 1: case 23: case 25: case 26: case 48: case 56: case 57: case 68: case 69:
					case 75: case 102: 
						character_say(CharacterType.SeigaWithoutChisel);
						break;
						
					case 2: case 5: case 6: case 7: case 8: case 15: case 19: case 27: case 28:
					case 45: case 61: case 70: case 71: case 83: case 94: case 99: case 103:
						character_say(CharacterType.Self);
						break;
						
					case 3:
						showBubble = false;
						order = 4;
						Character.alarm[0] = 30
						rumour_show_details(RumourDetailsType.NewspaperOfTheif);
						break;
						
					case 4:
						character_say(CharacterType.Self);
						music_set_volume(1,0);
						music_play(mscLogicAndTrick);
						break;
						
					case 9:
						showBubble = false;
						rumour_start_presenting(RumourPresentType.FindOutChiselInNewspaper);
						break;

					case 10:
						RumourCrusher.showing_details = false;
						character_say(CharacterType.SeigaWithoutChisel);
						character_effect(sndQuestion,1,0);
						break;
						
					case 11:
						character_say(CharacterType.Self);
						character_effect(sndTwinkle,1,0);
						break;
					
					case 12:
						character_say(CharacterType.SeigaWithoutChisel);
						audio_sound_pitch(character_effect(sndQuestion,1,0), 1.2);
						break;
						
					case 13:
						showBubble = false;
						order ++;
						character_create(CharacterType.Cuerzor,0,1);
						break;
					
					case 14:
						if (RumourCrusher.candle_length <= 0)
						{
							character_over(0)
						}
						else
						{
							character_leave(CharacterType.Cuerzor);
							showBubble = true;
							character_say(CharacterType.Self);
						}
						break;
						
					case 16:
						RumourCrusher.showing_details = true;
						character_say(CharacterType.Self);
						order = 8;
						break;
						
					case 17:
						character_create(CharacterType.Seiga, 0, -1);
						alarm[0]= -1;
						character_say(CharacterType.Self);
						character_effect(sndTwinkle,1,0);
						character_change_image(CharacterType.SeigaWithoutChisel, 1);
						break;
						
					case 18:
						rumour_details_fade_out();
						alarm[0] = 30;
						showBubble = false;
						order ++;
						break;
						
					case 20:
						character_say(CharacterType.SeigaWithoutChisel);
						character_effect(sndDamage1,0,15);
						character_change_image(CharacterType.SeigaWithoutChisel, 2);
						break;
						
					case 21:
						character_create(CharacterType.Miko,0,1);
						showBubble = false;
						order ++;
						break;
						
					case 22: case 29: case 30: case 32: case 36: case 53: case 59: case 60: case 63:
					case 65: case 76: case 77: case 80: case 81: case 88: case 90: case 93: case 96:
					case 97: case 98:
						character_say(CharacterType.Miko);
						break;
						
					case 24: case 66: case 74:
						character_say(CharacterType.SeigaWithoutChisel);
						character_change_image(CharacterType.SeigaWithoutChisel, 0);
						break;
						
					case 31:
						character_say(CharacterType.Noone);
						character_effect(sndQuestion,1,0);
						music_stop(music);
						break;
						
					case 33:
						character_create(CharacterType.Akyuu,0,-1);
						showBubble = false;
						order ++;
						break;
					
					case 34:
						character_say(CharacterType.Akyuu);
						character_effect(sndDamage1,0,15);
						character_change_image(CharacterType.Akyuu, 1);
						break;
						
					case 35: case 39: case 42: case 44: case 46: case 47: case 49:
						character_say(CharacterType.Akyuu);
						break;
						
					case 37:
						character_say(CharacterType.Akyuu);
						character_change_image(CharacterType.Akyuu, 0);
						break;
						
					case 38: 
						character_say(CharacterType.Akyuu);
						character_show(CharacterItem.Chisel, 0, 0);
						break;
					
					case 40:
						character_say(CharacterType.Miko);
						character_stop_showing();
						break;
						
					case 41: case 50:
						character_say(CharacterType.Akyuu);
						character_effect(sndQuestion,1,0);
						break;
						
					case 43: 
						character_say(CharacterType.SeigaWithoutChisel);
						character_effect(sndTwinkle,1,0);
						break;
						
					case 51:
						character_leave(CharacterType.Akyuu);
						character_say(CharacterType.Seiga);
						showBubble = true;
						break;
						
					case 52:
						character_say(CharacterType.Seiga);
						character_effect(sndQuestion,1,0);
						character_change_image(CharacterType.Seiga, 4);
						break;
						
					case 54:
						showBubble = false;
						alarm[0] = 90;
						color_screen_set_color(0, c_black);
						color_screen_set_alpha(0, 0);
						color_screen_set_alpha_speed(0, 1/60);
						color_screen_set_time(0, false, 90);
						break;
						
					case 55:
						character_say(CharacterType.Seiga);
						character_effect(sndDamage1,0,15);
						character_change_image(CharacterType.Seiga, 3);
						break;
						
					case 58:
						character_say(CharacterType.SeigaWithoutChisel);
						character_change_image(CharacterType.SeigaWithoutChisel, 4);
						music_play(mscDaiSuspension2);
						break;
						
					case 62:
						character_say(CharacterType.Seiga);
						character_effect(sndStrike1,0,15);
						character_change_image(CharacterType.Seiga, 5);
						break;
					
					case 64:
						character_say(CharacterType.Seiga);
						character_effect(noone,0,15);
						break;
					
					case 67:
						character_say(CharacterType.SeigaWithoutChisel);
						character_change_image(CharacterType.SeigaWithoutChisel, 4);
						break;
						
					case 72:
						character_say(CharacterType.Seiga);
						character_effect(sndStrike1,0,15);
						break;
						
					case 73:
						character_say(CharacterType.Seiga);
						character_effect(sndStrike2,0,15);
						break;
						
					case 78:
						character_say(CharacterType.Seiga);
						character_effect(sndDamage1,0,15);
						character_change_image(CharacterType.Seiga, 6);
						break;
						
					case 79:
						character_say(CharacterType.Seiga);
						character_effect(sndDamage2,0,15);
						break;
						
					case 82:
						character_say(CharacterType.Self);
						color_screen_set_color(0, c_black);
						color_screen_set_alpha(0, 0);
						color_screen_set_alpha_speed(0, 1/60);
						color_screen_set_time(0, true, 1);
						music_set_volume(-1, -1/60);
						character_leave(CharacterType.Seiga);
						character_leave(CharacterType.SeigaWithoutChisel);
						character_leave(CharacterType.Miko);
						showBubble = true;
						break;
						
					case 84:
						showBubble = 0;
						alarm[0] = 90;
						order = 85;
						break;
						
					case 85:
						showBubble = false;
						order ++;
						character_create(CharacterType.Seiga, 6, -1);
						character_create(CharacterType.SeigaWithoutChisel, 0, 1);
						character_create(CharacterType.Cuerzor, 0, 1);
						character_create(CharacterType.Miko, 0, -1);
						alarm[0] = 75;
						color_screen_set_color(0, c_black);
						color_screen_set_alpha(0, 1);
						color_screen_set_alpha_speed(0, -1/60);
						color_screen_set_time(0, false, 60);
						music_stop(music);
						break;
						
					case 86: case 89: case 92: case 100: case 101:
						character_say(CharacterType.Cuerzor);
						break;
						
					case 87:
						character_say(CharacterType.Cuerzor);
						character_effect(sndQuestion,1,0);
						break;
						
					case 91:
						character_say(CharacterType.Cuerzor);
						character_show(CharacterItem.Chisel,0,0);
						character_effect(sndQuestion,1,0);
						break;
						
					case 95:
						character_say(CharacterType.Miko);
						character_stop_showing();
						break;
						
					case 104:
						rumour_update_card(RumourCardType.Chisel, 1, character_over, 4)
						break;
				}
				break;
			#endregion
			
			
			
			//第二阶段
			#region 有簪青娥 + 无簪青娥
            case 12:
				switch (order)
				{				
					case 1:
						character_over(0);
						break;
				}
				break;
			#endregion
			
			#region 真正的簪子 + 无簪青娥
            case 13:
				switch (order)
				{
					case 1: case 3:
						character_say(CharacterType.SeigaWithoutChisel);
						break;
						
					case 2:
						character_say(CharacterType.Self);
						character_effect(sndQuestion,1,0);
						break;
						
					case 4:
						character_over(0);
						break;
				}
				break;
			#endregion
			
			#region 偷盗案的报纸（2） + 无簪青娥
            case 14:
				switch (order)
				{				
					case 1:
						character_say(CharacterType.Self);
						break;
						
					case 2:
						character_over(0);
						break;
				}
				break;
			#endregion
			
			#region 真正的簪子 + 有簪青娥
            case 15:
				switch (order)
				{				
					case 1:
						character_say(CharacterType.Seiga);
						character_change_image(CharacterType.Seiga, 5);
						character_effect(sndStrike1, 0, 15);
						break;
						
					case 2: 
						character_say(CharacterType.Self);
						character_effect(sndQuestion, 1, 0);
						break;
						
					case 3:
						character_say(CharacterType.Seiga);
						break;
						
					case 4:
						character_say(CharacterType.Seiga);
						character_effect(sndStrike1, 0, 15);
						break;
						
					case 5:
						character_say(CharacterType.Self);
						audio_sound_pitch(character_effect(sndQuestion, 1, 0), 1.25);
						break;
						
					case 6:
						character_say(CharacterType.Seiga);
						character_effect(sndStrike2, 0, 15);
						break;
						
					case 7: case 10: 
						character_say(CharacterType.Self);
						break;
						
					case 8: 
						character_say(CharacterType.Self);
						character_effect(sndTwinkle, 1, 0);
						break;
						
					case 9: 
						character_create(CharacterType.Miko, 0, -1);
						order ++;
						showBubble = false;
						break;
						
					case 11:
						character_over(0);
						break;
				}
				break;
			#endregion
			
			#region 偷盗案的报纸（2） + 有簪青娥
            case 16:
				switch (order)
				{				
					case 1:
						character_say(CharacterType.Seiga);
						break;
						
					case 2:
						character_say(CharacterType.SeigaWithoutChisel);
						break;
						
					case 3:
						character_say(CharacterType.Seiga);
						character_change_image(CharacterType.Seiga, 2);
						break;
						
					case 4:
						character_say(CharacterType.Self);
						break;
						
					case 5:
						character_over(0);
						break;
				}
				break;
			#endregion
			
			#region 真正的簪子 + 偷盗案的报纸（2）
            case 17:
				switch (order)
				{
					case 1: 
						character_create(CharacterType.SeigaWithoutChisel, 0, 1);
						showBubble = false;
						order ++;
						break;
						
					case 2:
						character_say(CharacterType.Self);
						break;
						
					case 3:
						character_over(0);
						break;
				}
				break;
			#endregion
			
			#region 调查报纸的照片
            case 18:
				switch (order)
				{				
					case 1: case 2:
						character_say(CharacterType.Self);
						break;

					case 3:
						character_over(0);
						break;
				}
				break;
			#endregion
			
			#region 调查簪子的头
            case 19:
				switch (order)
				{				
					case 1: case 2:
						character_say(CharacterType.Self);
						break;
						
					case 3:
						character_say(CharacterType.Self);
						character_effect(sndQuestion,1,0);
						break;

					case 4:
						character_over(0);
						break;
				}
				break;
			#endregion
			
			#region 调查簪子的柄
            case 20:
				switch (order)
				{				
					case 1:
						character_say(CharacterType.Self);
						break;
						
					case 2:
						character_say(CharacterType.Self);
						character_effect(sndQuestion,1,0);
						break;

					case 3:
						character_over(0);
						break;
				}
				break;
			#endregion
			
			#region 调查簪子的吊珠
            case 21:
				switch (order)
				{				
					case 1: case 4: case 5: case 6: case 7: case 10: case 11: case 12: case 13:
						character_say(CharacterType.Self);
						break;
						
					case 2:
						character_say(CharacterType.Self);
						character_effect(sndQuestion,1,0);
						break;
						
					case 3: case 9:
						character_say(CharacterType.Self);
						character_effect(sndTwinkle,1,0);
						break;
						
					case 8:
						character_say(CharacterType.Self);
						character_effect(sndQuestion,1,0);
						character_show(CharacterItem.BrokenBeads, -1, -1);
						break;

					case 14:
						character_get_card(RumourCardType.BrokenBeads, character_over, 0);
						character_stop_showing();
						break;
				}
				break;
			#endregion
			
			#region 吊珠 + 有簪青娥
            case 22:
				switch (order)
				{				
					case 1: 
						character_say(CharacterType.Seiga);
						break;
						
					case 2:
						character_say(CharacterType.Self);
						break;
						
					case 3:
						character_over(0);
						break;
				}
				break;
			#endregion
			
			#region 吊珠 + 偷盗案的报纸（2）
            case 23:
				switch (order)
				{				
						
					case 1:
						character_say(CharacterType.Self);
						break;
						
					case 2:
						character_say(CharacterType.Self);
						character_effect(sndQuestion,1,0);
						break;
						
					case 3:
						character_over(0);
						break;
				}
				break;
			#endregion
			
			#region 吊珠 + 簪子
            case 24:
				switch (order)
				{				
						
					case 1: case 2:
						character_say(CharacterType.Self);
						break;
						
					case 3:
						character_over(0);
						break;
				}
				break;
			#endregion
			
			#region 吊珠 + 无簪青娥
            case 25:
				switch (order)
				{				
					case 1: 
						character_say(CharacterType.SeigaWithoutChisel);
						music_set_volume(-1,-1/60);
						break;
						
					case 2: case 4: case 5: case 6: case 9: case 12: case 20: case 23: case 24: 
					case 27: case 28: case 35: case 38: case 39: case 40: case 43: case 44: 
					case 49: case 52: case 56: case 62: case 68: case 69: case 82:
					case 87: case 88: case 89: case 98: case 99: case 101: case 102: case 103:
					case 108: case 109: case 110: case 111: case 115: case 121: case 122: case 136:
					case 137: case 138: case 140: case 141: case 144: case 146: case 149: case 155:
					case 160: case 169: case 170: case 171: case 172: case 174: case 186: case 191: 
					case 193: case 197: case 198: case 201: case 202: case 203: case 204: case 207: 
					case 208: case 209: case 216:
						character_say(CharacterType.Self);
						break;
						
					case 175: case 178: case 183:
						character_say(CharacterType.Self);
						character_effect(sndStrike1, 0, 15);
						break;
						
					case 180: 
						character_say(CharacterType.Self);
						character_leave_left();
						showBubble = true;
						break;
						
					case 199: 
						character_say(CharacterType.Self);
						character_effect(sndShakien, 0, 15);
						music_play(mscPursuit);
						music_set_volume(1,0);
						break;
						
					case 211: 
						character_say(CharacterType.Self);
						character_effect(sndShakien, 0, 15);
						music_stop(music);
						break;
					
					case 3: case 74: case 91: case 105: case 113: case 116: case 117: case 118:
					case 119: case 120: case 125: case 127: case 128: case 134: case 156: case 157:
					case 185: case 192: case 212: case 213: case 214: case 217: case 218: case 219:
						character_say(CharacterType.SeigaWithoutChisel);
						break;
						
					case 7:
						character_say(CharacterType.SeigaWithoutChisel);
						character_effect(sndTwinkle, 1, 0);
						character_change_image(CharacterType.SeigaWithoutChisel, 2);
						break;
					
					case 8: case 104: case 179: case 184: 
						character_say(CharacterType.SeigaWithoutChisel);
						character_change_image(CharacterType.SeigaWithoutChisel, 0);
						break;
						
					case 10:
						character_say(CharacterType.Self);
						character_show(CharacterItem.BrokenBeads, 0, 0);
						break;
						
					case 11: case 73: case 206:
						character_say(CharacterType.SeigaWithoutChisel);
						character_effect(sndDamage1, 0, 15);
						character_change_image(CharacterType.SeigaWithoutChisel, 2);
						break;
						
					case 13: case 16: case 81: case 164: case 210: 
						character_say(CharacterType.SeigaWithoutChisel);
						character_effect(noone, 0, 15);
						break;
						
					case 200:
						character_say(CharacterType.SeigaWithoutChisel);
						character_effect(sndDamage1, 0, 15, 10);
						character_change_image(CharacterType.SeigaWithoutChisel, 1);
						break;
						
					case 14:
						character_say(CharacterType.Self);
						character_stop_showing();
						break;
						
					case 15:
						character_say(CharacterType.Self);
						character_effect(sndShakien, 0, 15);
						music_play(mscLogicAndTrick);
						music_set_volume(1,0);
						break;
						
					case 17: case 190: case 215: 
						character_say(CharacterType.SeigaWithoutChisel);
						character_effect(sndQuestion, 1, 0);
						character_change_image(CharacterType.SeigaWithoutChisel, 0);
						break;
						
					case 18: case 19:
						character_say(CharacterType.SeigaWithoutChisel);
						break;
					
					case 21:
						order ++;
						showBubble = false;
						character_create(CharacterType.Seiga,0,-1);
						character_create(CharacterType.Miko,0,-1);
						break;
						
					case 22: case 36: case 37: case 46: case 47: case 67: case 71: case 77:
					case 78: case 83: case 84: case 90: case 95: case 96: case 97: case 130:
					case 131: case 132: case 135: case 153: case 158: case 159: case 163: 
					case 165: case 166: case 167: case 168: case 176: case 177: 
						character_say(CharacterType.Miko);
						break;
						
					case 181: case 188: 
						character_say(CharacterType.Miko);
						rumour_candle_burn(1000);
						break;
						
					case 187: 
						character_leave_left();
						character_create(CharacterType.Miko,0,1);
						order ++;
						break;
						
					case 182: case 189: 
						character_over(0);
						break;
						
					case 25:
						order ++;
						showBubble = false;
						character_create(CharacterType.Cuerzor,0,1);
						break;
						
					case 26: case 29: case 30: case 31: case 33: case 34: case 61: case 79: case 139:
					case 143: case 147: case 148: case 151: case 152:
						character_say(CharacterType.Cuerzor);
						break;
						
					case 142:
						character_say(CharacterType.Cuerzor);
						music_set_volume(-1,-1/30);
						break;
					
					case 145:
						character_say(CharacterType.Cuerzor);
						music_play(mscPreludeOfPursuit);
						music_set_volume(1,0);
						break;
						
					case 32:
						character_say(CharacterType.Self);
						character_effect(sndQuestion, 1, 0);
						break;
						
					case 41:
						showBubble = false;
						rumour_start_choice(RumourChoiceType.WitnessOfConflict);
						break
						
					case 42: case 48:
						character_say(CharacterType.Miko);
						character_effect(sndQuestion, 1, 0);
						break;
						
					case 45: case 57: case 72: case 112: case 154: case 161: case 205: 
						character_say(CharacterType.Self);
						character_effect(sndShakien, 1, 15);
						break;
						
					case 50: case 63:
						character_say(CharacterType.Miko);
						rumour_candle_burn(50);
						break;
						
					case 51:
						if (RumourCrusher.candle_length <= 0)
						{
							character_over(0)
						}
						else
						{
							character_say(CharacterType.Miko);
							
						}
						break;
						
					case 53: case 65:
						character_say(CharacterType.Self);
						order = 40;
						break;
						
					case 54:
						character_say(CharacterType.SeigaWithoutChisel);
						character_effect(sndQuestion, 1, 0);
						character_change_image(CharacterType.SeigaWithoutChisel, 1);
						break;
						
					case 55:
						character_say(CharacterType.Seiga);
						audio_sound_pitch(character_effect(sndQuestion, 1, 0), 1.2);
						character_change_image(CharacterType.Seiga, 3);
						break;
						
					case 58:
						character_say(CharacterType.Seiga);
						audio_sound_pitch(character_effect(sndQuestion, 1, 0), 1.4);
						break;
						
					case 59: case 124: case 150:
						character_say(CharacterType.Self);
						character_effect(sndTwinkle, 1, 0);
						break;
						
					case 60:
						character_say(CharacterType.Seiga);
						character_effect(sndStrike2, 1, 15);
						character_change_image(CharacterType.Seiga, 5);
						break;
						
					case 64:
						if (RumourCrusher.candle_length <= 0)
						{
							character_over(0)
						}
						else
						{
							character_say(CharacterType.Self);
							character_change_image(CharacterType.Seiga, 0);
							character_change_image(CharacterType.SeigaWithoutChisel, 0);
						}
						break;
						
					case 66:
						character_say(CharacterType.Self);
						music_set_volume(-1,-1/30);
						break;
						
					case 70: 
						character_say(CharacterType.Self);
						character_effect(sndShakien, 1, 15);
						music_play(mscObjection);
						music_set_volume(1,0);
						break;
						
					case 75: case 76: case 80: case 92: case 93: case 94:
						character_say(CharacterType.Seiga);
						break;
						
					case 85:
						character_create(CharacterType.Toziko, 0, 1);
						character_create(CharacterType.Futo, 0, -1);
						showBubble = false;
						order ++;
						break;
						
					case 86:
						showBubble = false;
						order = 10000;
						alarm[0] = 90;
						character_leave_all();
						color_screen_set_color(0, c_black);
						color_screen_set_alpha(0, 0);
						color_screen_set_alpha_speed(0, 1/60);
						color_screen_set_time(0, false, 90);
						music_set_volume(-1,-1/60);
						break;
						
					case 100:
						character_say(CharacterType.Self);
						music_play(mscLogicAndTrick);
						music_set_volume(1,0);
						break;
						
					case 106:
						character_say(CharacterType.Seiga);
						character_change_image(CharacterType.Seiga, 5);
						break;
					
					case 107: case 114:
						character_say(CharacterType.SeigaWithoutChisel);
						character_effect(sndQuestion, 1, 0);
						break;
						
					case 123: 
						character_say(CharacterType.SeigaWithoutChisel);
						character_effect(sndQuestion, 1, 0);
						music_set_volume(-1,-1/60);
						break;
					
					case 126: case 129:
						character_say(CharacterType.Self);
						character_effect(noone, 0, 15);
						break;
						
					case 133:
						character_say(CharacterType.Self);
						character_effect(sndDamage1, 0, 15);
						music_play(mscDaiSuspension2);
						music_set_volume(1,0);
						break;
						
					case 162: 
						character_say(CharacterType.SeigaWithoutChisel);
						character_effect(noone, 0, 15);
						character_change_image(CharacterType.SeigaWithoutChisel, 2);
						break;
						
					case 173:
						showBubble = false;
						rumour_start_choice(RumourChoiceType.LeakyWords);
						break;
						
					case 194: 
						character_create(CharacterType.Sekibanki,0,-1);
						showBubble = false;
						order ++;
						break;
						
					case 195: case 196: 
						character_say(CharacterType.Sekibanki);
						break;
						
					case 220:
						character_over(3);
						break;
				}
				break;
			#endregion
			
			#region 失败
            case 26:
				switch (order)
				{				
					case 1: case 2:
						character_say(CharacterType.Miko);
						break;
						
					case 3:
						character_leave(CharacterType.Miko);
						showBubble = true;
						character_say(CharacterType.Self);
						color_screen_set_color(0, c_black);
						color_screen_set_alpha_speed(0, 1/60);
						color_screen_set_time(0, true, 1);
						break;
						
					case 4: case 5: case 6: case 7:
						character_say(CharacterType.Self);
						break;

					case 8:
						character_over(2);
						color_screen_set_color(0, c_black);
						color_screen_set_alpha_speed(0, -1/60);
						color_screen_set_time(0, false, 60);
						break;
				}
				break;
			#endregion
        }
		break;
		#endregion
}