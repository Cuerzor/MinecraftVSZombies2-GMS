if type == 100{
	if !saved{
		saved = 1
		
		LevelMain.delete_save = 0
		pause_object_all()
		LevelMain.pausing=1
		
		level_save(get_save_path(global.level))
		LevelMain.pausing=0
		LevelMain.paused = 0
	}else{
		camera_move(30,1)
		LevelMain.choosing=1
		enemy_controller_preview_enemies()
		
		music_play(mscChoosing)
		LevelMain.ReadySetWeapon = 1
		hide_gui()
		Camera.stage = 0
		instance_destroy()
	}
}
else
{
	instance_destroy()
}