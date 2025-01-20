event_inherited()
if pausing exit;

if (object_index != Diamond)
{
	destroy_timer = alarm_go(destroy_timer);
	if (destroy_timer <= 0)
	{
		image_alpha-=1/15
		if(image_alpha<=0)
		{
			instance_destroy()
		}
	}
}

if (moving=1){
	x+=(Wallet.x+15-x)/10
	y+=(Wallet.y+15-y)/10
    NoShadow=1
    xsc=1
	image_alpha = 1;
}else {
    if yspeed = 0{
        if LevelMain.minigame=2 or LevelMain.stage == 13
            event_perform(ev_mouse,ev_left_press)
        if object_index!=Diamond{
            sp+=pi/30
            xsc=abs(cos(sp))
        }
    }
}

