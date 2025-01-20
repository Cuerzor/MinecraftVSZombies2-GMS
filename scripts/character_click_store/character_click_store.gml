switch time{
    case 1:
		#region 初次见面
        switch order{
            case 1:case 9:case 12:case 14:case 15:case 16:case 21:character_say(3,0)break;
            case 2:character_say(0,sndShort1);break;
            case 3:character_say(0,sndLong1);character_effect(sndQuestion,1,0,0);music_set_volume(-1,-1/60);break;
            case 4:case 10:case 20:case 26:character_say(-1,0)break;
            case 5:character_say(3,0);character_change_image(3,1);break;
            case 6:character_say(0,sndShort3)break;
            case 7:character_say(0,sndShort2)break;
            case 8:character_say(3,0);character_change_image(3,2);break;
            case 11:character_say(3,0);character_change_image(3,3);break;
            case 13:
                room_goto(roomPaper);
                global.PaperType = 14;
                character_destroy(0);
                character_destroy(3);
				talking = 0
                showBubble = 0
                music_stop(music);
                music_set_volume(0,1/60);
            break;
            case 17:character_say(0,0);character_effect(sndQuestion,1,0,0)break;
            case 18:character_say(3,0);character_change_image(3,4);break;
            case 19:case 22:case 23:case 24:case 27:case 28:case 29:character_say(0,0);break;
            case 25:character_say(3,0);character_change_image(3,5);break;
            case 30:character_say(3,0);character_change_image(3,6);break;
            case 31:character_say(3,0);character_change_image(3,0);break;
            case 32:character_over(0);break;
        }
		#endregion 
		break;
		
    case 2:
		#region 辉针城中途
        switch order{
            case 1:case 4:case 6:case 8:case 14:character_say(3,0);break;
            case 2:case 7:case 10:case 12:case 13:case 16:character_say(-1,0);break;
            case 3:character_say(3,0);character_change_image(3,7)break;
            case 5:character_say(0,sndShort2);break;
            case 9:character_say(3,0);character_effect(sndQuestion,1,0,0)break;
            case 11:character_say(3,0);character_effect(sndTwinkle,1,0,0)break;
            case 15:character_say(0,sndShort3);character_change_image(3,0)break;
            case 17:character_say(0,sndLong2);break;
            case 18:character_say(0,sndSc1);break;
            case 19:
                character_over(0);
                global.KourindouPlot = 0
                global.LevelLocked = 0
                save_write_user(userPath, UserSave.KourindouPlot,0)
                save_write_user(userPath, UserSave.LevelLocked,0)
            break;
        }
		#endregion 
    break;
	
	case 3:
		#region 梦殿大祀庙中途
        switch order{
            case 1: 
				character_say(-2,0);
				break;
            case 2: 
				character_say(0,sndShort2);
				break;
            case 3: 
				order=3.5;
				showBubble=0;
                character_create(16,0,1);
				break;
            case 4: character_say(0,sndShort3);break;
			case 5: character_say(16);character_change_image(16,1);character_effect(sndTwinkle,1);break;
			case 6: character_say(16);character_change_image(16,0);break;
			case 7: 
				order=8;
				showBubble=0;
                character_create(3,3,1);
				break;
			case 8: case 10: case 12: case 20: case 24: case 35: case 36: case 37: case 38: case 39: case 41: case 47: case 58: case 59: case 62:
				character_say(-1);
				break;
			case 9: case 11: case 13: case 14: case 15: case 17: case 19: case 21: case 22:
				character_say(16);
				break;
			case 16: 
				character_say(0,sndLong1);
				break;
			case 18: 
				character_say(16);
				character_effect(sndQuestion,1);
				break;
			case 23:
				character_leave(16);
				showBubble=1;
				character_say(3);
				music_play(mscTrapofAppointment);
				break;
			case 25: case 26: case 29: case 31: case 34: case 40: case 42: case 43: case 44: case 51: case 53: case 54: case 56: 
				character_say(3);
				break;
			case 27: case 28: case 30: case 32: case 33: case 48: case 49: case 50: case 52:
				character_say(0);
				break;
			case 45: 
				character_say(0);
				character_effect(sndQuestion,1)
				music_stop(music);
				break;
			case 46: 
				character_say(3);
				character_change_image(3,4);
				
				break;
			case 55: 
				character_say(3);
				character_change_image(3,5);
				character_effect(sndTwinkle,1)
				music_play(mscTrapofAppointment);
				break;
			case 57: case 63: 
				character_say(0,sndSc1);
				break;
			case 60:
				character_say(0,sndShort1);
				break;
			case 61:
				character_say(-1);
				character_effect(sndDamage1,0,15);
				break;
            case 64:
                character_over(0);
                global.KourindouPlot = 0
                global.LevelLocked = 0
                save_write_user(userPath, UserSave.KourindouPlot,0)
                save_write_user(userPath, UserSave.LevelLocked,0)
            break;
        }
		#endregion 
    break;
                
}