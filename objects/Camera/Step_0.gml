camera_set_view_target(view_camera[0],id)

level_back_timer = timer_go(level_back_timer);
if (alarm_triggered(level_back_timer))
{
	stage = 1;
	camera_move(1,1);
}

move_timer = timer_go(move_timer);
if (move_timer <= 0)
{
	event_user(0);
}

stage_two_timer = timer_go(stage_two_timer);
if (alarm_triggered(stage_two_timer))
{
	event_user(1);
}

character_start_timer = timer_go(character_start_timer);
if (alarm_triggered(character_start_timer))
{
	var order;
	order = 1
	if global.level == 3.07 or global.level == 4.09 
		order = 11

	character_start(code_to_chapter(global.level),code_to_level(global.level),order)
}

if (shake> 0){
    
    shake_x = random(shake_size*2)-shake_size
    shake_y = random(shake_size*2)-shake_size
    if shake = 1{
        shake_x = 0
        shake_y = 0
    }
    shake -= 1
    x=sx+shake_x
    y=sy+shake_y
}
else
{
    shake_size = 3
    shake_x = 0
    shake_y = 0
    
    if (sx!=x)sx=x
    if (sy!=y)sy=y
}

    
x = max(400,x);
y = max(300,y);
if global.level<13{
	if !level_cleared(max(global.level,0)){
	    switch (global.level)
		{
			case 3.02: case 3.04: case 3.07: 
			case 4.04: case 4.07: case 4.09:
				hasPlot = 1;
				break;
		}
	}
}