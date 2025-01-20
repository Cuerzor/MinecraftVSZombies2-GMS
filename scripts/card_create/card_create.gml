/// @param x
/// @param y
/// @param type
/// @param command

var crd = instance_create_depth(argument0,argument1,0,Card);

with (crd)
{
	type = argument2;
	command = argument3;
	card_type_choose()
	event_user(0)
	if EnemyController.total_rounds> 0
	{
		if (command)
		{
			switch(card_get_cooldown(type)){
				case 1: LevelMain.card_command_reload_time=225
				break;
				case 2: LevelMain.card_command_reload_time=900
				break;
				case 3: LevelMain.card_command_reload_time=1500
				break;
	
			}
			if LevelMain.difficulty == game_difficulty.Easy{
				LevelMain.card_command_reload_time*=0.8
			}
			LevelMain.card_command_reload_time = round(LevelMain.card_command_reload_time)
		}
	}
}
return crd;
