enum CameraMode
{
	Level = 1,
	EnteringHouse = 2,
	Tutorial = 3,
	ViewField = 4
}

var half_distance,half2;

if shake_x=0{
    switch mode{
        case CameraMode.Level:
            if stage=0{
				if moving_time < 30 moving_time+=1
				x = lerp(origin_x,1000, ease_in_and_out(moving_time / 30));
                    if (moving_time==30) and setted = 0{
                        stage_two_timer = 30;
                        setted = 1
                    }
            }
            if stage=1{
				if moving_time < 30 moving_time+=1
                x = lerp(origin_x, 620, ease_in_and_out(moving_time / 30));
                    if (moving_time==30) and setted = 0{
                        LevelMain.alarm[3]=30
                        setted = 1
                    }
                
            }
			break;


        case CameraMode.EnteringHouse:
			if moving_time < 30 moving_time+=1
            x = lerp(origin_x, 400, ease_in_and_out(moving_time / 30));
			break;
        
        
        case CameraMode.Tutorial:
			if moving_time < 30 moving_time+=1
            x = lerp(origin_x,620, ease_in_and_out(moving_time / 30 ));
            if (moving_time==30) and setted = 0
			{
                LevelMain.alarm[2]=30
                setted = 1;
            }
			break;
			
		case CameraMode.ViewField:
			if (stage == 0)
			{
				if moving_time < 30
				{
					moving_time+=1
					x = lerp(origin_x,620, ease_in_and_out(moving_time / 30 ));
	                if (moving_time==30) and setted = 0
					{
	                    viewing_field = true;
	                    setted = 1
	                }
				}
            }
            if (stage == 1)
			{
				if moving_time < 30
				{
					moving_time+=1
	                x = lerp(origin_x,1000, ease_in_and_out(moving_time/30));
	                if (moving_time==30) and setted = 0
					{
	                    CardChooser.viewing_field = false;
						stage = 0;
	                    setted = 1
	                }
				}
                
            }
			break;
    }
}