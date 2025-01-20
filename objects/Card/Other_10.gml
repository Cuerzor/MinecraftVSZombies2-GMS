/// @description 开场刷新冷却时间
// You can write your code in this editor
if EnemyController.total_rounds<= 0 and type >0{
	if (command)
	{
		switch(card_get_cooldown(type)){
			case 1:LevelMain.card_command_reload_time=1
			break;
			case 2:LevelMain.card_command_reload_time=600
			break;
			case 3:LevelMain.card_command_reload_time=1050
			break;
	
		}

		if LevelMain.difficulty == game_difficulty.Easy{
			LevelMain.card_command_reload_time*=0.8
		}
		LevelMain.card_command_reload_time = round(LevelMain.card_command_reload_time)
		LevelMain.card_command_reload_progress = 0;
	}
	else
	{
		switch(card_get_cooldown(type)){
			case 1:LevelMain.card_reload_time[type]=1
			break;
			case 2:LevelMain.card_reload_time[type]=600
			break;
			case 3:LevelMain.card_reload_time[type]=1050
			break;
	
		}

		if LevelMain.difficulty == game_difficulty.Easy{
			LevelMain.card_reload_time[type]*=0.8
		}
		LevelMain.card_reload_time[type] = round(LevelMain.card_reload_time[type])
		LevelMain.card_reload_progress[type] = 0;
	}
}