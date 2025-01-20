event_inherited()
row=get_row(z+lengthdir_y(16,image_angle))

if pausing exit;

if !instance_exists(stickObj) stickObj=-4
else if stickObj.dead or 
    (stickObj.texture=3 or stickObj.texture=4 or stickObj.texture=6 or stickObj.texture=9 or stickObj.texture=11) 
    stickObj=-4

if sticking 
    if stickObj=-4 or sticktime<=0{
        sticking=0
        rebounded=1
        if instance_exists(stickObj) xspeed=stickObj.xspeed
        stickObj=-4
        sticktime=0
        
}


if sticking{
    sticktime-=1
    xspeed = 0
	zspeed = 0
    x=stickObj.x-stickx
    height=stickObj.height-stickh
    z=stickObj.z

}

if rebounded{
    image_alpha-=0.1
    image_angle+=50
    falling_speed -= 3
    height+=falling_speed
    NoShadow=1
    if image_alpha <= 0 instance_destroy()
}
