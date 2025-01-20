var time;
time=1
switch argument0{

    case 3: case 4:
    case 7: case 12:
    case 16: case 19: case 24: case 25: case 26: case 27: case 30:
	case WeaponType.LightningOrb:
        time=2
    break;

    
    case 9:
	case 28:
	case WeaponType.DesirePot:
    case 101:case 102:case 103:
    case 115:
        time=3
    break;
    
    
}
return time;
