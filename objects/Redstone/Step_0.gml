event_inherited()

if LevelMain.difficulty == game_difficulty.Easy
	energy = 50;
else 
	energy = 25;

if pausing exit;

if (!moving)
{
	disappear_timer = alarm_go(disappear_timer);
	if (disappear_timer <= 0)
	{
		image_alpha-=1/15
		if(image_alpha<=0)
		{
			instance_destroy()
		}
	}
}


if (moving=1)
{
	x += (Energy.x+23-x)/5
	y += (Energy.y+23-y)/5
	if (point_distance(x,y,Energy.x+23,Energy.y+23) < 4){
	/*if image_alpha == 1{
		if LevelMain.difficulty == game_difficulty.Easy{
			LevelMain.display_energy+=50
		}else LevelMain.display_energy+=25
	}*/
	image_xscale+=0.1
	image_yscale+=0.1
	image_alpha-=0.1
	if image_alpha <= 0 instance_destroy()
	}

    //move_towards_point(Energy.x+23,Energy.y+23,point_distance(x,y,Energy.x+23,Energy.y+23)/5)
	
    NoShadow=1
}
if LevelMain.minigame=2 and yspeed=0 
    event_perform(ev_mouse,ev_left_press)