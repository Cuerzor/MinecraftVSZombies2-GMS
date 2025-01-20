event_inherited();

if (pausing) exit;

destroy_timer = timer_go(destroy_timer);
if (alarm_triggered(destroy_timer))
{
	instance_destroy()
}

if (shake> 0){
    shake_x = random(10)-5
    shake_y = random(10)-5
    shake -= 1
}
else
{
    shake_x = 0
    shake_y = 0
}


