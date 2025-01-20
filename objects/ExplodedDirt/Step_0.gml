event_inherited();
if (pausing) exit;

destroy_timer = timer_go(destroy_timer);
if (alarm_triggered(destroy_timer))
{
	instance_destroy();
}