var type;
type = 0;
switch (argument0){
    case 1: type=REGU;break;
    case 2: type=LEAT;break;
    case 3: type=IRON;break;
    case 5: type=SKEL;break;
    case 6: type=GHOS;break;
    case 7: type=GARG;break;
    case 8: type=MUMM;break;
    case 9: type=WERE;break;
    case 10: type=SPID;break;
    case 11: type=CAVE;break;
    case 12: type=GHAS;break;
    case 13: type=MOTH;break;
    case 15: type=REVE;break;
    case 16: type=BERS;break;
    case 17: type=DULL;break;
    case 18: type=CHAR;break;
    case 19: type=ANUB;break;
	case 20: type=REFL;break;
	case 21: type=SPEL;break;
	case 22: type=WICK;break;
	case EnemyType.ShikaisenZombie: type = SHIK; break;
	case EnemyType.EmperorZombie: type = EMPE; break;
	case EnemyType.MutantZombie: type = MUTA; break;
}
return type;