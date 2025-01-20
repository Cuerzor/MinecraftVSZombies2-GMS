switch(place){
	
	
    case 0:
		#region 序章
        switch(order)
		{
	        case 1:character_say(0,sndLong1)
	        break;
	        case 2:character_say(0,sndShort3)
	        break;
	        case 3:character_say(0,sndLong2)
	        break;
	        case 4:
	                if !instance_exists(Dialog){
	                    with instance_create_depth(Camera.x-128,Camera.y-64,-1010,Dialog){
	                        type=0
	                        obj=other.id
	                    }
	                }
	            break;
                        
	        case 5:
				showBubble=0
				talking = 0	
	            camera_move(30,3)
	            LevelMain.ReadySetWeapon = 0
	            character_leave(0)
	        break;
	        case 6:character_say(0,sndSc2)
				order += 2
	        break;
			case 7:character_say(0,sndLong2)
	        break;
	        case 8:character_say(0,sndLong3)
	        break;
	        case 9:character_say(0,sndCrazy)
	        break;
	        case 10:character_over(1)
				LevelMain.branch = 1
				LevelMain.ReadySetWeapon = 1;
	        break;
        }
		#endregion
		break;

    case 1:
		#region 万圣夜
        switch(time){
            case 1:{
                switch (order){
                    case 1:character_say(0,sndShort1)
                    break;
                    case 2:character_say(0,sndLong1)
                    break;
                    case 3:character_say(0,sndShort2)
                    break;
                    case 4:character_say(0,sndLong2)
                    break;
                    case 5:character_say(0,sndShort3)
                    break;
                    case 6:character_say(0,sndElong3)
                    break;
                    case 7:character_say(0,sndSc2)
                    break;
                    case 8:character_say(0,sndLong2)
                    break;
                    case 9:character_over(1)
                    break;
                        
                    case 51:character_say(0,sndShort1)
                    break;
                    case 52:character_say(0,sndLong1)
                    break;
                    case 53:character_say(0,sndSc1)
                    break;
                    case 54:
                        chr_saying[0]=0
                        showBubble=0
                        character_create(1,0,1)
                        order = 55
                    break;
                    case 55:character_over(0)
                    break;
                }
            }break;
                        
            case 2:
                switch order{
                    case 1:character_say(0,sndShort3)break;
                    case 2:character_say(0,sndLong1)break;
                    case 3:character_say(0,sndSc1)break;
                    case 4:
                        character_leave(0)
                        LevelMain.alarm[2]=60
                        order += 1
						talking = 0
                    break;
                    case 5:character_say(0,sndLong2)break;
                    case 6:character_say(0,sndCrazy)break;
                    case 7:character_over(1);
                    break;
                    case 51:character_say(0,sndLong2)break;
                    case 52:character_say(0,sndSc2)break;
                    case 53:
                        character_over(0)
                    break;
                }
            break;
                        
            case 3:
                switch order{
                    case 1:character_say(1,0)break;
                    case 2:character_say(0,sndLong2)break;
                    case 3:character_say(0,sndSc1)break;
                    case 4:character_over(1)break;
                    case 51:character_say(0,sndShort3)break;
                    case 52:character_say(0,sndLong2)break;
                    case 53:character_say(0,sndLong1)break;
                    case 54:character_over(0)break;
                }
            break;
                        
            case 4:
                switch order{
                    case 51:character_say(0,sndLong2)break;
                    case 52:character_say(0,sndLong1)break;
                    case 53:character_say(0,sndSc1)break;
                    case 54:character_over(0)
                    break;
                }
            break;
                        
            case 5:
                switch order{
                    case 51:character_say(0,sndShort3)break;
                    case 52:character_say(1,0);character_change_image(1,1);break;
                    case 53:character_say(1,0);character_change_image(1,0);break;
                    case 54:character_say(0,sndShort2)break;
                    case 55:character_say(0,sndShort1)break;
                    case 56:character_over(0)break;
                }
            break;
                        
            case 6:
                switch order{
                    case 1:character_say(0,sndLong1)break;
                    case 2:character_say(0,sndLong2)break;
                    case 3:character_say(0,sndElong2)break;
                    case 4:character_say(0,sndCrazy)break;
                    case 5:character_over(1)break;
                    case 51:character_say(0,sndShort3)break;
                    case 52:character_say(0,sndLong1)break;
                    case 53:character_say(0,sndShort2)break;
                    case 54:character_say(0,sndSc1)break;
                    case 55:character_over(0)break;
                }
            break;
                        
            case 7:
                switch order{
                    case 1:character_say(0,sndElong1)break;
                    case 2:character_say(0,sndLong3)break;
                    case 3:
                        character_leave(0)
                        LevelMain.alarm[2]=60
						talking = 0
                    break;
                    case 4:character_say(0,sndShort3)break;
                    case 5:character_say(0,sndLong1)break;
                    case 6:
                        if !instance_exists(Dialog){
                            var dialog;
                            dialog=instance_create_depth(Camera.x-128,Camera.y-64,-1010,Dialog)
                            dialog.type=4
                            dialog.obj=id
                        }
                    break;
                    case 7:case 8:case 10:character_over(1);LevelMain.ReadySetWeapon = 1;
						break;
                                
                    case 9:
                        character_say(0,sndShort3)
						break;
                    case 51:character_say(0,sndLong2)break;
                    case 52:character_say(0,sndLong1)break;
                    case 53:character_say(0,sndShort3)break;
                    case 54:character_over(0)break;
                }
            break;
                        
            case 8:
                switch order{
                    case 1:character_say(1,0)break;
                    case 2:character_say(1,0);character_effect(sndQuestion,1,0,0)
                        character_change_image(1,1);
                    break;
                    case 3:character_say(0,sndShort1)break;
                    case 4:character_say(1,0);character_change_image(1,0);break;
                    case 5:character_over(1)break;
                                
                    case 51:character_say(0,sndLong3);break;
                    case 52:character_say(0,sndLong1);break;
                    case 53:character_say(0,sndShort3);break;
                    case 54:character_over(0);break;
                }
            break;
                        
            case 9:
                switch order{
                    case 51:character_say(0,sndShort3);break;
                    case 52:character_say(0,sndLong3);break;
                    case 53:character_say(0,sndSc1);break;
                    case 54:character_over(0);break;
                }
            break;
                        
            case 11:
                switch order{
                    case 51:character_say(1,0)break;
                    case 52:character_say(1,0)break;
                    case 53:character_say(1,0);character_change_image(1,1);break;
                    case 54:character_say(0,sndSc1)break;
                    case 55:character_over(0)break;
                }
            break;
        }
		#endregion
		break;
		
    case 2:
		#region 梦境世界
        switch (time){
            case 1:
                switch order{
                    case 1:case 3:character_say(0,sndLong2)break;
                    case 2:character_say(0,sndLong3)break;
                    case 4:character_say(0,sndElong2)break;
                    case 5:character_say(0,sndShort3)break;
                    case 6:character_over(1)break;
                    case 51:character_say(0,sndShort2)break;
                    case 52:character_say(0,sndLong3)break;
                    case 53:character_say(0,sndSc1)break;
                    case 54:
                        chr_saying[0]=0
                        showBubble=0
                        character_create(2,0,1)
                        order = 55
                    break;
                    case 55:character_say(2,0);character_change_image(2,1);character_effect(sndDamage1,0,15) break;
                    case 56:character_over(0);break;
                }
            break;
            case 2:
                switch order{
                    case 51:character_say(0,sndElong1)break;
                    case 52:character_say(0,sndLong1)break;
                    case 53:character_over(0)break;
                }
            break;
            case 3:
                switch order{
                    case 51:character_say(0,sndElong1)break;
                    case 52:character_say(0,sndLong2)break;
                    case 53:character_say(0,sndShort3)break;
                    case 54:character_over(0)break;
                }
            break;
            case 4:
                switch order{
                    case 51:character_say(0,sndLong2)break;
                    case 52:character_say(0,sndLong1)break;
                    case 53:character_say(0,sndShort3)break;
                    case 54:character_over(0)break;
                }
            break;
            case 5:
                switch order{
                    case 51:character_say(0,sndLong1)break;
                    case 52:character_say(0,sndLong2)break;
                    case 53:character_say(0,sndCrazy)break;
                    case 54:character_over(0)break;
                }
            break;
            case 6:
                switch order{
                    case 1:case 4:character_say(0,sndShort3)break;
                    case 2:character_say(0,sndLong2)break;
                    case 3:case 5:character_say(0,sndLong1)break;
                    case 6:character_over(1)break;
                    case 51:character_say(0,sndLong1)break;
                    case 52:character_say(0,sndShort3)break;
                    case 53:character_over(0)break;
                }
            break;
            case 7:
                switch order{
                    case 1:character_say(0,sndLong1)break;
                    case 2:character_say(0,sndLong2)break;
                    case 3:character_say(0,sndShort3)break;
                    case 4:character_say(0,sndSc1)break;
                    case 5:character_over(1)break;
                    case 51:character_say(0,sndLong2)break;
                    case 52:character_say(0,sndLong1)break;
                    case 53:character_say(0,sndCrazy)break;
                    case 54:character_over(0)break;
                }
            break;
            case 8:
                switch order{
                    case 1:character_say(2,0)break;
                    case 2:character_say(0,sndLong3)break;
                    case 3:character_say(0,sndShort3)break;
                    case 4:character_over(1)break;
                    case 51:character_say(0,sndLong2)break;
                    case 52:character_say(0,sndLong1)break;
                    case 53:character_say(0,sndShort3)break;
                    case 54:character_over(0)break;
                }
            break;
            case 9:
                switch order{
                    case 1:character_say(0,sndShort3)break;
                    case 2:character_say(0,sndLong1)break;
                    case 3:character_over(1)break;
                    case 51:character_say(0,sndLong1)break;
                    case 52:character_say(0,sndLong3)break;
                    case 53:character_say(0,sndShort3)break;
                    case 54:character_over(0)break;
                }
            break;
            case 11:
                switch order{
                    case 51:
                        order+=1;
                        color_screen_over(0);
						color_screen_set_color(1, c_white);
						color_screen_set_alpha_speed(1, -1/30);
						color_screen_set_time(1, false, 30);
                        showBubble = false;
                        alarm[0]=60
                    break;
                    case 52:character_say(0,sndLong1)break;
                    case 53:character_say(0,sndSc1);audio_play_sound(sndFinalItem,10,0)break;
                    case 54:character_over(0)break;
                }
            break;
        }
		#endregion
		break;
                
    case 3:
		#region 辉针城
        switch (time){
            case 1:
                switch(order){
                    case 1:case 3:case 7:character_say(-1,0);break;
                    case 2:character_say(0,sndLong1);break;
                    case 4:character_say(0,sndLong2);break;
                    case 5:
                        showBubble =0;
                        character_create(4,1,1)
                        order +=1
                    break;
                    case 6:character_say(4,0);character_effect(sndStrike2,0,15)break;
                    case 8:character_say(0,sndLong2);break;
                    case 9:character_over(1)break;
                                
                    case 51:character_say(0,sndLong2);break;
                    case 52:character_say(0,sndSc1);break;
                    case 53:
                        showBubble =0;
						chr_saying[0]=0
                        character_create(4,0,1)
                        order +=1
                    break;
                    case 54:character_over(0);break;
                }
            break;
                        
            case 2:
                switch(order){
                    case 1:character_say(0,sndLong2);break;
                    case 2:character_say(0,sndLong1);break;
                    case 3:character_say(0,sndLong3);break;
                    case 4:character_over(2);break;
                                
                    case 51:character_say(0,sndLong1);break;
                    case 52:character_say(0,sndShort3);break;
                    case 53:character_over(0)break;
                }
            break;
                        
            case 3:
                switch(order){
                    case 1:character_say(0,sndLong1);break;
                    case 2:character_say(0,sndShort2);break;
                    case 3:character_over(1);break;
                                
                    case 11:character_say(5,0);music_set_volume(0,0);break;
                    case 12:character_say(5,0);music_set_volume(1,0);
                        music_play(mscWakasagihime);
                        character_effect(-4,0,15,0);
                        character_change_image(5,1);
                        bubble_image = 1
                    break;
                    case 13:character_over(-1);
                        EnemyController.wave = 41;
                        EnemyController.next_wave_timer = 1
                        instance_create_depth(900,392,0,Wakasagihime)
                        with summon_zombie(15,3,1) summoner=1
                        bubble_image = 0
                    break;
                                
                    case 51:character_say(0,sndLong2);break;
                    case 52:
                        showBubble=0;
                        ClearItem.fading = 1
						chr_saying[0]=0
                        with Boss wakasagihime_action_play(6)
                        order+=1
                    break;
                    case 53:character_say(5,0);break;
                    case 54:character_say(0,sndLong1);break;
                    case 55:character_say(5,0);character_effect(sndDamage1,0,15)break;
                    case 56:character_say(5,0);character_effect(sndDamage2,0,15)break;
                    case 57:character_say(0,0);character_effect(sndDamage1,0,15)break;
                    case 58:character_over(0);break;
                }
            break;
                        
            case 4:
                switch(order){
                    case 1:case 4:character_say(-1,0);break;
                    case 2:case 3:character_say(6,0);break;
                    case 5:character_over(2);break;
                                
                    case 51:character_say(4,0);character_change_image(4,1);break;
                    case 52:character_say(0,sndShort1);break;
                    case 53:character_say(0,sndElong1);break;
                    case 54:character_say(0,sndSc1);break;
                    case 55:character_say(4,0);character_change_image(4,2);break;
                    case 56:character_say(-1,0);break;
                    case 57:character_over(0)break;
                }
            break;
                        
            case 5:
                switch(order){
                    case 1:character_say(-1,0);break;
                    case 2:character_say(6,0);character_change_image(6,3);break;
                    case 3:character_say(6,0);break;
                    case 4:character_say(6,0);character_change_image(6,0);break;
                    case 5:character_over(1)break;
                                
                    case 11:character_say(7,0);music_set_volume(0,0);break;
                    case 12:character_say(-1,0);break;
                    case 13:character_say(7,0);music_set_volume(1,0);
                        music_play(mscSekibanki);
                        character_effect(-4,0,15,0);
                        character_change_image(7,1);
                        bubble_image = 1
                    break;
                    case 14:character_over(-1);
                        EnemyController.wave = 41;
                        EnemyController.next_wave_timer = 1
                        instance_create_depth(1000,392,0,Sekibanki)
                        with summon_zombie(15,3,1) summoner=1
                        bubble_image = 0
                    break;
                                
                    case 51:character_say(0,sndLong3);break;
                    case 52:
                        showBubble =0;
						chr_saying[0]=0
                        character_create(6,3,1)
                        order +=1
                        break;
                    case 53:character_say(6,0);break;
                    case 54:character_over(0);break;
                }
            break;
                        
            case 6:
                switch(order){
                    case 1:character_say(0,sndLong1);break;
                    case 2:character_say(0,sndLong2);break;
                    case 3:character_say(0,sndShort3);break;
                    case 4:character_say(-1,0);break;
                    case 5:character_say(0,sndSc1);break;
                    case 6:character_say(-1,0);character_effect(sndStrike2,0,15)break;
                    case 7:character_over(1);break;
                                
                    case 51:character_say(0,sndLong2)break;
                    case 52:character_say(0,sndLong1);break;
                    case 53:character_say(0,sndShort3);break;
                    case 54:character_say(-1,0);character_effect(sndQuestion,1,0,0)break;
                    case 55:character_over(0)break;
                }
            break;
						
			case 7:
                switch(order){
                    case 1:case 3:case 6:character_say(-1,0);break;
                    case 2:case 4:case 5:case 7:character_say(7,0);break;
                    case 8:character_over(1);break;
								
					case 11:case 12:character_say(6,0);break;
					case 13:character_say(6,0);character_change_image(6,0); break;
                    case 14:character_say(6,0);character_change_image(6,1);character_effect(sndCrush,1,15)break;
					case 15:character_over(2);break;
								
					case 21:case 23:case 24:character_say(9);break;
					case 22:character_create(7,3,-1);showBubble=0;order = 23;break;
					case 25:character_say(7);character_change_image(7,4); break;
                    case 26:character_say(-1);music_set_volume(0,0);break;
					case 27:
						character_say(9);
						music_set_volume(1,0);
						character_change_image(9,1);
						music_play(mscKagerou);
                    break;
					case 28:character_over(-1);
                        EnemyController.wave = 41;
                        EnemyController.next_wave_timer = 1
                        instance_create_depth(1000,392,0,Kagerou)
                        with summon_zombie(15,3,1) summoner=1
					break;
                                
                    case 51:character_say(0,sndLong2)break;
                    case 52:
                        showBubble=0;
						chr_saying[0]=0
                        ClearItem.fading = 1
                        with Kagerou awake = 1
                        order+=1
                    break;
                    case 53:character_over(0)break;
                }
            break;
						
			case 8:
                switch(order){
                    case 1:character_say(-1);break;
                    case 2:case 3:character_say(4);break;
					case 4:character_say(6);break;
                    case 5:character_over(1);break;
								
                    case 51:character_say(0,sndLong2)break;
                    case 52:character_say(0,sndElong1)break;
					case 53:character_say(0,sndLong1)break;
                    case 54:character_say(0,sndSc1)break;
                    case 55:character_over(0)break;
                }
            break;
						
			case 9:
                switch(order){
                    case 1:character_say(7);break;
					case 2:character_say(0,sndLong3);break;
                    case 3:character_say(0,sndSc1);break;
					case 4:character_say(-1);character_effect(sndStrike1,0,15)break;
                    case 5:character_over(1);break;
								
					case 11:case 13:character_say(8);break;
					case 12:character_create(7,3,-1);showBubble=0;order = 13;break;
					case 14:character_say(-1);break;
                    case 15:character_say(8);music_set_volume(0,0);break;
					case 16:character_say(8);music_set_volume(1,0)
						music_play(mscSeija);
						character_change_image(8,0)
						bubble_image=1
						character_effect(sndCrush,0,15)
                    break;
					case 17:character_over(-1);
						bubble_image=0
                        EnemyController.wave = 41;
                        EnemyController.next_wave_timer = 1
                        instance_create_depth(900,-100,0,Seija)
					break;
								
					case 51:character_say(0,sndShort3);break;
					case 52:character_say(6);break;
                    case 53:character_say(0,sndElong1);break;
					case 54:character_say(0,sndSc1);break;
                    case 55:character_over(0);break;
								
                }
            break;
			case 10:
                switch(order){
                    case 1:case 2:case 3:case 6:case 7:character_say(-1);break;
					case 4:character_say(0,sndLong1);break;
					case 5:character_say(0,sndShort3);break;
                    case 8:character_over(1);break;
                }
            break;
			case 11:
                switch(order){
                    case 1:case 4:character_say(-1);break;
					case 2:character_say(7);break;
					case 3:character_say(7);character_effect(sndShakien,1,15,3);character_change_image(7,7);break;
					case 5:case 6:character_say(-1);bubble_position = 2;break;
                    case 7:character_over(1);break;
					
					case 51:
						order+=1;
						color_screen_set_color(1, c_white);
						color_screen_set_alpha_speed(1, -1/30);
						color_screen_set_alpha(1, 1);
						color_screen_set_time(1, false, 30);
                        showBubble = false;
                        alarm[0]=60
						break;
					case 52:character_say(7);break;
                    case 53:character_over(0);break;
                    
                }
            break;
        }
		#endregion
		break;
	
	case 4:
		#region 梦殿大祀庙
        switch (time){
            case 1:
				#region 第一关
                switch(order){
                    case 1: case 8: case 9:character_say(-1);break;
                    case 2: case 3:character_say(12);break;
                    case 4:
						showBubble =0;
						character_create(13,1,1);
						character_create(14,1,1);
						order +=1
						break;
					case 5: character_say(14); character_effect(sndQuestion,1);break;
                    case 6: character_say(0,sndShort1);break;
                    case 7: character_say(13); break;
                    case 10: character_over(1); break;
					
					case 51: character_say(0,sndLong2);break;
                    case 52: character_say(0,sndLong3);break;
                    case 53: character_say(0,sndSc1); break;
                    case 54: character_over(0); break;
                }
				#endregion
				break;
			
			case 2:
				#region 第二关
                switch(order){
                    case 1: case 2: case 5: case 6: character_say(-1);break;
                    case 3: character_say(12);break;
					case 4: character_say(12);character_effect(sndQuestion,1);break;
                    case 7: character_over(1); break;
					
					case 51: character_say(0,sndLong2);break;
                    case 52: character_say(0,sndLong3);break;
                    case 53: character_say(0,sndSc1); break;
                    case 54: character_over(0); break;
                }
				#endregion
				break;
				
			case 3:
				#region 第三关
                switch(order){
                    case 1: case 5: character_say(-1);break;
                    case 2: case 3: character_say(14);break;
					case 4: case 6: character_say(13);break;
                    case 7: character_over(1); break;
					
					case 51: character_say(0,sndLong2);break;
                    case 52: character_say(0,sndShort2);break;
                    case 53: character_over(0); break;
                }
				#endregion
				break;
				
			case 4:
				#region 第四关
                switch(order){
                    case 1: character_say(14);break;
					case 2: character_say(6);break;
					case 3: character_say(0,sndShort1);break;
                    case 4: character_over(2); break;
					
					case 51: character_say(0,sndLong1);break;
                    case 52: character_say(0,sndLong2);break;
					case 53: character_say(0,sndSc1);break;
                    case 54: character_over(0); break;
                }
				#endregion
				break;
				
			case 5:
				#region 第五关
                switch(order){
                    case 1: case 5: character_say(12);break;
					case 2: case 3: case 4: case 6: character_say(-1);break;
                    case 7: character_over(1); break;
					
					case 51: character_say(0,sndElong1);break;
                    case 52: character_say(0,sndElong1);break;
					case 53: character_say(0,sndShort3);break;
                    case 54: character_over(0); break;
                }
				#endregion
				break;
				
			case 6:
				#region 第六关
                switch(order){
                    case 1: case 3: case 6: character_say(-1);break;
					case 2: character_say(0,sndLong1);break;
					case 4: character_say(0,sndLong2);break;
					case 5: character_say(0,sndElong1);break;
					case 7: character_say(0,sndSc1);break;
					case 8: 
						with Character {
						    showBubble=0
						    talking = 0
						    var not_set_volume = 0;
						    for (var i=0;i<maxNumber-1;i+=1){
						        character_leave(i);
						    }
						}
						WeaponChess.timeline_running = true;
						break;
						
					case 51:
						character_say(0,sndLong1);
						break;
					case 52:
						character_say(-1);
						break;
					case 53:
						character_say(0,sndLong3);
						break;
					case 54:
						character_say(0,sndSc1);
						break;
					case 55:
						with Character {
						    showBubble = 0
						    talking = 0
						    var not_set_volume = 0;
						    for (var i=0;i<maxNumber-1;i+=1){
						        character_leave(i);
						    }
						}
						break;
                }
				#endregion
				break;
        
			case 7:
				#region 第七关
                switch(order){
                    case 1: case 4: case 5: 
						character_say(CharacterType.Toziko);
						break;
					case 2: 
						character_say(CharacterType.Futo);
						character_change_image(CharacterType.Futo,2)
						break;
					case 3: 
						character_say(CharacterType.Self);
						character_leave(CharacterType.Futo);
						showBubble = true;
						break;
					case 6: 
						character_say(CharacterType.Self);
						break;
					case 7: 
						character_over(2);
						break;
						
					case 51: 
						character_say(CharacterType.Villager,sndLong1);
						break;
					case 52: 
						character_say(CharacterType.Villager,sndLong2);
						break;
					case 53: 
						character_say(CharacterType.Villager,sndShort2);
						break;
					case 54: 
						character_over(0);
						break;
                }
				#endregion
				break;
				
			case 8:
				#region 第八关
                switch(order){
                    case 1: case 2: case 4:
						character_say(CharacterType.Miko);
						break;
					case 3: case 7: 
						character_say(CharacterType.Self);
						break;
					case 5: 
						character_say(CharacterType.Cuerzor);
						break;
					case 6: 
						character_say(CharacterType.Cuerzor);
						character_effect(sndQuestion,1,0);
						break;
					case 8: 
						character_say(CharacterType.Cuerzor);
						character_change_image(CharacterType.Cuerzor,1);
						break;
					case 9: 
						character_over(1);
						break;
						
					case 51: 
						character_say(CharacterType.Villager,sndLong1);
						break;
					case 52: 
						character_say(CharacterType.Villager,sndElong2);
						break;
					case 53: 
						character_over(0);
						break;
                }
				break;
				#endregion
			case 9:
				#region 第九关
                switch(order){
                    case 1: case 3: case 5: case 6: case 8: case 9:
						character_say(CharacterType.Miko);
						break;
					case 2: case 7:
						character_say(CharacterType.Self);
						break;
					case 4: 
						character_say(CharacterType.Miko);
						character_effect(sndQuestion,1,0);
						break;
					case 10: 
						character_over(1);
						break;
						
					case 11: 
						character_over(2);
						break;
						
					case 51: 
						character_say(CharacterType.Villager,sndLong1);
						break;
					case 52: 
						character_say(CharacterType.Villager,sndElong2);
						break;
					case 53: 
						character_say(CharacterType.Villager,sndSc1);
						break;
					case 54: 
						character_over(0);
						break;
                }
				break;
				#endregion
		}
		#endregion
		break;
}