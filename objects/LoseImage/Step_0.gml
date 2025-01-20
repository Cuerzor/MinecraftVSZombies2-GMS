if image_xscale<1 image_xscale+=0.05
if image_yscale<1 image_yscale+=0.05

destroy_timer = timer_go(destroy_timer);
if (destroy_timer <= 0)
{
	with instance_create_depth(Camera.x-128,Camera.y-64,-1010,Dialog)
	{
	    type=1
	}

	instance_destroy()
}

if (shaketime> 0){
    shake_x = random(10)-5
    shake_y = random(10)-5
    shaketime -= 1
}
else
{
    shake_x = 0
    shake_y = 0
}

