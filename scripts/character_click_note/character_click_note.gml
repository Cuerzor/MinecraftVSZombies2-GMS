switch place{
    case 1:
        switch order{
            case 1:character_say(0,sndSc2)break;
            case 2:character_say(0,sndShort2)break;
            case 3:character_say(0,sndLong2)break;
            case 4:character_say(0,sndSc1)break;
            case 5:character_over(0)break;
        }
		break;
    case 2:
        switch order{
            case 1:character_say(0,sndLong1)break;
            case 2:character_say(1,0)break;
            case 3:character_say(1,0)break;
            case 4:character_say(0,sndLong2)break;
            case 5:character_over(0)break;
        }
		break;
    case 3:
        switch order{
            case 1:character_say(0,sndLong1)break;
            case 2:character_say(0,sndLong2)break;
            case 3:character_over(0)break;
        }
		break;
	case 4:
        switch order{
            case 1:character_say(-1);character_effect(sndQuestion,1,0);break;
            case 2:case 4:character_say(6)break;
			case 3:character_say(6);character_change_image(6,1);break;
            case 5:character_over(0)break;
        }
		break;
    case 14:
        switch order{
            case 1:case 2:case 3:case 4:case 5:case 6:case 7:case 8:character_say(3,0)break;
            case 9:
                character_say(-1,0)
            break;
            case 10:
                character_leave(0);
                character_leave(3);
                alarm[1]=30
				talking= 0
            break;
        }
    break;
}
