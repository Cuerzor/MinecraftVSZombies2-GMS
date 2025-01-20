with Character 
{
    showBubble=0
    talking = 0
    var not_set_volume = 0;
    character_leave_all();
	character_background_off();
    character_stop_showing();
	
    switch (position){
        case 0:
            if argument0 == 0{
                LevelMain.portal=2
                place = 0
                time = 0
            }else if argument0 == 1{
                if !((place=2 and time=6) or LevelMain.stage == 13){
					camera_move(30,1)
                    LevelMain.choosing=1
                    enemy_controller_preview_enemies();
                    music_play(mscChoosing)
                }else 
					LevelMain.next_wave_timer = 60;
            }
			else if argument0 == 2
			{
                instance_create_depth(camera_get_view_x(view_camera[0]),-72,-821,Energy)
                instance_create_depth(camera_get_view_x(view_camera[0])+(global.CardSlots+1)*48,-72,-821,PickaxeSlot)
                instance_create_depth(camera_get_view_x(view_camera[0])+600,-40,-821,Button4)
                instance_create_depth(camera_get_view_x(view_camera[0]),600,-820,CardChooser)
            }
        break;

        case 1:
			if (argument0 == 0)
			{
				Map.stop=0
				place = 0
				time = 0
				order = 0
			}
			if (argument0 == 1)
			{
				alarm[0]=60
				color_screen_set_color(0, c_black);
				color_screen_set_alpha(0, 0);
				color_screen_set_alpha_speed(0, 1/60);
				color_screen_set_time(0, false, 60);
			}
            global.Plot=0
            
            
        break;
    
        case 2:
            Button3.stop=0
        break;
    
        case 3:
            Store.stop=0
            global.Plot=0
            place = 0
            time = 0
            order = 0
        break;
		
		case 4:
			if argument0 == 0{
				RumourCrusher.running = 1;
				rumour_card_cancel();
				
				
			}else if argument0 == 1{
				RumourCrusher.start = 1;
				rumour_card_cancel();
			}else if argument0 == 2{
				with (instance_create_depth(400-128,300-64,-1010,Dialog))
				{
					type = 1;
				}
				rumour_card_cancel();
			}else if argument0 == 3{
				not_set_volume = 1;
				instance_create_depth(400,300,-810,CrushCompletedImage)
			}
            else if (argument0 == 4)
			{
				RumourCrusher.game_stage ++;
				instance_create_depth(-128,300,-810,CrushStartImage)
				rumour_card_cancel();
			}
			RumourCrusherDetails.card_updating = false;
			RumourCrusherDetails.card_obtaining = false;
			RumourCrusherDetails.aim_clicked = false;
            place = 0;
            time = 0;
            order = 0;
        break;
	}
	if (!not_set_volume)
	{
		music_set_volume(-1,1/60)
	}
}


