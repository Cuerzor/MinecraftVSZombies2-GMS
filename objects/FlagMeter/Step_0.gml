event_inherited();
if pausing exit;

if LevelMain.stage!= 13{

	var icon_target_x;
	icon_target_x = 123-120/EnemyController.totalWave*(EnemyController.wave-1);
	if (icon_x>icon_target_x and icon_x>5 )
	{
		icon_x-=4/EnemyController.totalWave
	}

	if LevelMain.death=1 instance_destroy()

	for(var i=0; i<huge_wave_count; i++){
	    if instance_exists(EnemyController)
		{
			if EnemyController.wave>=banner_rise_wave[i] and banner_y[i]>3 
				banner_y[i]-=11/30
		}
	}
}else{
    icon_target_x=123-120*(min(max((EnemyController.timeline_position-217)/6355,0),6355))
    if icon_x>icon_target_x and icon_x>5 
		icon_x-=1/5
}

