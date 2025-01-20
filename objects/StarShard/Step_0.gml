event_inherited();
if pausing {
	hspeed = 0
	vspeed = 0
	exit;
}

twinkle_timer = alarm_go(twinkle_timer);
if (twinkle_timer <= 0)
{
	if moving=0{
		alp+=0.5
		image_alpha=sin(alp)
	}
	else 
		image_alpha=1
}

destroy_timer = alarm_go(destroy_timer);
if (destroy_timer <= 0)
{
	instance_destroy();
}


mask_index=sprStarShardRing

if (moving=1){
	var target_x =608+16, target_y=560+16;
	with (StarShardSlot)
	{
		target_x = x+16
		target_y = y+16
	}
	xsc-=xsc/2
	ysc-=ysc/2
	move_towards_point(target_x,target_y,point_distance(x,y,target_x,target_y)/10)
	if speed<=1.7 {
	    speed=0
	    image_alpha-=0.1 
	    image_xscale+=0.1
	    image_yscale+=0.1
	    if image_alpha<=0 instance_destroy()
	}

}else{
    xsc=sin(xsca)*0.15
    ysc=sin(ysca)*0.15
    xsca+=pi/10
    ysca+=pi/10
	if image_index = 1{
        vspeed+=-0.3
    }
    
    if image_index = 2{
        direction+=3
    }
	
	if image_index = 3{
        speed *= 0.9
    }
	
	if bbox_right>camera_get_view_x(view_camera[0])+camera_get_view_width(view_camera[0]) {
        x-=bbox_right-camera_get_view_x(view_camera[0])-camera_get_view_width(view_camera[0])-1
        hspeed=-hspeed
    }
    if bbox_left<camera_get_view_x(view_camera[0]) {
        x+=camera_get_view_x(view_camera[0])-bbox_left+1
        hspeed=-hspeed
    }if bbox_bottom>camera_get_view_y(view_camera[0])+camera_get_view_height(view_camera[0]) {
        y-=bbox_bottom-camera_get_view_y(view_camera[0])-camera_get_view_height(view_camera[0])-1
        vspeed=-vspeed
    }
    if bbox_top<camera_get_view_y(view_camera[0])+72 {
        y+=camera_get_view_y(view_camera[0])+72-bbox_top+1
        vspeed=-vspeed
    }
	
}ring_angle+=3
ring_angle2+=3
if ring_angle2>=180 ring_angle2-=180
ring_angle_out+=2
ring_angle2_out+=2
if ring_angle2_out>=180 ring_angle2-=180


