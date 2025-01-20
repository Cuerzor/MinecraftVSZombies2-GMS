with (LevelObject){
    if (pausable) {
		prev_speed = speed;
	    prev_image_speed = image_speed;
	    prev_gravity = gravity;
	    prev_path_speed = path_speed;
	    prev_timeline_speed = timeline_speed

        speed = 0;
        path_speed = 0;
        image_speed = 0;
        gravity = 0;
        timeline_speed = 0;
    }
}
