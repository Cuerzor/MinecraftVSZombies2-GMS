/// @description 设置对话人物
if !hasPlot{
	if global.Cards<=global.CardSlots or LevelMain.minigame == 4 or code_to_level(global.level) == 11 or global.level=0{
		stage =1
		camera_move(1,1)
	}else{
		instance_create_depth(camera_get_view_x(view_camera[0]),-72,-820,Energy)
		instance_create_depth(camera_get_view_x(view_camera[0])+(global.CardSlots+1)*48,-72,-820,PickaxeSlot)
		instance_create_depth(camera_get_view_x(view_camera[0])+600,-40,-820,Button4)
		instance_create_depth(camera_get_view_x(view_camera[0]),600,-820,CardChooser)
	}
}else{
    character_init()
	with (Character)
	{
		switch (global.level){
			case 3.02:villager = 1;break;
			case 3.04:cuerzor = 2;break;
			case 3.07:cuerzor = 5;break;
			case 4.04:
				futo = 2;
				futo_position = -1;
				villager = 1;
				toziko = 1;
				cuerzor = 1;
				break;
			case 4.07:
				futo = 1;
				toziko_position = -1;
				toziko = 1;
				break;
		}
	}
    character_start_timer = 30;
}

