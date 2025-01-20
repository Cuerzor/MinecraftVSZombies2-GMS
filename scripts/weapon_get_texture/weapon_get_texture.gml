var tex;
tex=3
switch argument0{

    //Steel
    case 11:
    case 15:case 16:
    case 22:case 25:case 26:
    case 102:case 103:
        tex=4 
    break;

    //Grass
    case 4:case 9:case 13:case 20: case 30:
        tex=5 
    break;

    //Wood
    case 10:case 12:case 21:case 24:case 29: case WeaponType.GunpowderBarrel:
        tex=7 
    break;
    
    case 115:
        tex=9
    break;
	
	case WeaponType.LightningOrb:
		tex = TextureType.Barrier;
		break;
}
return tex;
