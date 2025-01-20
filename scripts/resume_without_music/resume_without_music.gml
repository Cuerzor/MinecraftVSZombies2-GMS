LevelMain.pausing=0
LevelMain.paused = 0
with (LevelObject) {
    if (pausable){
		speed = prev_speed;
		image_speed = prev_image_speed;
		gravity = prev_gravity;
		path_speed = prev_path_speed;
		timeline_speed = prev_timeline_speed;
    }
}
with (PauseDialog)
	instance_destroy()
