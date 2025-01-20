event_inherited();

clickable=1


if LevelMain.clear or LevelMain.pausing or stop clickable=0

//Blind
if instance_exists(Blindness) spr=sprQuestion
else card_type_choose()
	
if global.InstantActivation and (type == 9 or type == 30) {
	price = original_price + card_get_drive_price(type)
	Dprc = 0;
}else{
	price = original_price;
	Dprc = card_get_drive_price(type);
}
if LevelMain.endless{
	if !LevelMain.choosing{
		if type == 28 or type>100 price += instance_number(card_get_weapon(type))*50
	}
}

pausable = !LevelMain.choosing

if pausing exit;

tmable = 1
if (command)
{
	if type>0 
		tmable = LevelMain.card_command_reload_progress >= LevelMain.card_command_reload_time
}
else
{
	if type>0 
		tmable = LevelMain.card_reload_progress[type] >= LevelMain.card_reload_time[type]
}





if (!scroll_mode){

	    if clickable{
	        //Mouse on Card
	        if instance_position(mouse_x,mouse_y,object_index)=id {
	            if choosing=2 and Picking.type == -1 {//or LevelMain.minigame == 2
					show_label(1,type,x,y,command);
	            }
	        }
	    }

	    if LevelMain.choosing = 0{
	        depth=0
	        meable = (LevelMain.energy>=price)
	        if global.level=-1 {
	            price=0
	            time=0
	        }


	    }else {
	        if choosing=1 {
	            if x!=camera_get_view_x(view_camera[0])+order*48 and y>0 {    
	                mp_linear_step(camera_get_view_x(view_camera[0])+order*48,0,moving_speed,0)
	                if abs(x - (camera_get_view_x(view_camera[0])+order*48))<=1 
					{
						x=camera_get_view_x(view_camera[0])+order*48
					}
	                if abs(y)<=1 y=0
	                depth=-821
	            }
				if y<=0 {
					x=camera_get_view_x(view_camera[0])+order*48
	                y=0
	                choosing=2
	            }
	        }

	        if choosing=3 {
	            if x!=original_x and y!=original_y {
	                mp_linear_step(original_x,original_y,moving_speed,0)
	                if abs(x-original_x)<=1 x=original_x
	                if abs(y-original_y)<=1 y=original_y
	                depth=-821
	            }else {
	                instance_destroy()
	            }
	        }

	        if (choosing=2){
				depth=-820
	            
	        }
	    }
    
}else if (scroll_mode) {

	depth=Belt.depth - 1
    
	if x<Belt.x+493 and x>Belt.x+444 {
	    image_xscale=(Belt.x+492-x)/48
	}else image_xscale=1
    
	number=1
	with Card 
	    if x<other.x and scroll_mode
	    other.number+=1
        
	if x>Belt.x+12 and instance_position(x-1,y+36,Card)=-4{
	    x-=1
	}
	x = max(x,Belt.x+12)
}

//ˢ
if refreshing{
	black_hole_scale+=0.1
	if black_hole_scale >= 1{
	    type = choose(13,14,15,16,17,18,19,20)
	    refreshing = 0
		picking_reset();
	}
}else{
	black_hole_scale-=0.1
	black_hole_scale=max(0,black_hole_scale)
}



image_index = 0;
if (type>100)
	image_index = 1;
if (command)
	image_index = 2;
	
if type=-2 Sable=!BoundBoard.LengthAdded
if type=-3 with BoundBoard.Pearl other.Sable=moving
if type=-1 {
	if instance_exists(BoundBoard.Pearl){
	    with BoundBoard.Pearl if moving=1 and backing=0 other.Sable=1 else other.Sable=0
	}else Sable=0
}


y=max(y, 0);

