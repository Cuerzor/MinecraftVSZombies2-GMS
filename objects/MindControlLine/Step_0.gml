event_inherited();
if pausing exit;

disappear_timer=timer_go(disappear_timer)
if alarm_triggered(disappear_timer){
    instance_destroy()
}
speed -= 0.05
speed = max(0,speed)

