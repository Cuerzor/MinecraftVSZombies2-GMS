switch place{
    case 1:
		#region 辉针城完结
		switch order{
			case 1:case 2:case 3:case 7:case 8:case 9:character_say(-3);break;
			case 4:character_say(-3);character_effect(sndQuestion,1);break;
			case 5:character_say(-3);character_effect(sndTwinkle,1);break;
			case 6:character_say(-3);character_effect(sndStrike1,0,15);break;
			case 10:character_over(0);PlotRoom.chapter_over = true;global.Plot = 13.03;break;
		}
		#endregion 
		break;

	case 2:
		#region 命莲寺墓地
		switch order{
			case 1:case 13:character_say(-1);break;
			case 2:character_say(0,sndShort3);break;
			case 3:case 9:character_say(10);break;
			case 4:character_say(7);break;
			case 5:case 6:case 7:case 10:case 11:character_say(11);break;
			case 8:case 12:character_say(6);break;
			case 14:character_over(0);
				with (PlotRoom)
				{
					music_set_volume(-1,-1/60)
					alarm[1] = 90
				}
				color_screen_set_color(0, c_black);
				color_screen_set_alpha_speed(0, 1/60);
				color_screen_set_alpha(0, 0);
				color_screen_set_time(0, false, 90);
				break;
		}
		#endregion 
	break;
}
