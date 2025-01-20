switch argument0{
    case EnemyType.Zombie: 
	case EnemyType.FlagZombie: 
	case EnemyType.Imp:
	case EnemyType.Pot:
	case EnemyType.SoulSand:
        return 1;
    break;
    
    case EnemyType.LeatherCappedZombie: 
	case EnemyType.Skeleton: 
	case EnemyType.Ghost: 
	case EnemyType.Spider: 
	case EnemyType.CaveSpider: 
	case EnemyType.Berserker: 
	case EnemyType.SpellZombie: 
	case EnemyType.DullahanHead: 
	case EnemyType.ParasiteTerror:
	case EnemyType.ReverseSatellite:
        return 2;
    break;
    
    case EnemyType.Werewolf: 
	case EnemyType.Ghast: 
	case EnemyType.MotherTerror: 
	case EnemyType.Reverser: 
	case EnemyType.Anubisand: 
	case EnemyType.ReflectionBarrierZombie: 
	case EnemyType.SkeletonHorse:
	case EnemyType.SkeletonMage:
	case EnemyType.SkeletonWarrior:
        return 3;
    break;
    
    case EnemyType.Gargoyle: 
	case EnemyType.Mummy: 
	case EnemyType.WickedHermitZombie: 
	case EnemyType.ShikaisenZombie:
	case EnemyType.EmperorZombie: 
        return 4;
    break;
    
    case EnemyType.IronHelmetedZombie: 
	case EnemyType.Dullahan: 
        return 5;
    break;
	
	case EnemyType.HellChariot: 
		return 9;
    break;
	
	case EnemyType.MutantZombie:
		return 10;
		break;
		
	default:
		return 0;
		break;
}