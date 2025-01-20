event_inherited()

if (pausing) exit;

disappear_timer = alarm_go(disappear_timer);
if (alarm_triggered(disappear_timer))
{
	audio_play_sound(sndSmokey,10,0);
	instance_destroy();
}

x=camera_get_view_x(view_camera[0])
y=camera_get_view_y(view_camera[0])

