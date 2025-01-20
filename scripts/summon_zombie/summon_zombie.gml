/// @param zombie_type
/// @param row
/// @param number


var zrow,zombie_type,zombie,zy,zx;
zombie=-4
zrow=1
zombie_type=1
zx = level_left_border + 830
if room == roomDancingRoom zx = 830


repeat(argument2){

if argument1=0 {
    zrow=irandom_range(1,LevelMain.row_count)
}

if argument1<0 and argument1>=-6  {
    do
    {
    zrow=irandom_range(1,LevelMain.row_count)
    }
    until zrow!=-argument1
}



if argument0=0 zombie_type=irandom(11)+1
else zombie_type=argument0

if LevelMain.stage=2 {
        if (EnemyController.wave<3 and global.level!=-1 and EnemyController.total_rounds<=0) or 
        (zombie_type>4 
		and zombie_type!=EnemyType.Ghost 
		and zombie_type!=EnemyType.CaveSpider  
		and zombie_type!=EnemyType.Ghast 
		and zombie_type!=EnemyType.Anubisand
		and zombie_type!=EnemyType.MutantZombie) {
            do {
                zrow=irandom_range(1,6) 
            }until zrow=1 or zrow=6
    }
}

if argument1>0 and argument1<=LevelMain.row_count 
	zrow=argument1

zy=(zrow+1.4)*80
if LevelMain.row_count=6 zy=zrow*80+72
if LevelMain.stage = 3 or LevelMain.stage == 4 or LevelMain.stage == 13 zy=zrow*80+152

if zombie_type = 18{
	if (!EnemyController.whistled){
		audio_play_sound(sndWhistle,100,0)
		EnemyController.whistled = 1
	}
}

switch (zombie_type){
	case 1:case 2:case 3:case 4:
		zombie=enemy_create(zx,zy,zombie_type)
		with Room if row=zrow and type=1 {
			zombie.boat=1
		}
	break;
	
	case 10:case 11:case 13:case 17:case 66:
		zombie=enemy_create(zx+26,zy,zombie_type)
	break;
	
	case EnemyType.ShikaisenZombie:
		zombie=enemy_create(zx,zy,zombie_type)
		shikaisen_pot_create(zombie);
		break;
	
	case 18:case 63:
		zombie=enemy_create(zx+100,zy,zombie_type)
	break;
	
	case 65:
		zombie=enemy_create(200,300,zombie_type)
	break;

	default:
		zombie=enemy_create(zx,zy,zombie_type)
	break;
}

}
return zombie;
