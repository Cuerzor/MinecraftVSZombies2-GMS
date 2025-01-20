/// @description 游戏开始前的事件
var lvl = global.level;

if (EnemyController.total_rounds == 0 and difficulty != game_difficulty.Hard) or stage == 1 or stage == 4{
	summon_cart()
	switch (lvl)
	{
	
		case 1.02: summon_coffin(9,1.5,3) break;
		case 1.03: summon_coffin(9,1.5,5) break;
		case 1.04: summon_coffin(9,1.5,7) break;
		case 1.05: summon_coffin(9,1.5,9) break;
		case 1.07: summon_coffin(9,1.5,11) break;
		case 1.08: summon_coffin(9,1.5,13) break;
		case 1.09: summon_coffin(9,1.5,14) break;
		case 1.10: summon_coffin(9,1.5,15) break;
		case 1.11: summon_coffin(9,1.5,16) break;
	
		case 4.01: summon_spawner(9,1.5,1) break;
		case 4.02: summon_spawner(9,1.5,2) break;
		case 4.03: summon_spawner(9,1.5,3) break;
		case 4.04: summon_spawner(9,1.5,4) break;
		case 4.05: summon_spawner(9,1.5,5) break;
		case 4.07: summon_spawner(9,1.5,6) break;
		case 4.08: summon_spawner(9,1.5,7) break;
		case 4.09: summon_spawner(9,1.5,8) break;
		case 4.10: summon_spawner(9,1.5,9) break;
		case 4.11: summon_spawner(9,1.5,10) break;
	
		case 13.01: summon_coffin(9,1.5,3) break;
		case 13.04: summon_spawner(9,1.5,3) break;
	}
	alarm[2]=60
}else{
	alarm[2]=1
}

