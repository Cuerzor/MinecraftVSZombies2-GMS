/// @description

if (load)
{
	if (instance_exists(LevelObject))
	{
		with (LevelObject)
		{
			instance_destroy();
		}
	}
	
	level_load(get_save_path(global.level))
	music=LevelMain.LoadMusic
	mm_set_position(music,LevelMain.MusicPositon)
	Wallet.display_timer=150
	LevelMain.pausing=1
	LevelMain.Loading=1
	var dia;
	dia=instance_create_depth(Camera.x-192,Camera.y-96,-1000,ContinueDialog)
	dia.obj=id
	//global.shadowSurface = sur_create(global.shadowSurface,1400,600);
	//global.lightSurface = sur_create(global.lightSurface,1400,600);
	//global.darkSurface = sur_create(global.darkSurface,1400,600);
}
instance_destroy()