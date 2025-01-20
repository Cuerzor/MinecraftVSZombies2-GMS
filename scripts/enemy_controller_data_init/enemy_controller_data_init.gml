with (EnemyController)
{
	if code_to_chapter(global.level) != 13{
		switch global.level{
		    case 0:totalWave=20;waveInterval=10;pro=1.15
		    break;
		    case 1.01:totalWave=10;waveInterval=10;pro=1.1
		    break;
		    case 1.02:totalWave=12;waveInterval=12;pro=1.11
		    break;
		    case 1.03:totalWave=16;waveInterval=8;pro=1.12
		    break;
		    case 1.04:totalWave=20;waveInterval=10;pro=1.125
		    break;
		    case 1.05:totalWave=22;waveInterval=11;pro=1.13
		    break;
		    case 1.06:totalWave=20;waveInterval=10;pro=1.1
		    break;
		    case 1.07:totalWave=21;waveInterval=7;pro=1.12
		    break;
		    case 1.08:totalWave=24;waveInterval=8;pro=1.125
		    break;
		    case 1.09:totalWave=27;waveInterval=9;pro=1.127
		    break;
		    case 1.10:totalWave=30;waveInterval=10;pro=1.13
		    break;
		    case 1.11:totalWave=30;waveInterval=15;pro=1.1
		    break;
		    case 2.01:totalWave=10;waveInterval=5;pro=1.1
		    break;
		    case 2.02:totalWave=14;waveInterval=7;pro=1.12
		    break;
		    case 2.03:totalWave=16;waveInterval=8;pro=1.125
		    break;
		    case 2.04:totalWave=18;waveInterval=9;pro=1.127
		    break;
		    case 2.05:totalWave=20;waveInterval=10;pro=1.128
		    break;
		    case 2.06:totalWave=22;waveInterval=11;pro=1.115
		    break;
		    case 2.07:totalWave=24;waveInterval=8;pro=1.13
		    break;
		    case 2.08:totalWave=26;waveInterval=13;pro=1.135
		    break;
		    case 2.09:totalWave=27;waveInterval=9;pro=1.137
		    break;
		    case 2.10:totalWave=27;waveInterval=9;pro=1.14
		    break;
		    case 2.11:totalWave=30;waveInterval=15;pro=1.13
		    break;
		    case 3.01:totalWave=10;waveInterval=5;pro=1.12
		    break;
		    case 3.02:totalWave=12;waveInterval=6;pro=1.13
		    break;
		    case 3.03:totalWave=16;waveInterval=8;pro=1.133
		    break;
		    case 3.04:totalWave=18;waveInterval=9;pro=1.135
		    break;
		    case 3.05:totalWave=20;waveInterval=10;pro=1.137
		    break;
			case 3.07:totalWave=22;waveInterval=11;pro=1.137
		    break;
			case 3.08:totalWave=24;waveInterval=8;pro=1.138
		    break;
			case 3.09:totalWave=28;waveInterval=14;pro=1.13
		    break;
			case 3.10:totalWave=30;waveInterval=10;pro=1.138
		    break;
			case 3.11:totalWave=30;waveInterval=15;pro=1.11
		    break;
			case 4.01:totalWave=10;waveInterval=5;pro=1.123
		    break;
			case 4.02:totalWave=12;waveInterval=6;pro=1.125
		    break;
			case 4.03:totalWave=16;waveInterval=8;pro=1.126
		    break;
			case 4.04:totalWave=18;waveInterval=9;pro=1.126
		    break;
			case 4.05:totalWave=20;waveInterval=10;pro=1.126
		    break;
			case 4.07:totalWave=22;waveInterval=11;pro=1.128
		    break;
			case 4.08:totalWave=24;waveInterval=12;pro=1.129
		    break;
			case 4.09:totalWave=27;waveInterval=9;pro=1.14
		    break;
			case 4.10:totalWave=30;waveInterval=10;pro=1.132
		    break;
			case 4.11:totalWave=30;waveInterval=15;pro=1.11
				break;
		}
	}else{
		EnemyController_enemy_endless_set()
	}
}