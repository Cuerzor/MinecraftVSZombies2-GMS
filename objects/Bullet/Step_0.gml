event_inherited();
if pausing exit;

if (directional)
{
	if (!rebounded)
	{
		if (image_xscale < 0)
		{
			image_angle = speed_get_angle(xspeed, zspeed, yspeed) + 180;
		}else
		{
			image_angle = speed_get_angle(xspeed, zspeed, yspeed);
		}
	}
}

if hasPS partSystem = ps_create(partSystem,depth-1);

position_update(hoffset)

row=get_row(z)
depth = -z-6

//触碰边缘
if !undead {
	if LevelMain.stage == 0 or LevelMain.stage == 1{
		if z<120 {
			z = 120
			event_user(1)	
		}
	}if LevelMain.stage == 2{
		if z<80 {
			z = 80
			event_user(1)	
		}
	}
	if LevelMain.stage == 4{
		if z<100 {
			z = 100
			event_user(1)	
		}
	}
}
//ˮ
aboveWater = false;
with Room {
    if other.x>=x && other.x<x+80 && other.row=row 
        if type == 1
            other.aboveWater = true;
}

inWater = aboveWater and height < 0;


//
if (NoGravity == false){
    if (height > 0)
        fallSpeed += -2;
    else{
        if (aboveWater == true)
            fallSpeed += -1;
        else 
            fallSpeed = 0;
    }
}

    height += fallSpeed;
    
if (NoGravity == false){
    if (aboveWater == false){
        height = max(0,height)
        if height=0 yspeed = 0
    }
    else 
        height = max(-160,height)
        
}else fallSpeed = 0;

if !aboveWater and height< 0 
{
	event_user(2)
}


if !undead {
    if (instance_get_sprite_left(id) > Camera.x+400  
	or instance_get_sprite_right(id) < Camera.x-400 
	or z > Camera.y+400 
	or z < Camera.y-400)
	{
        instance_destroy()
	}
}


