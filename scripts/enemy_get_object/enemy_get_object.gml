switch(argument0){
    
    case EnemyType.Zombie:
	case EnemyType.LeatherCappedZombie:
	case EnemyType.IronHelmetedZombie:
	case EnemyType.FlagZombie:
	case EnemyType.ReflectionBarrierZombie: 
		return Zombie;
		break;
    case EnemyType.Skeleton: 
		return Skeleton;
		break;
    case EnemyType.Ghost: 
		return Ghost;
		break;
    case EnemyType.Gargoyle: 
		return Gargoyle;
		break;
    case EnemyType.Mummy: 
		return Mummy;
		break;
    case EnemyType.Werewolf: 
		return Werewolf;
		break;
    case EnemyType.Spider: 
		return Spider;
		break;
    case EnemyType.CaveSpider: 
		return CaveSpider;
		break;
    case EnemyType.Ghast: 
		return Ghast;
		break;
    case EnemyType.MotherTerror: 
		return MotherTerror;
		break;
    case EnemyType.ParasiteTerror: 
		return ParasiteTerror;
		break;
    case EnemyType.Reverser: 
		return Reverser;
		break;
    case EnemyType.Berserker: 
		return Berserker;
		break;
	case EnemyType.Dullahan: 
		return Dullahan;
		break;
	case EnemyType.HellChariot: 
		return HellChariot;
		break;
	case EnemyType.Anubisand: 
		return Anubisand;
		break;
	case EnemyType.SpellZombie: 
		return SpellZombie;
		break;
	case EnemyType.WickedHermitZombie: 
		return WickedHermitZombie;
		break;
	case EnemyType.ShikaisenZombie: 
		return ShikaisenZombie;
		break;
	case EnemyType.EmperorZombie: 
		return EmperorZombie;
		break;
	case EnemyType.ZombieUFO: 
		return ZombieUFO;
		break;
    case EnemyType.MutantZombie: 
		return MutantZombie;
		break;
    case EnemyType.Imp: 
		return Imp;
		break;
    case EnemyType.ReverseSatellite: 
		return ReverseSatellite;
		break;
    case EnemyType.SkeletonHorse: 
		return SkeletonHorse;
		break;
	case EnemyType.DullahanHead: 
		return DullahanHead;
		break;
	case EnemyType.SoulSand: 
		return SoulSand;
		break;
	case EnemyType.SkeletonWarrior: 
		return SkeletonWarrior;
		break;
	case EnemyType.SkeletonMage: 
		return SkeletonMage;
		break;
	case EnemyType.Pot: 
		return Pot;
		break;
	
    default:
		return noone;
}