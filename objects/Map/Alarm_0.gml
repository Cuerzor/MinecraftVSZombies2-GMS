/// @param 对话开始
character_init()
with Character
{
	switch global.Plot
	{
		#region 第一章
	    case 1.01: case 1.02: case 1.03: case 1.04: case 1.05: case 1.06: case 1.07: case 1.08: case 1.11:
			orant=1;
			villager=1
			break;
		#endregion
		
		#region 第二章
	    case 2.01:
			villager=1;
			doremy=3
			break;
	    case 2.02:
			villager=1;
			doremy=2
		    break;
	    case 2.03: case 2.04: case 2.05: case 2.11:
			villager=1;
			doremy=1
			break;
	    case 2.06: case 2.07: case 2.09: case 2.10:
			villager=1;
			doremy=5
			break;
	    case 2.08:
			villager=1;
			doremy=6
			break;
		#endregion
			
		#region 第三章
	    case 3.01: case 3.03:villager=1;raiko=1
			break;
	    case 3.02:villager=1;raiko=2
			break;
	    case 3.04:villager=1;raiko=1;raiko_position = -1;cuerzor=1;
			break;
	    case 3.05:villager=1;raiko=1;raiko_position = -1;cuerzor=1;sekibanki=3;
			break;
	    case 3.06:cuerzor=1;sekibanki=1;sekibanki_position = -1
			break;
		case 3.07:sekibanki=1;sekibanki_position = -1;kagerou = 3;raiko=1;raiko_position = -1;
			break;
		case 3.08:cuerzor=1;
			break;
		case 3.09:
			villager=1;villager_position=1;
			raiko=4;
			cuerzor=1;
			sekibanki=4;
			seija = 3;seija_position=-1;
			break;
		case 3.10:
			cuerzor=1;
			sekibanki=6;sekibanki_position=-1;
			break;
		case 3.11:
			cuerzor=1;
			sekibanki=6;
			raiko=2;
			villager=1;
			break;
		case 3.12:
			villager=1;villager_position=-1;
			raiko=2;raiko_position=-1;
			cuerzor=1;
			sekibanki=6;
			seija = 1;seija_position=-1;
			break;
		#endregion
		
		#region 第四章
		case 4.01:
			villager=1;
			sekibanki=1;sekibanki_position=-1;
			miko = 1;
			futo = 2;
			toziko = 2;
			break;
		case 4.02:
			villager=1;
			miko = 1;
			cuerzor = 1;
			break;
		case 4.03:
			miko = 1;
			miko_position = -1;
			villager = 1;
			break;
		case 4.04:
			miko = 1;
			miko_position = -1;
			cuerzor = 1;
			sekibanki = 1;
			break;
		case 4.05:
			cuerzor=1;sekibanki=4;sekibanki_position = -1
			break;
		case 4.06:
			miko = 1;
			miko_position = -1;
			seiga = 1;
			break;
		case 4.07:
			seiga = 1;
			sekibanki_position = -1;
			sekibanki = 1;
			break;
		case 4.08:
			cuerzor = 1;
			sekibanki_position = -1;
			sekibanki = 1;
			break;
		case 4.09:
			seiga_without_chisel = 1;
			miko = 1;
			miko_position = -1;
			sekibanki_position = -1;
			sekibanki = 1;
			futo = 1;
			toziko = 1;
			break;
			
		case 4.12:
			seiga_without_chisel = 1;
			seiga = 6;
			seiga_position = -1;
			miko = 1;
			miko_position = -1;
			break;
			
		#endregion 
			
	    case 13.01: case 13.02: villager=1;
			break;
		case 13.03:villager=1;villager_position = 1;cuerzor = 1;
			break;
	}
}

character_start(code_to_chapter(global.Plot),code_to_level(global.Plot),1)
