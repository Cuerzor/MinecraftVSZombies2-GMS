var ds;
ds=sndZombieDeath
switch(argument0){
    
    case 1: case 2: case 3: case 4: case 20: case 21: ds = sndZombieDeath;
    break;
    case EnemyType.Skeleton: case EnemyType.SkeletonWarrior: case EnemyType.SkeletonMage:
		ds = sndSkeletonDeath;
		break;
    case 6: ds = sndGhostDeath;
    break;
    case 7: ds = sndGargoyleDeath;
    break;
    case 8: ds = choose(sndMummyDeath1,sndMummyDeath2);
    break;
    case 9: ds = sndWolfDeath;
    break;
    case 10:case 11: ds = sndSpiderDeath;
    break;
    case 12: ds = sndGhastDeath;
    break;
	case 13:case 14: ds = sndTerrorDeath;
    break;
    case 15:case 16:case 17:case 18:case 19:case 67: ds = sndWitherSkeletonDeath;
    break;
    case 63: ds = sndMutantDeath;
    break;
    case 64: ds = sndImpDeath;
    break;
    case 65: ds = sndPowerOff;
    break;
	case 66: ds = sndSkeletonHorseDeath;
    break;
	case 68: ds =choose(sndSand1,sndSand2,sndSand3,sndSand4);
    break;
	case EnemyType.Pot: ds =choose(sndPotBreak1,sndPotBreak2,sndPotBreak3,sndPotBreak4,sndPotBreak5);
    break;
    
}
return ds;