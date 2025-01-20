event_inherited();

depth = -z

if pausing exit;

destroy_timer = timer_go(destroy_timer);
if (alarm_triggered(destroy_timer))
{
	image_speed = -1;
}

if released == 0{
    if image_index < 3{
        image_speed = 1
        destroy_timer = 30;
    }
    else{
        image_speed = 0
        released = 1
        var ty,zombie;
        ty = choose(1,1,1,1,1,2,2,3)
        zombie=instance_create_depth(x,z,depth-1,Zombie)
        with Room if row=other.row and type=1 
            zombie.boat=1
        zombie.mode=1
        zombie.type=ty
    }
}

if image_index <= 0 and released instance_destroy()
position_set(0,-58)

