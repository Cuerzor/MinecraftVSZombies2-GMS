switch(place){
    case 1: 
		#region 万圣夜
        switch (time){
            case 1: 
                switch(order){
                    case 1: character_say(0,sndShort2)break;
                    case 2: character_say(1,0)break;
                    case 3: character_say(0,sndLong2)break;
                    case 4: character_say(1,0)break;
                    case 5: character_say(1,0)break;
                    case 6: character_say(1,0)break;
                    case 7: character_say(1,0)break;
                    case 8: character_say(0,sndLong3)break;
                    case 9: character_say(1,0)break;
                    case 10: character_say(0,sndLong2)break;
                    case 11: character_say(1,0)break;
                    case 12: character_over(0)break;
                }
            break;
                        
            case 2: 
                switch (order){
                    case 1: character_say(1,0)break;
                    case 2: character_say(0,sndLong2)break;
                    case 3: character_say(1,0);character_effect(sndQuestion,1,0,0) break;
                    case 4: character_say(0,sndShort1);break;
                    case 5: character_say(1,0);character_change_image(1,1);break;
                    case 6: character_over(0);
                }
            break;
                        
            case 3: 
                switch (order){
                    case 1: character_say(1,0);character_change_image(1,1) break;
                    case 2: character_say(1,0)break;
                    case 3: character_say(0,sndLong2)break;
                    case 4: character_over(0)break;
                }
            break;
                        
            case 4: 
                switch (order){
                    case 1: character_say(0,sndShort2)break;
                    case 2: character_say(1,0);character_change_image(1,1);break;
                    case 3: character_say(1,0);character_change_image(1,0);break;
                    case 4: character_say(0,sndSc1);break;
                    case 5: character_over(0)break;
                }
            break;
                        
            case 5: 
                switch (order){
                    case 1: character_say(0,sndShort2)break;
                    case 2: character_say(0,sndShort3);break;
                    case 3: character_say(1,0);break;
                    case 4: case 5: character_say(1,0);break;
                    case 6: character_say(0,sndSc1)break;
                    case 7: character_over(0)break;
                }
            break;
                        
                        
                        
            case 6: 
                switch (order){
                    case 1: character_say(1,0)break;
                    case 2: character_say(1,0)break;
                    case 3: character_say(0,sndShort2)break;
                    case 4: character_say(1,0)break;
                    case 5: character_say(0,sndShort1)break;
                    case 6: character_say(1,0)break;
                    case 7: character_say(1,0)break;
                    case 8: character_over(0)break;
                }
            break;
                        
            case 7: 
                switch (order){
                    case 1: case 4: case 7: character_say(1,0)break;
                    case 2: character_say(0,sndShort3)break;
                    case 3: character_say(1,0);character_change_image(1,1)break;
                    case 5: character_say(0,sndShort2)break;
                    case 6: character_say(1,0)break;
                    case 8: character_say(0,sndShort1)break;
                    case 9: character_over(0)break;
                }
            break;
                        
            case 8: switch (order){
                case 1: character_say(0,sndShort1)break;
                case 2: character_say(1,0);character_change_image(1,1);break;
                case 3: character_say(1,0)break;
                case 4: character_say(0,sndShort3)break;
                case 5: character_say(1,0);character_change_image(1,0);break;
                case 6: character_over(0)break;
            }break;
                        
            case 11: 
                switch (order){
                    case 1: character_say(1,0);character_change_image(1,1);break;
                    case 2: character_say(0,sndSc1)break;
                    case 3: character_say(0,sndCrazy)break;
                    case 4: character_say(1,0)break;
                    case 5: 
                        character_leave(0)
                        audio_play_sound(sndTravel,10,0);
                        alarm[0]=210;
                        Map.warp_alpha=0;
                        Map.special=1;
                        //Character.depth=-20
                        order +=1 
                    break;
                    case 6: 
                        character_leave(1);
						talking = 0;
                        Map.warp_alpha=0;
                        Map.special=2;
                        Character.depth = -750
                        global.ClearedLevels = 12;
                        save_write_user(userPath, UserSave.ClearedLevels,global.ClearedLevels)
                    break;
                }
            break;
        }
		#endregion
		break;

    case 2: 
		#region 梦境世界
        switch (time){
            case 1: 
                switch (order){
                    case 1: character_say(2,0)break;
                    case 2: character_say(0,sndShort3)break;
                    case 3: character_say(0,sndLong1)break;
                    case 4: character_say(2,0)break;
                    case 5: character_say(0,sndLong2)break;
                    case 6: 
                        character_say(0,sndLong1)
                        character_effect(sndTwinkle,1,0,0)
                    break;
                    case 7: 
                        character_say(2,0)
                        character_change_image(2,3)
                        character_effect(sndQuestion,1,0,0)
                    break;
                    case 8: character_say(0,sndSc1)break;
                    case 9: character_over(0)break;
                }
            break;
                        
            case 2: 
                switch (order){
                    case 1: character_say(0,sndLong2)break;
                    case 2: character_say(2,0);character_change_image(2,0);break;
                    case 3: case 4: case 8: case 9: character_say(2,0)break;
                    case 5: character_say(2,0);character_effect(sndQuestion,1,0,0);break;
                    case 6: character_say(0,sndLong3)break;
                    case 7: character_say(0,sndLong2);break;
                    case 10: character_say(0,sndSc1);break;
                    case 11: character_over(0);break;
                }
            break;
                        
            case 3: 
                switch (order){
                    case 1: case 2: case 3: character_say(2,0)break;
                    case 4: character_say(0,sndLong1)break;
                    case 5: character_over(0)break;
                }
            break;
                        
            case 4: 
                switch (order){
                    case 1: case 4: character_say(2,0)break;
                    case 2: character_say(2,0);character_effect(sndQuestion,1,0,0)break;
                    case 3: character_say(0,sndShort2)break;
                    case 5: character_say(0,sndShort3)break;
                    case 6: character_over(0);break;
                }
            break;
                        
            case 5: 
                switch (order){
                    case 1: character_say(2,0);character_effect(sndQuestion,1,0,0)break;
                    case 2: character_say(0,sndShort3)break;
                    case 3: case 4: character_say(2,0);break;
                    case 5: character_say(0,sndShort1)break;
                    case 6: character_say(0,sndSc1)break;
                    case 7: character_over(0);break;
                }
            break;
                        
            case 6: 
                switch (order){
                    case 1: character_say(0,sndShort3)break;
                    case 2: character_say(2,0)break;
                    case 3: character_say(2,0)break;
                    case 4: 
                        character_falldown(2,45);
                        showBubble= false;
                    break;
                    case 5: character_over(0);music_set_volume(-1,1/60);break;
                }
            break;
            case 7: 
                switch (order){
                    case 1: character_say(0,sndShort3)break;
                    case 2: 
                        character_say(2,0);
                        character_effect(sndQuestion,1,0,0);
                        character_change_image(2,5)
                        music_set_volume(-1,-1/60);
                    break;
                    case 3: 
                        character_say(0,-4);
                        character_effect(sndTwinkle,1,0,0);
                    break;
                    case 4: case 5: case 7: case 9: case 10: character_say(2,0);break;
                    case 6: character_say(0,sndLong1)break;
                    case 8: character_say(2,0);character_change_image(2,4);music_set_volume(-1,1/60);break;
                    case 11: character_say(0,sndElong2)break;
                    case 12: character_say(0,sndShort3)break;
                    case 13: character_over(0)break;
                }
            break;
            case 8: 
                switch (order){
                    case 1: character_say(0,-4);
                        character_effect(sndCrush,0,15);
                    break;
                    case 2: case 4: case 5: character_say(2,0);break;
                    case 3: character_say(0,-4);character_effect(sndStrike1,0,15);break;
                    case 6: character_say(0,sndLong1)break;
                    case 7: character_say(0,sndShort3)break;
                    case 8: character_over(0)break;
                }
            break;
                        
            case 9: 
                switch (order){
                    case 1: case 4: character_say(2,0);break;
                    case 2: case 6: character_say(0,0);break;
                    case 5: character_say(0,0);music_set_volume(-1,-1/60);break;
                    case 3: character_say(0,0);character_effect(-4,0,15,0);break;
                    case 7: 
                        bubble_image = 1
                        character_say(0,0);
                        character_effect(sndCrush,0,15);
                        music_set_volume(1,0);
                        mm_set_position(music,0);
                    break;
                    case 8: character_say(2,0);character_change_image(2,5);bubble_image = 0 break;
                    case 9: character_say(0,0);break;
                    case 10: character_over(0)break;
                }
            break;
            case 10: 
                switch order{
                    case 1: character_say(0,sndShort3)break;
                    case 2: character_say(0,sndLong1)break;
					case 3: character_say(0,sndElong1)break;
                    case 4: character_say(0,sndLong3)break;
                    case 5: character_over(0)break;
                }
            break;
            case 11: 
                switch order{
                    case 1: case 4: case 5: case 6: character_say(2,0)break;
                    case 2: character_say(0,sndSc1)break;
                    case 3: character_say(0,sndShort3)break;
                    case 7: character_say(0,sndLong3)break;
                    case 8: 
                        character_say(-1,0);
                        character_effect(sndQuestion,1,0,0)
                        music_set_volume(0,0);
                    break;
                    case 9: character_say(-1,0);music_set_volume(-1,1/60);
                    break;
                    case 11: character_say(-1,0);
                    break;
                    case 10: character_say(0,sndLong2);
                    break;
                    case 12: character_say(0,sndSc2);
                    break;
                    case 13: character_over(0);
                    break;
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
                    case 1: character_say(4,0);character_effect(sndTwinkle,1,0,0);character_change_image(4,1);break;
                    case 2: case 3: character_say(-1,0);break;
                    case 4: character_say(4,0);character_change_image(4,0);break;
                    case 5: case 8: case 9: character_say(4,0);break;
                    case 6: character_say(0,sndShort2);break;
                    case 7: character_say(-1,0);character_effect(sndStrike1,0,15);break;
                    case 10: character_say(0,sndShort3);break;
                    case 11: character_over(0);break;
                }
            break;
            case 2: 
                switch(order){
                    case 1: character_say(4,0);break;
                    case 2: case 3: case 4: character_say(-1,0);break;
                    case 5: character_say(0,sndSc1);break;
                    case 6: character_over(0);break;
                }
            break;
                        
            case 3: 
                switch(order){
                    case 1: case 2: case 8: case 15: character_say(4,0);break;
                    case 3: character_say(-1,0);bubble_position = 2;character_effect(sndQuestion,1,0,0);
                        music_set_volume(0,0) break;
                    case 4: character_say(4,0);character_effect(sndTwinkle,1,0,0);character_change_image(4,1) break;
                    case 5: 
						order=5.5;
						showBubble=0;
                        character_create(6,0,1);
						break;
                    case 6: character_say(0,sndLong1);break;
                    case 7: case 10: case 13: case 14: case 17: case 21: character_say(6,0);break;
                    case 9: character_say(0,sndShort1);break;
                    case 11: character_say(6,0);music_set_volume(-1,1/60)break;
                    case 12: character_say(6,0);character_change_image(6,1);break;
                    case 16: case 20: character_say(6,0);break;
                    case 18: case 22: character_say(-1,0);break;
                    case 19: case 23: character_say(6,0);character_change_image(6,2);break;
                    case 24: character_over(0);break;
                }
            break;
                        
            case 4: 
                switch(order){
                    case 1: character_say(0,sndShort1);break;
                    case 2: character_say(4,0);break;
                    case 3: case 5: case 7: case 28: character_say(-1,0);break;
                    case 4: character_say(-1,0);character_effect(sndTwinkle,1,0,0);break;
                    case 6: case 14: character_say(6,0);character_effect(sndQuestion,1,0,0);break;
                    case 8: case 11: case 13: case 18: case 27: character_say(6,0);break;
                    case 9: character_say(6,0);character_change_image(6,3)break;
                    case 10: character_say(4,0);character_change_image(4,1)break;
                    case 12: character_say(4,0);break;
                    case 15: character_say(6,0);character_change_image(6,2)break;
                    case 16: character_say(0,-4);character_effect(sndStrike1,0,15);break;
                    case 17: character_say(-1,-4);character_effect(sndStrike2,0,15);break;
                    case 19: character_say(4,0);character_change_image(6,0)break;
                    case 20: character_say(4,0);character_effect(sndQuestion,1);break;
                    case 21: character_say(-1,0);character_effect(sndTwinkle,1);break;
                    case 22: character_say(0,sndShort2);break;
                    case 23: case 26: character_say(0,sndLong2);break;
                    case 24: character_say(0,sndLong1);break;
                    case 25: character_say(0,sndLong3);break;
                    case 29: character_say(4,0);character_change_image(4,2)break;
                    case 30: character_over(0);break;
                }
            break;
                        
            case 5: 
                switch(order){
                    case 1: case 3: case 4: character_say(7,0);break;
                    case 2: case 12: character_say(6,0);break;
                    case 5: case 6: case 27: character_say(-1,0);break;
                    case 7: character_say(6,0);character_change_image(6,3)break;
                    case 8: 
                        character_say(-1,0);
                        bubble_position = 2;
                        character_effect(sndQuestion,1,0,0);
                        music_stop(music)
                    break;
                    case 9: character_say(4,0);character_change_image(4,1);character_effect(sndTwinkle,1,0,0);break;
                    case 10: alarm[0]=15;order=11;showBubble=0;
                        character_create(8,1,1);
                    break;
                    case 11: character_say(4,0);music_play(mscSuspension)break;
                    case 13: character_say(6,0);character_change_image(6,1)break;
                    case 14: case 15: case 17: case 18: case 20: case 21: case 23: character_say(8,0);break;
                    case 16: character_say(4,0);character_change_image(4,3)break;
                    case 19: character_say(8,0);character_change_image(8,0)break;
                    case 22: character_say(6,0);break;
                    case 24: character_say(4,0);character_leave(8);showBubble = 1;music_set_volume(-1,-1/60)break;
                    case 25: character_say(0,sndShort1);break;
                    case 26: character_say(4,0);break;
                    case 28: music_stop(mscSuspension);character_over(0);music_play(mscTeruharijouMap)
                    break;
                }
            break;
                        
            case 6: 
                switch(order){
                    case 1: character_say(7,0);break;
                    case 2: case 3: case 8: case 10: case 12: case 16: case 18: case 24: case 25: character_say(-1,0);break;
                    case 4: case 5: character_say(6,0);break;
                    case 6: character_say(6,0);character_change_image(6,4);character_effect(sndQuestion,1,0,0);break;
                    case 7: character_say(7,0);character_change_image(7,3);character_effect(sndStrike1,0,15);break;
                    case 9: character_say(7,0);character_change_image(7,2);break;
                    case 11: character_say(6,0);character_change_image(6,0);break;
                    case 13: character_say(-1,0);character_effect(sndQuestion,1,0,0);break;
                    case 14: character_say(6,0);character_change_image(6,3);music_set_volume(-1,-1/60)break;
                    case 15: character_say(6,0);character_change_image(6,0);character_effect(sndQuestion,1,0,0);break;
                    case 17: character_say(6,0);character_change_image(6,4);break;
                    case 19: character_say(6,0);character_change_image(6,2);break;
                    case 20: character_say(7,0);character_change_image(7,0);break;
                    case 21: character_say(-1,0);character_effect(sndTwinkle,1,0,0);break;
                    case 22: character_say(6,0);character_change_image(6,0);break;
                    case 23: character_leave(6);character_leave(7);showBubble =1 ;character_say(-1,0);character_effect(-4,0,15,0);break;
                    case 26: character_over(0);music_set_volume(-1,1/60)break;
                }
            break;
						
			case 7: 
                switch(order){
                    case 1: character_say(7);break;
                    case 2: case 3: character_say(9);break;
                    case 4: character_say(9);character_change_image(9,3)break;
					case 5: character_say(7);character_change_image(7,6)break;
					case 6: character_say(9);character_change_image(9,0)break;
                    case 7: character_leave(9);alarm[0]=30;order = 8;break;
					case 8: character_create(6,0,1);order = 9;showBubble = 0;break;
                    case 9: case 14: case 16: character_say(-1);break;
                    case 10: case 15: character_say(6);break;
                    case 11: character_say(4);character_change_image(4,1);break;
                    case 12: character_say(6);character_change_image(6,3);break;
                    case 13: character_say(4);character_effect(sndTwinkle,1,0);break;
								
                    case 17: character_over(0);music_set_volume(-1,1/60)break;
                }
            break;
						
			case 8: 
                switch(order){
                    case 1: case 3: case 6: case 8: character_say(-1);break;
                    case 2: character_say(6);character_change_image(6,4);character_effect(sndQuestion,1,0,0);break;
                    case 4: character_say(6);character_change_image(6,0);music_set_volume(-1,-1/60);break;
					case 5: character_say(6);character_change_image(6,4);break;
					case 7: character_say(6);break;

                    case 9: character_over(0);music_set_volume(-1,1/60)break;
                }
            break;
						
			case 9: 
                switch(order){
                    case 1: character_say(8);break;
                    case 2: character_say(7);character_effect(sndStrike1,0,15);break;
					case 3: character_say(8);character_change_image(8,4);break;
                    case 4: character_say(4);break;
					case 5: case 6: case 15: case 18: case 21: case 23: character_say(-1);break;
                    case 7: character_say(7);break;
					case 8: case 12: case 20: character_say(6);break;
                    case 9: character_say(4);character_change_image(4,1);break;
                    case 10: character_say(0,sndLong1);break;
                    case 11: character_say(0,sndLong2);break;
                    case 13: character_say(8);character_change_image(8,0);break;
					case 14: character_say(4);break;
					case 16: character_say(6);character_effect(sndQuestion,1,0);music_set_volume(0,0) break;
					case 17: case 22: character_say(6);character_change_image(6,4);break;
					case 19: character_say(6);character_change_image(6,0);break;
								
                    case 24: character_over(0);break;
                }
            break;
			
			case 10: 
                switch(order){
                    case 1: case 4: case 11: character_say(-1);break;
                    case 2: character_say(7);character_change_image(7,3);character_effect(sndStrike1,0,15);break;
					case 3: character_say(7);break;
					case 5: case 6: case 7: character_say(6);break;
                    case 8: character_say(6);character_effect(sndQuestion,1,0);break;
                    case 9: character_say(-1);character_effect(sndDamage1,0,15);break;
                    case 10: character_say(6);character_change_image(6,2);break;
                    case 12: character_over(0);break;
                }
            break;
			
			case 11: 
                switch(order){
                    case 1: case 12: case 26: case 29: case 33: case 34: character_say(-1);break;
                    case 2: case 3: case 6: case 14: case 15: case 17: case 19: case 28: case 36: character_say(6);break;
					case 4: character_say(6);character_change_image(6,4);break;
					case 5: character_say(-1);character_effect(-4,0,15);break;
					case 7: character_say(6);music_play(mscSuspension);music_set_volume(1,0)break;
					case 8: character_say(4);character_effect(sndDamage1,0,15);break;
					case 9: character_say(7);character_effect(sndDamage2,0,15);break;
					case 10: character_say(0);character_effect(-4,0,15);break;
					case 11: case 16: character_say(-1);character_effect(sndStrike1,0,15);break;
					case 13: case 20: character_say(6);character_change_image(6,0);break;
					case 18: case 25: character_say(6);character_change_image(6,2);break;
					case 21: 
						character_say(6,-4);
						character_effect(-4,1,15);
						music_stop(mscSuspension);
						character_change_image(6,1);
						character_gradual(1,0.2);
						bubble_position = 2;
						color_screen_set_color(0, c_black);
						color_screen_set_alpha(0, 1);
						color_screen_set_time(0, true, 1);
						break;
					case 22: 
						character_gradual(0);
						character_say(-1);
						color_screen_set_color(0, c_black);
						color_screen_set_alpha(0, 1);
						color_screen_set_alpha_speed(0, -1/30);
						color_screen_set_time(0, false, 30);
						break;
					case 23: character_say(4);break;
					case 24: character_say(7);break;
					case 27: 
						character_say(6);character_change_image(6,0);
						music_set_volume(0,1/30);
						music_play(mscTeruharijouMap);
						break;
					case 30: character_say(0,sndLong2);break;
					case 31: character_say(4);character_change_image(4,0);break;
					case 32: character_say(4);character_change_image(4,2);break;
					case 35: character_say(7);character_effect(sndTwinkle,1,0);break;
					case 37: character_say(7);break;
					case 38: character_say(7);character_change_image(7,0);break;
					case 39: character_say(0,sndSc1);break;
                    case 40: character_over(0);
						//show_message("恭喜通关辉针城~\n后续关卡正在开发中，请持续关注作者的动态！")
						break;
                }
            break;
			
			case 12: 
                switch(order){
                    case 1: case 3: case 11: case 21: case 24: case 25: character_say(-1);break;
                    case 2: case 5: case 6: case 7: case 8: case 19: case 22: case 23: character_say(6);break;
					case 4: character_say(8);character_change_image(8,1);break;
                    case 9: character_say(7);character_change_image(7,5);break;
                    case 10: character_say(0,sndLong1);break;
                    case 12: 
						character_say(8);
						character_change_image(8,0);
						character_effect(sndQuestion,1,0);
						music_set_volume(0,0)
						break;
					case 13: character_say(-1);character_effect(sndDamage1,1,15);character_leave(8);showBubble = 1;break;
					case 14: character_say(-1);character_effect(-4,0,15);break;
					case 15: character_say(4);character_change_image(4,3);break;
					case 16: character_say(7);character_change_image(7,3);character_effect(-4,0,15);break;
					case 17: 
						character_say(-1,0);
                        bubble_position = 2;
						character_effect(-4,0,15);
						character_effect(sndDamage2,1,15);
						break;
					case 18: character_say(0,sndShort1);break;
					case 20: character_say(6);character_change_image(6,1);character_change_image(4,0);character_change_image(7,0);break;
								
                    case 26: character_over(0);break;
                }
            break;
			
			case 13: 
                switch(order){
                    case 1: case 4: character_say(-1);break;
                    case 2: character_say(6);music_set_volume(-1,1/30);music_play(mscTeruharijouOver);break;
                    case 3: character_say(4);break;
                    case 5: character_over(1);break;
                }
            break;

        }
		#endregion
		break;
        
	case 4: 	
		#region 梦殿大祀庙
        switch (time){
            case 1: 
				#region 第一天
                switch (order){
                    case 1: 
						character_say(14);
						break;
                    case 2: 
						character_say(12);
						break;
					case 3:  case 5:  case 8:  case 10:  case 14:  case 20:  case 22:  case 23: 
						character_say(-1);
						break;
					case 4: 
						character_say(12);
						character_effect(sndQuestion,1);
						break;
					case 6: 
						character_say(7);
						character_change_image(7,5);
						break;
					case 7: 
						character_say(7);
						break;
					case 9: 
						character_say(0,sndLong1);
						break;
					case 11: 
						character_say(12);
						character_change_image(12,1);
						break;
					case 12: 
						character_leave(0);
						character_leave(7);
						character_leave(12);
						character_leave(13);
						character_leave(14);
						alarm[0] = 30;
						showBubble = 0;
						break;
					case 13:  case 15:  case 21: 
						character_say(6);
						break;
					case 16: 
						character_say(6);
						character_change_image(6,4);
						character_effect(sndQuestion,1);
						break;
					case 17: 
						character_say(-1);
						character_effect(sndTwinkle,0);
						break;
					case 18: 
						character_say(6);
						character_change_image(6,0);
						break;
					case 19: 
						character_say(6);
						character_change_image(6,2);
						break;
                    case 24: 
						character_over(0);
						break;
                }
				#endregion
				break;
			
			case 2: 
				#region 第二天
                switch (order){
                    case 1:  case 2:  case 6:  case 9:  case 13: 
						character_say(-1);
						break;
					case 3: 
						character_say(12);
						break;
					case 4: 
						character_say(0,sndShort3);
						break;
					case 5: 
						character_say(0,sndLong2);
						break;
					case 7: 
						character_say(0,sndShort2);
						break;
					case 8: 
						character_say(0,sndLong3);
						break;
					case 10:  case 11: 
						character_say(6);
						break;
					case 12: 
						character_say(0,sndLong2);
						break;
                    case 14: 
						character_over(0);
						break;
                }
				#endregion
				break;
			
			case 3: 
				#region 第三天
                switch (order){
					case 1:  case 10:  case 12:  case 18:  case 19:  case 21: 
						character_say(-1);
						break;
					case 2: 
						order = 3;
						showBubble = 0;
                        character_create(15,0,1);
						break;
					case 3: 
						character_say(-1);
						character_effect(sndQuestion, 1);
						break;
					case 4: 
						character_say(0,sndLong1)
						break;
                    case 5:  case 9:  case 20: 
						character_say(12);
						break;
					case 6:  case 7:  case 13:  case 14:  case 23:  case 24: 
						character_say(15);
						break;
					case 8:  
						character_say(15);
						character_effect(sndQuestion, 1);
						break;
					
					case 11: 
						character_say(15);
						character_effect(sndTwinkle, 1);
						break;
					case 15: 
						character_say(15);
						character_effect(sndQuestion, 1);
						character_change_image(15,2);
						break;
					case 16: 
						character_say(-1);
						character_effect(sndDamage1, 0, 15);
						break;
					case 17: 
						character_say(15);
						character_change_image(15, 1);
						break;
					case 22: 
						character_say(15);
						character_change_image(15, 0);
						break;
                    case 25: 
						character_over(0);
						break;
                }
				#endregion
				break;
			
			case 4: 
				#region 第四天
                switch (order){
					case 1:  case 3:  case 5:  case 8: 
						character_say(12);
						break;
					case 2: 
						character_say(6);
						character_change_image(6,2);
						break;
					case 4: 
						character_say(7);
						break;
					case 6: 
						character_say(7);
						character_change_image(7,1);
						character_effect(sndShakien,1,15);
						break;
					case 7: 
						character_say(12);
						character_change_image(12,2);
						break;
					case 9: 
						order++;
						showBubble = 0;
                        character_create(13,2,-1);
						break;
					case 10:  case 14: 
						character_say(-1);
						break;
					case 11: 
						order++;
						showBubble = 0;
                        character_create(15,0,1);
						break;
					case 12: 
						character_say(13);
						character_change_image(13,1);
						break;
					case 13:  case 15:  case 17:  case 18:  case 19:  case 21:  case 23: 
						character_say(15);
						break;
					case 16: 
						character_say(12);
						character_change_image(12,0);
						break;
					case 20: 
						character_say(7);
						character_change_image(7,0);
						break;
					case 22: 
						character_say(6);
						character_change_image(6,0);
						break;
                    case 24: 
						character_over(0);
						break;
                }
				#endregion
				break;
			
			case 5: 
				#region 第五天
                switch (order){
					case 1: 
						character_say(6);
						break;
					case 2:  case 3:  case 5:  case 6:  case 9: 
						character_say(7);
						break;
					case 4: 
						character_say(-1);
						character_leave(6);
						showBubble = 1;
						break;
					case 7: 
						character_say(7);
						character_effect(sndStrike1,0,15);
						break;
					case 8: 
						character_say(-1);
						break;
					case 10: 
						character_leave(7);
						character_create(15,0,1);
						showBubble = 1;
						order++;
						showBubble = 0;
						break;
					case 11:  case 17:  case 18:  case 19:  case 20:  case 22:  case 24:  case 25: 
						character_say(15);
						break;
					case 12: 
						character_say(-1);
						character_effect(sndTwinkle,1);
						break;
					case 13:  case 21:  case 23: 
						character_say(-1);
						break;
					case 14: 
						character_say(-1);
						character_effect(sndStrike1,0,15);
						break;
					case 15: 
						character_say(15);
						character_effect(sndQuestion,1);
						character_change_image(15,3);
						break;
					case 16: 
						character_say(15);
						character_change_image(15,0);
						break;
                    case 26: 
						character_over(0);
						break;
                }
				#endregion
				break;
			
			case 6: 
				#region 第六天
                switch (order){
					case 1:  case 4:  case 13:  case 15:  case 18:  case 21: 
						character_say(CharacterType.Self);
						break;
					case 2:  case 3:  case 5:  case 7:  case 8:  case 9:  case 14:  case 16:  case 17:  case 19: 
						character_say(CharacterType.Seiga);
						break;
					case 6:  case 10: 
						character_say(CharacterType.Miko);
						break;
					case 11: 	
						character_leave(CharacterType.Miko);
						character_wait(30,12);
						break;
					case 12: 
						character_say(CharacterType.Seiga);
						music_set_volume(-1,-1/60);
						break;
					case 20: 
						character_say(CharacterType.Self);
						character_leave(CharacterType.Seiga);
						showBubble = 1;
						break;
                    case 22: 
						character_over(0);
						break;
                }
				#endregion
				break;
				
			case 7: 
				#region 第七天
                switch (order){
					case 1: case 8:
						character_say(CharacterType.Sekibanki);
						break;
					case 2: case 3: case 4: case 6: case 7: case 11: case 12: case 13: case 16: case 17:
						character_say(CharacterType.Seiga);
						break;
					case 5: case 18:
						character_say(CharacterType.Self);
						break;
					case 9: 
						character_say(CharacterType.Seiga);
						character_effect(sndQuestion,1,0);
						character_change_image(CharacterType.Seiga,4)
						break;
					case 10:
						character_say(CharacterType.Sekibanki);
						character_effect(sndTwinkle,1,0);
						character_change_image(CharacterType.Sekibanki,5)
						break;
					case 14: 
						character_say(CharacterType.Self);
						character_effect(sndDamage1,0,15);
						break;
					case 15: 
						character_say(CharacterType.Seiga);
						character_change_image(CharacterType.Seiga,0)
						character_change_image(CharacterType.Sekibanki,0)
						break;
                    case 19: 
						character_over(0);
						break;
                }
				break;
				#endregion
			
			case 8: 
				#region 第八天
                switch (order){
					case 1: case 3: case 5: 
						character_say(CharacterType.Sekibanki);
						break;
					case 2: 
						character_say(CharacterType.Cuerzor);
						break;
					case 4: 
						character_say(CharacterType.Self);
						break;
					case 6:
						character_leave(CharacterType.Cuerzor);
						character_leave(CharacterType.Sekibanki);
						character_background_on(sprNewspaperTheif);
						character_wait(30,7);
						break;
					case 7: 
						character_say(CharacterType.NooneBottom);
						break;
					case 8:
						character_say(CharacterType.NooneBottom);
						character_effect(sndStrike1,0,15);
						break;
					case 9: case 13: case 14: case 17: case 19: case 20:
						character_say(CharacterType.NooneBottom);
						break;
					case 10:
						character_say(CharacterType.NooneBottom);
						character_effect(sndQuestion,1,0);
						break;
					case 11:
						character_say(CharacterType.NooneBottom);
						character_effect(sndStrike2,0,15);
						break;
					case 12:
						character_say(CharacterType.NooneBottom);
						character_effect(sndTwinkle,1,0);
						break;
					case 15:
						character_say(CharacterType.NooneBottom);
						character_effect(sndQuestion,1,0);
						break;
					case 16:
						character_say(CharacterType.NooneBottom);
						var audio = character_effect(sndQuestion,1,0);
						audio_sound_pitch(audio, 1.1)
						break;
					case 18:
						character_say(CharacterType.NooneBottom);
						var audio = character_effect(sndQuestion,1,0);
						audio_sound_pitch(audio, 1.2)
						break;
                    case 21: 
						character_over(0);
						break;
                }
				break;
				#endregion
			
			case 9: 
				#region 第九天
                switch (order){
					case 1: case 3: case 14: case 26: case 30: case 56: case 61: case 65: case 66: 
					case 67: case 68: case 70:
						character_say(CharacterType.Self);
						break;
					case 2: case 8: case 16:
						character_say(CharacterType.SeigaWithoutChisel);
						break;
					case 4:
						character_say(CharacterType.SeigaWithoutChisel);
						character_change_image(CharacterType.SeigaWithoutChisel, 1)
						break;
					case 5:
						character_say(CharacterType.Miko);
						character_effect(sndQuestion,1,0);
						break;
					case 6:
						character_say(CharacterType.SeigaWithoutChisel);
						character_effect(sndTwinkle,1,0);
						break;
					case 7: case 10: case 11: case 12: case 31: case 32: case 34: case 35: case 36: 
					case 37: case 38: case 39: case 43: case 44: case 52: case 62: case 63: case 64:
						character_say(CharacterType.Miko);
						break;
					case 9:
						character_say(CharacterType.SeigaWithoutChisel);
						character_effect(sndDamage1,0,15);
						break;
					case 13:
						character_say(CharacterType.SeigaWithoutChisel);
						character_change_image(CharacterType.SeigaWithoutChisel, 2)
						character_effect(sndStrike1,0,15);
						break;
					case 15:
						character_say(CharacterType.SeigaWithoutChisel);
						character_change_image(CharacterType.SeigaWithoutChisel, 0)
						break;
					case 17:
						character_say(CharacterType.Noone);
						character_change_image(CharacterType.SeigaWithoutChisel, 1)
						character_change_image(CharacterType.Futo, 1)
						character_change_image(CharacterType.Toziko, 1)
						character_effect(sndShakien,1,15);
						music_set_volume(0,0);
						break;
					case 18:
						character_create(CharacterType.Seiga,1,1);
						showBubble = false;
						order = 19;
						break;
					case 19:
						character_say(CharacterType.Noone);
						break;
					case 20: case 42:
						character_say(CharacterType.Self);
						character_effect(sndDamage1,0,15);
						break;
					case 21:
						character_say(CharacterType.Futo);
						character_effect(sndDamage2,0,15);
						break;
					case 22:
						character_say(CharacterType.Seiga);
						character_change_image(CharacterType.Seiga, 3)
						character_effect(sndStrike1,0,15);
						music_play(mscSuspension);
						music_set_volume(1,0);
						break;
					case 23: case 28: case 46:
						character_say(CharacterType.SeigaWithoutChisel);
						character_change_image(CharacterType.SeigaWithoutChisel, 2)
						character_effect(sndStrike2,0,15);
						break;
					case 24:
						character_say(CharacterType.Miko);
						character_change_image(CharacterType.Miko,1);
						break;
					case 25:
						character_say(CharacterType.Miko);
						character_change_image(CharacterType.Miko,0);
						break;
					case 27:
						character_say(CharacterType.Seiga);
						character_change_image(CharacterType.Seiga, 5);
						character_effect(sndStrike1,0,15);
						break;
					case 29:
						character_say(CharacterType.Miko);
						music_set_volume(-1,-1/30);
						break;
					case 33:
						character_say(CharacterType.Seiga);
						character_effect(sndTwinkle,1,0);
						break;
					case 40:
						character_say(CharacterType.Seiga);
						character_effect(noone,1,15);
						break;
					case 41: case 51: case 53: case 69:
						character_say(CharacterType.Seiga);
						break;
					case 45: case 58:
						character_say(CharacterType.Sekibanki);
						character_change_image(CharacterType.Sekibanki, 5);
						break;
					case 47:
						character_say(CharacterType.Seiga);
						character_change_image(CharacterType.Seiga, 3)
						character_effect(sndDamage1,0,15);
						break;
					case 48:
						character_say(CharacterType.Seiga);
						character_change_image(CharacterType.Seiga, 6);
						break;
					case 49:
						character_say(CharacterType.Futo);
						character_change_image(CharacterType.Futo, 3);
						break;
					case 50:
						character_say(CharacterType.Toziko);
						character_change_image(CharacterType.Toziko, 0);
						break;
					case 54:
						character_say(CharacterType.Self);
						character_effect(sndTwinkle,1,0);
						break;
					case 55:
						character_say(CharacterType.Seiga);
						character_effect(noone,0,15);
						break;
					case 57:
						character_create(CharacterType.Cuerzor,0,1);
						showBubble = false;
						order = 58;
						break;
					case 59: case 60:
						character_say(CharacterType.Cuerzor);
						break;
                    case 71: 
						character_over(0);
						music_play(mscMausoleumMap);
						break;
                }
				break;
				#endregion
				
			case 12: 
				#region 谣言粉碎者之后
                switch (order){
					case 1: case 2:
						character_say(CharacterType.SeigaWithoutChisel);
						break;
					case 3:
						character_leave(CharacterType.SeigaWithoutChisel);
						audio_play_sound(sndTransform,10,0);
						alarm[0] = 10;
						break;
					case 4:
						character_say(CharacterType.Mamizou);
						character_change_image(CharacterType.Mamizou, 1);
						break;
						
					case 5: case 9: case 10: case 11: case 13: case 14: case 16: case 17: case 18:
					case 21: case 22:  
						character_say(CharacterType.Mamizou);
						break;
						
					case 20:
						character_say(CharacterType.Mamizou);
						character_change_image(CharacterType.Mamizou, 0);
						break;
						
					case 6: case 41: 
						character_say(CharacterType.Seiga);
						character_change_image(CharacterType.Seiga,3);
						break;
						
					case 58: case 60: case 61: case 63: case 65: case 66: case 67: case 68: case 70: 
						character_say(CharacterType.Seiga);
						break;
						
					case 15:
						character_say(CharacterType.Seiga);
						character_change_image(CharacterType.Seiga,5);
						break;
						
					case 56:
						character_say(CharacterType.Seiga);
						character_change_image(CharacterType.Seiga,0);
						character_effect(sndTwinkle,1,0);
						break;
						
					case 64:
						character_say(CharacterType.Seiga);
						music_play(mscMausoleumMap);
						music_set_volume(1,0);
						break;
						
					case 7: case 8: case 12: case 24: case 28: case 30: case 34: case 45: case 53: 
					case 55: case 62: case 69: case 72: case 88: case 92: 
						character_say(CharacterType.Self);
						break;
					
					case 59: 
						character_say(CharacterType.Self);
						character_effect(sndTwinkle,0,15);
						break;

					case 19: case 27: case 29: case 31: case 32: case 33: case 36: case 37: 
					case 38: case 39: case 40: case 42: case 43: case 44: case 46: case 47: case 48: 
					case 49: case 50: case 51: case 54: case 57: case 74:
						character_say(CharacterType.Miko);
						break;
						
					case 25:
						character_say(CharacterType.Miko);
						character_change_image(CharacterType.Miko, 1);
						break;
						
					case 26:
						character_say(CharacterType.Miko);
						character_effect(sndQuestion,1,0);
						music_set_volume(-1,-1/30);
						character_change_image(CharacterType.Miko, 0);
						break;
						
					case 52:
						character_say(CharacterType.Miko);
						music_set_volume(-1,-1/30);
						break;
						
					case 35: 
						character_say(CharacterType.Miko);
						music_play(mscSuspension);
						music_set_volume(1,0);
						break;
						
					case 23:
						character_leave(CharacterType.Mamizou);
						alarm[0] = 30;
						order ++;
						break;
						
					case 71:
						character_create(CharacterType.Cuerzor, 0, 1);
						order ++;
						showBubble = false;
						break;
						
					case 73: case 77: case 78: case 79: case 80: case 81: case 82: case 83: case 84: 
					case 85: case 86: case 87: case 89: case 90: case 93: case 94: 
						character_say(CharacterType.Cuerzor);
						break;
						
					case 75: case 91: 
						character_say(CharacterType.Cuerzor);
						music_set_volume(-1,-1/30);
						break;
						
					case 76: 
						character_say(CharacterType.Cuerzor);
						music_play(mscIncredibleStory);
						music_set_volume(0,1/60);
						break;
						
                    case 95: 
						character_over(0);
						music_play(mscMausoleumMap);
						break;
                }
				break;
				#endregion
        }
		#endregion
		break;
		       
    case 13: 	
		#region 幻想乡大地图
        switch (time){
            case 1: 
                switch (order){
                    case 1: character_say(-1,0);character_effect(sndQuestion,1,0,0);music_set_volume(0,0)break;
                    case 2: character_say(0,sndLong2);break;
                    case 3: alarm[0]=60;order+=1;showBubble=0;audio_play_sound(sndPaper,10,0)break;
                    case 4: character_say(0,sndLong2);break;
                    case 5: case 7: character_say(-1,0);break;
                    case 6: character_say(0,sndShort3);character_effect(sndDamage1,0,15);break;
                    case 8: character_say(0,sndLong2);character_effect(sndTwinkle,0,0);break;
                    case 9: character_say(-1,0);music_set_volume(-1,1/60);break;
                    case 10: character_over(0);
                }
            break;
            case 2: 
                switch (order){
                    case 1: character_say(0,sndShort2);break;
                    case 2: character_say(-1,0);character_effect(sndStrike1,0,20);break;
                    case 3: character_say(0,sndShort1);break;
                    case 4: case 5: case 6: case 8: character_say(-1,0);break;
                    case 7: character_say(0,sndSc1)break;
                    case 9: character_over(0);
                }
            break;
			
			case 3: 
                switch (order){
                    case 1: character_say(0,sndShort2);break;
                    case 2: case 6: case 9: character_say(-1);break;
                    case 3: character_say(-2);music_set_volume(0,0);character_effect(sndQuestion,1) break;
                    case 4: character_say(6);break;
                    case 5: order=6;showBubble=0;character_create(10,0,-1);character_create(11,0,-1) break;
                    case 7: character_say(10);break;
					case 8: case 10: case 11: character_say(11);break;
					case 12: character_over(0);
                }
            break;
        }
		#endregion
		break;
}