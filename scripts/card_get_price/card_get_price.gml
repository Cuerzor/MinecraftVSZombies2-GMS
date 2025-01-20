var prc;
prc=9999
switch argument0{

	case 5:
		prc=0;
		break;

    case -1: case 4: case 6: case 7: case 13: case 16: case 24: case 122:
		prc=25;
		break;
		
    case -3: case 2: case 3: case 30: case WeaponType.LightningOrb: case WeaponType.GunpowderBarrel:
		prc=50;
		break;

	case 8: case 15: case 19: case 20: case 25: case 32:
		prc=75;
		break;

    case 1: case 21: case 22: case 23: case 101:
		prc=100;
		break;
    
	case 9: case 14: case 17: case 27: case 31: case 102: case 115:
		prc=125;
		break;
		
	case 12: case 28:
		prc=150;
		break;
		
	case 11: case 18: case 26: case 29: case 33:
	case WeaponType.HellFire:
		prc=175;
		break;
	
    case -2: case WeaponType.DesirePot:
		prc=200;
		break;

    case 10: 
		prc=225;
		break;
		
	case WeaponType.GoldenDropper:
		prc = 275;
		break;
}
return prc;
