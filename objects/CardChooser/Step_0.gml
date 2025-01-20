if instance_exists(FirstDialog) or instance_exists(SecondDialog) exit;

var i,j,k;

//move upwards
if (confirmed == false and !viewing_field){
    if (LevelMain.choosing=1 and y>72)
	{
        y-=50;
		moving = true;
    }
	else 
	{
        if (moving == true)
		{
	        
			
        }
        moving = false;
    }
}
//move downwards
else
{
    moving = 1;
    y += 50;
    if (y >= 600 and confirmed == true)
	{
		instance_destroy();
	}
}

y = clamp(y, 72, 600);

pointing=0
//Choose Cards
var i,j,obj_x,obj_y,frame_width,frame_height,cardType,allow,crd;

frame_width = 12;
frame_height = 52;

if moving=0{

    if page=0{
    
	    for (i=1;i<=4;i+=1){
	        obj_x=x+ frame_width +(i-1)*48
	        obj_y=y+ frame_height 
	        cardType=i
			
	        Cardchooser_mouse_on_card(obj_x,obj_y,cardType);
	    }
	    for (j=1;j<=4;j+=1){
		    for (i=1;i<=8;i+=1){
		        obj_x=x+ frame_width +(i-1)*48
		        obj_y=y+ frame_height +72*j
		        cardType=i+j*8-4
        
		        if get_level_cards(j)>=i
				{
					Cardchooser_mouse_on_card(obj_x,obj_y,cardType);
				}
		        
		    }
	    }
    
    }
    
    if page=1{
        for (j=1;j<=5;j+=1){
	        for (i=1;i<=8;i+=1){
		        obj_x=x+ frame_width +(i-1)*48
		        obj_y=y+ frame_height +72*(j-1)
		        cardType=i+36+(j-1)*8
        
		        if get_level_cards(j+4)>=i
				{
					Cardchooser_mouse_on_card(obj_x,obj_y,cardType);
				}
	        }
        }
    }
	
	if (page == 2)
	{
		for (j=1;j<=3;j+=1){
	        for (i=1;i<=8;i+=1){
		        obj_x=x+ frame_width +(i-1)*48
		        obj_y=y+ frame_height +72*(j-1)
		        cardType=i+76+(j-1)*8
        
		        if (get_level_cards(j + 9) >= i)
				{
					Cardchooser_mouse_on_card(obj_x,obj_y,cardType);
				}
	        }
        }
	
		if (command_mode == false)
		{
			for (j=1;j<=2;j+=1){
		        for (i=1;i<=8;i+=1){
			        obj_x=x+ frame_width +(i-1)*48
			        obj_y=y+ frame_height +144+j*72
			        cardType=i+100+(j-1)*8
        
			        if (global.Taboo[i-1+(j-1)*8] == 1)
			        {
						Cardchooser_mouse_on_card(obj_x,obj_y,cardType);
					}
		        }
	        }
		}
	}
	
	
	if (global.CommandBlockGot)
	{
		var command_vaild = true;
		with (Card)
		{
			if (command)
				command_vaild = false;
		}
		if (command_vaild)
		{
			var command_x = x+rotary_x(33,432,image_angle,image_xscale,image_yscale),
				command_y = y+rotary_y(33,432,image_angle,image_xscale,image_yscale);
			if mouse_x>=command_x and mouse_y>=command_y and mouse_x<command_x+48 and mouse_y<command_y+72
			{
				pointing=1
				//Label
				show_label(1,WeaponType.CommandBlock,command_x,command_y,0);
				//Pickup Cards
				if mouse_check_button_pressed(mb_left){
					command_mode = !command_mode;
				    audio_play_sound(sndTap,10,0)
				}
			}
		}
	}
	
	
}

