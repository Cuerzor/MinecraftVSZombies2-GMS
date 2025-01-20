event_inherited();

icon_x=123

image_speed = 0

if LevelMain.stage!=13{
    huge_wave_count = EnemyController.totalWave/EnemyController.waveInterval;
    var i;
    for(i=0; i<huge_wave_count; i++){
        banner_x[i]=5 + (120-(i+1)*(120/huge_wave_count))
		banner_y[i]=14
        banner_rise_wave[i]=(i+1)*EnemyController.waveInterval+1
    }
}

