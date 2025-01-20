event_inherited()

character_start_timer = 0;
next_wave_timer = 0;
advance_wave_timer = 0;

drop=0
opened=0
dropped=0
wave=1
open=0
start=0
remainLife=0
maxHP=0
EnemyNumber = 0;
flg=0
fnl=0
pausing = 0;
pausable = false;
rounds = 0;
hundred_thousand_rounds = 0;
total_rounds = rounds + hundred_thousand_rounds*100000;

spawner_release_timer = 0;

title_created = 0;

snowscreen_sound = noone;

StarShardChance=-35
RedStoneChance=0

whistled=0
train_sound = -4

EnemyController_enemy_init()
waveInterval=0
totalWave=999999
dropx=0
dropz=0

zombie_cry_timer = 1
next_round_timer = 0

EnemyTypeCount = EnemyType.MutantZombie;

Bolt=0
Boltx=0
Bolty=0
nightmare_timer = -1

switch global.level{
        case 0:case 2.06:case 3.01:case 4.01:REGU=1;LEAT=1;IRON=1;break;
        case 1.01:case 2.01:REGU=1;LEAT=1;break;
        case 1.02:REGU=1;LEAT=1;SKEL=1;break;
        case 1.03:REGU=1;LEAT=1;IRON=1;SKEL=1;break;
        case 1.04:REGU=1;LEAT=1;IRON=1;SKEL=1;GHOS=1;break;
        case 1.05:REGU=1;LEAT=1;IRON=1;SKEL=1;GHOS=1;GARG=1;break;
        case 1.06:GHOS=1;break;
        case 1.07:REGU=1;LEAT=1;IRON=1;SKEL=1;GHOS=1;GARG=1;MUMM=1;break;
        case 1.08:REGU=1;LEAT=1;IRON=1;SKEL=1;GHOS=1;GARG=1;MUMM=1;break;
        case 1.09:case 1.10:case 1.11:REGU=1;LEAT=1;IRON=1;SKEL=1;GHOS=1;GARG=1;MUMM=1;WERE=1;break;
        case 2.02:REGU=1;LEAT=1;SPID=1break;
        case 2.03:REGU=1;LEAT=1;IRON=1;SPID=1;break;
        case 2.04:case 2.05:REGU=1;LEAT=1;IRON=1;SPID=1;CAVE=1;break;
        case 2.07:REGU=1;LEAT=1;IRON=1;SPID=1;GHAS=1;break;
        case 2.08:REGU=1;LEAT=1;IRON=1;SPID=1;CAVE=1;GHAS=1;break;
        case 2.09:REGU=1;LEAT=1;IRON=1;SPID=1;CAVE=1;MOTH=1;break;
        case 2.10:case 2.11:REGU=1;LEAT=1;IRON=1;SPID=1;CAVE=1;GHAS=1;MOTH=1;break;
        case 3.02:REGU=1;LEAT=1;IRON=1;SKEL=1;REVE=1;break;
        case 3.03:REGU=1;LEAT=1;IRON=1;CAVE=1;REVE=1;break;
        case 3.04:REGU=1;LEAT=1;IRON=1;GHAS=1;REVE=1;BERS=1;break;
        case 3.05:REGU=1;LEAT=1;IRON=1;GHOS=1;GARG=1;REVE=1;BERS=1;break;
		case 3.07:REGU=1;LEAT=1;IRON=1;WERE=1;REVE=1;BERS=1;DULL=1;break;
		case 3.08:REGU=1;LEAT=1;IRON=1;MUMM=1;REVE=1;BERS=1;DULL=1;break;
		case 3.09:REGU=1;LEAT=1;IRON=1;GHAS=1;REVE=1;DULL=1;CHAR=1;break;
		case 3.10:case 3.11:REGU=1;LEAT=1;IRON=1;REVE=1;BERS=1;DULL=1;CHAR=1;break;
		
		case 4.02:REGU=1;LEAT=1;IRON=1;REFL=1;break;
		case 4.03:REGU=1;LEAT=1;IRON=1;GHOS=1;REFL=1;break;
		case 4.04:REGU=1;LEAT=1;IRON=1;REFL=1;WICK=1;break;
		case 4.05:REGU=1;LEAT=1;IRON=1;REFL=1;WICK=1;MUMM=1;break;
		case 4.07:REGU=1;LEAT=1;IRON=1;REFL=1;WICK=1;SHIK=1;break;
		case 4.08:REGU=1;LEAT=1;IRON=1;SKEL=1;GHAS=1;REFL=1;SHIK=1;break;
		case 4.09: case 4.10: case 4.11: REGU=1;LEAT=1;IRON=1;REFL=1;WICK=1;SHIK=1;EMPE=1;break;
    }

if floor(global.level) == 13{
	REGU=1;LEAT=1;
}

enemy_controller_data_init();