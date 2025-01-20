/// @param card_x
/// @param card_y
/// @param card_type
var obj_x, obj_y, allow, cardType, 
obj_x = argument0;
obj_y = argument1;
allow = 0;
cardType = argument2;

if mouse_x>=obj_x and mouse_y>=obj_y and mouse_x<obj_x+48 and mouse_y<obj_y+72{
	allow=1
	with Card if type=cardType and !command and !other.command_mode allow=0
					
	if (allow)
	{
		pointing=1
		//Label
		show_label(1,cardType,obj_x,obj_y,command_mode)
		//Pickup Cards
		if mouse_check_button_pressed(mb_left) if number<global.CardSlots{
		    with (card_create(obj_x,obj_y,cardType,other.command_mode)){
				depth = -822;
		        original_x=obj_x
		        original_y=obj_y
		        choosing=1
		        order=Energy.choosing_order
		        moving_speed=point_distance(original_x,original_y,camera_get_view_x(view_camera[0])+order*48,0)/3     
		    }
			command_mode = false;
		    Energy.choosing_order+=1
		    CardChooser.number+=1
		    audio_play_sound(sndTap,10,0)
		}
	}
}