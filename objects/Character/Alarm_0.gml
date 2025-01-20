var sayingOne,nobubble;
sayingOne = CharacterType.Villager;
nobubble = 0;

place = round(place);
time = round(time);

#region 关卡
if(position == 0){
    switch (place){
        case 1:
			#region 万圣夜
            switch (time){
                case 1:if (order == 55) sayingOne = 1;break;
                case 3:if (order == 1) sayingOne = 1;break;
                case 5:if (order == 51) sayingOne = 1;break;
                case 7:if (global.DriveFound == 1 and global.CardSlots < 7) order = 4;break;
            }
			#endregion
			break;
			
        case 2:
			#region 梦境世界
            switch (time){
                case 1:if (order == 55) sayingOne = 2;break;
                case 8:if (order == 1) sayingOne = 2;break;
                case 9:if (order == 1) character_effect(sndStrike1,0,15)break;
                case 11:
					if (order == 51) {
                        sayingOne = 2;character_effect(-4,-1,15,0)
					}
                    if (order == 52) {
                        sayingOne = 2;character_effect(-4,0,15,0)
					}
                break;
            }
			#endregion
			break;
			
        case 3:
			#region 辉针城
            switch (time){
                case 1:
                    if (order == 6) {
                        sayingOne = 4;
                        character_effect(sndStrike1,0,15)
                    }
                    if (order == 54) 
                        sayingOne = 4;
                break;
                case 3:
                    if (order == 11) sayingOne = 5;
                    if (order == 53) sayingOne = 4;
                break;
                case 4:if (order == 1) sayingOne = 6;
                break;
                case 5:if (order == 1 or order == 53) sayingOne = 6;
                    if (order == 11) sayingOne = 7;
                break;
                case 6:if (order == 1) sayingOne = -1;
                break;
				case 7:if (order == 1) sayingOne = 7;
					if (order == 11) sayingOne = 6;
					if (order == 21) sayingOne = 9;
					if (order == 23) {
						sayingOne = 7;
						character_effect(sndStrike1,0,15)
					}if (order == 51) {
						sayingOne = 7;
					}if (order == 53) {
						sayingOne = 9;
					}
                break;
				case 8:if (order == 1) sayingOne = 6;
					if (order == 51) sayingOne = 0;
                break;
				case 9:if (order == 1) or (order == 13) sayingOne = 7;
					if (order == 11) sayingOne = 8;
					if (order == 51) sayingOne = -1;
                break;
				
				case 11:if (order == 1) sayingOne = -1;
					if (order == 51) 
					{
						sayingOne = -2;character_effect(sndHerobrineLaugh, -1, 15, 5);
					}
					if (order == 52) 
					{	
						sayingOne = -1;character_effect(-4, 0, 15, 3);
					}
				break;
            }
			#endregion
			break;

		case 4:
			#region 梦殿大祀庙
			switch (time){
                case 1:
                    if (order == 1) 
                        sayingOne = 12;
					if (order == 5) 
					{
                        sayingOne = 13;
						character_effect(sndStrike1,0,15);
					}
					break;
				case 2: case 5:
                    if (order == 1) 
                        sayingOne = 12;
					break;
				case 3: case 4:
					#region 第三、四天
					if (order == 1) sayingOne = 13;
					#endregion
					break;
				case 7:
					#region 第七天
					if (order == 1) sayingOne = CharacterType.Toziko;
					if (order == 51) sayingOne = CharacterType.Villager;
					#endregion
					break;
				case 8: case 9:
					#region 第九天
					if (order == 1) sayingOne = CharacterType.Miko;
					if (order == 11) sayingOne = CharacterType.Self;
					if (order == 51) sayingOne = CharacterType.Villager;
					break;
					#endregion
			}
			#endregion
			break;
    }
}
#endregion

#region 地图
if(position == 1){
    switch (place){
        case 1:
			#region 万圣夜
            switch (time){
                case 2:case 3:case 4:case 5:case 7:case 8:if (order == 1) sayingOne = 1;break;
                case 11:if (order == 1 or order == 6) sayingOne = 1;break;
            }
			break;
			#endregion
			
        case 2:
			#region 梦境世界
            switch (time){
                case 1:if (order == 1) sayingOne = 2;character_effect(sndStrike1,0,15)break;
                case 2:if (order == 1) sayingOne = 2;character_effect(sndDamage1,0,15)break;
                case 5:case 7:case 9:case 10:if (order == 1) sayingOne = 2;break;
                case 6:
                    if (order == 1) 
                        sayingOne = 2;
                    if (order == 4){
                        character_say(0,-4);
                        character_effect(sndDamage1,0,15)
                    }
                break;
                case 8:
                    if (order == 1){
                        character_effect(sndDamage1,0,15)
                    }
                break;
                case 11:sayingOne = 2;
                break;
            }
			break;
			#endregion
			
        case 3:
			#region 辉针城
            switch (time){
                case 1:if (order == 1) sayingOne = -1;break;
                case 2:case 4:case 9:case 12:if (order == 1) sayingOne = 4;break;
                case 3:
                    if (order == 5.5) {
                        character_effect(sndTwinkle,1,0,0);
                        alarm[0]=30
                        order = 6
                        nobubble = 1
                    }if (order == 6) {
                        sayingOne = 6;
                    }
                break;
                
                case 5:if (order == 1) sayingOne = -1;
                    if (order == 11) {
                        sayingOne = 8;
                        character_effect(sndQuestion,1,0,0)
                    }
                break;
                
                case 6:if (order == 1) sayingOne = 7;break;
				
				case 7:
					if (order == 1) sayingOne = 9;
					if (order == 8) sayingOne = -1;
					if (order == 9) {
						sayingOne = 6;
						character_effect(sndQuestion,1,0,0);
						music_set_volume(-1,-1/60)
					}
				break;
				
				case 8:
					if (order == 1) sayingOne = 6;
				break;
				
				case 10:
					if (order == 1) sayingOne = 7;
				break;
				
				case 11:
					if (order == 1) sayingOne = 4;music_set_volume(-1,-1/30);
				break;
				case 13:
					if (order == 1) 
					{
						sayingOne = 4;
						music_set_volume(-1,-1/30);
					}
					if (order == 5){
						goto_plot_room(1);
						nobubble = 1;
					}
					break;

            }
			break;
			#endregion
			
		case 4:
			#region 梦殿大祀庙
            switch (time){
                case 1:
					#region 第一天
					if (order == 1) sayingOne = 13;
					else
					if (order == 12)
					{
						nobubble = 1;
						character_create(6,0,1);
						order+=1;
					}else
					if (order == 13)
					{
						sayingOne = 6
						character_effect(sndQuestion,1);
						music_set_volume(-1,-1/30);
					}
					#endregion
					break;
				case 2:
					#region 第二天
					if (order == 1) sayingOne = -1;
					#endregion
					break;
				case 3:
					#region 第三天
					if (order == 1) sayingOne = 12;
					if (order == 3) sayingOne = 15;
					#endregion
					break;
				case 4:
					#region 第四天
					if (order == 1) sayingOne = 6;
					if (order == 10) sayingOne = 13;
					if (order == 12) 
					{
						sayingOne = 15;
						character_effect(sndTwinkle,1)
					}
					#endregion
					break;
				case 5:
					#region 第五天
					if (order == 1) sayingOne = 7;
					if (order == 11) sayingOne = 15;
					#endregion
					break;
				case 6:
					#region 第六天
					if (order == 1) sayingOne = CharacterType.Seiga;
					if (order == 12) sayingOne = CharacterType.Self;
					#endregion
					break;
				case 7:
					#region 第七天
					if (order == 1) sayingOne = CharacterType.Seiga;
					break;
					#endregion
				case 8:
					#region 第八天
					if (order == 1) sayingOne = CharacterType.Cuerzor;
					if (order == 7) sayingOne = CharacterType.NooneBottom;
					break;
					#endregion
				case 9:
					#region 第九天
					if (order == 1) 
						sayingOne = CharacterType.SeigaWithoutChisel;
					if (order == 19) 
						sayingOne = CharacterType.Seiga;
					if (order == 58) 
					{
						sayingOne = CharacterType.Cuerzor;
						character_effect(sndQuestion,1,0,0);
					}
					break;
					#endregion
				
				#region 谣言烛之后
				case 12:
					if (order == 1) 
					{
						sayingOne = CharacterType.Seiga;
						character_effect(sndStrike1, 0, 15);
					}
					else if (order == 3) 
					{
						character_create(CharacterType.Mamizou, 0, 1);
						order = 1000;
						audio_play_sound(sndTransform,10,0);
						nobubble = true;
					}
					else if (order == 4 or order == 24) 
					{
						sayingOne = CharacterType.Miko;
					}
					else if (order == 1000) 
					{
						character_effect(sndTwinkle,1,0);
						order = 4;
						alarm[0]=30;
						nobubble = true;
					}
					else if (order == 72) 
					{
						sayingOne = CharacterType.Cuerzor;
					}
					else 
					{
						sayingOne = CharacterType.Self;
					}
					break;
				#endregion
            }
			break;
			#endregion
			
        case 13:
			#region 幻想乡地图
            switch (time){
                case 1:if (order == 4) sayingOne = -1;break;
				case 3:if (order == 1) sayingOne = -1;
					if (order == 6) 
					{
						sayingOne = 11;
						character_effect(sndTwinkle,1);
						music_set_volume(-1,1/30);
					}
					break;
            }
			break;
			#endregion
    }
}
#endregion

#region 商店
if(position == 3){
    switch (place){
        case 14:{
            switch (time){
                case 1:if (order == 1 or order == 14) sayingOne = 3;
                    break;
                case 2:if (order == 1) sayingOne = 3;
                    break;
				case 3:
					if (order == 1) sayingOne = -2;
					if (order == 3.5) 
					{
                        character_effect(sndQuestion,1,0,0);
                        alarm[0]=30
                        order = 4
                        nobubble = 1
                    }
					if (order == 4) 
					{
                        sayingOne = 16;
                    }
					if (order == 8) 
					{
                        sayingOne = 3;
                    }
                    break;
            }
        }break;
        
    }
}
#endregion

#region 谣言粉碎者
if(position == 4)
{
    switch (place)
	{
		#region 第一章
        case 1:
            switch (time){
                case 0:
					if (order == 1) 
					{
						sayingOne = -1;
						character_effect(sndDamage1,0,15,5)
					}else if (order == 11) {
						sayingOne = -1;
						character_effect(sndTwinkle,1,0)
					}
                    break;
				case 2:
					if (order == 1) 
					{
						sayingOne = 8;
					}
                    break;
				case 4:
					if (order == 1) 
					{
						sayingOne = -1;
						character_effect(sndShakien,0,15,5)
					}else if (order == 6) 
					{
						sayingOne = 6;
					}
                    break;
				case 7:
					if (order == 1) 
					{
						sayingOne = -1;
					}else if (order == 6) 
					{
						sayingOne = 6;
					}
                    break;
				case 11:
					if (order == 1) 
					{
						sayingOne = -1;
					}else if (order == 8) 
					{
						sayingOne = 6;
					}
                    break;
				case 16:
					if (order == 1) 
					{
						sayingOne = 6;
					}
                    break;
				default:
					sayingOne = -1;
					break;
            }
			break;
		#endregion
		
		#region 第二章
		case 2:
            switch (time){
				case 1:
					if (order == 1) 
						sayingOne = CharacterType.Self;
					if (order == 3) 
					{
						sayingOne = CharacterType.Miko;
						character_effect(sndQuestion,1,0,0);
					}
                    break;
					
				case 5:
					if (order == 1)
					{
						character_show(CharacterItem.Newspaper, -1, -1);
						sayingOne = CharacterType.Self;
					}
					break;
				
				case 6:
					if (order == 1)
						sayingOne = CharacterType.Self;
					if (order == 2)
						sayingOne = CharacterType.Cuerzor;
					if (order == 9)
						sayingOne = CharacterType.Sekibanki;
					break;
					
				case 10:
					if (order == 1)
					{
						sayingOne = CharacterType.Self;
						character_effect(sndShakien, 1, 0);
						music_set_volume(-1, -1/30);
					}
					break;
					
				case 11:
					if (order == 1)
					{
						sayingOne = CharacterType.Self;
						music_set_volume(-1, -1/30);
					}
					else if (order == 14)
					{
						sayingOne = CharacterType.Cuerzor;
						rumour_candle_burn(50);
					}
					else if (order == 22)
						sayingOne = CharacterType.Miko;
					else if (order == 34)
						sayingOne = CharacterType.Akyuu;
					else if (order == 54)
					{
						alarm[0] = 75;
						order = 55;
						nobubble = 1;
						color_screen_set_alpha_speed(0, -1/60);
						color_screen_set_time(0, false, 60);
						character_change_image(CharacterType.Seiga, 0);
					}
					else if (order == 55)
					{
						sayingOne = CharacterType.Miko;
						
					}
					else if (order == 85)
					{
						sayingOne = CharacterType.Noone;
						character_effect(sndShakien, 1, 15);
					}
					else if (order == 86)
					{
						sayingOne = CharacterType.Miko;
					}
					else
						sayingOne = CharacterType.Self;
					break;
					
				case 15:
					if (order == 10)
					{
						sayingOne = CharacterType.Miko;
					}
					else
						sayingOne = CharacterType.Self
					break;
					
				case 17:
					if (order == 2)
					{
						sayingOne = CharacterType.SeigaWithoutChisel;
						character_effect(sndQuestion, 1, 0);
					}
					else
						sayingOne = CharacterType.Self
					break;
					
				case 25:
					if (order == 22)
					{
						sayingOne = CharacterType.Miko;
					}
					else
					if (order == 26)
					{
						sayingOne = CharacterType.Cuerzor;
						character_effect(sndQuestion, 1, 0);
					}
					else if (order == 42 or order == 54)
					{
						sayingOne = CharacterType.Self;
						character_effect(sndShakien, 0, 15);
					}
					else if (order == 86)
					{
						sayingOne = CharacterType.Toziko;
					}
					else if (order == 87)
					{
						sayingOne = CharacterType.YoshikaWounded;
					}
					else if (order == 190 or order == 174 or order == 183)
					{
						sayingOne = CharacterType.Self;
						music_set_volume(-1,-1/30);
					}
					else if (order == 188)
					{
						sayingOne = CharacterType.Miko;
					}
					else if (order == 10000)
					{
						alarm[0] = 75;
						order = 87;
						nobubble = 1;
						character_create(CharacterType.Miko, 0, -1);
						character_create(CharacterType.Seiga, 0, -1);
						character_create(CharacterType.SeigaWithoutChisel, 2, 1);
						character_create(CharacterType.Cuerzor, 0, 1);
						character_create(CharacterType.YoshikaWounded, 1, 1);
						color_screen_set_alpha_speed(0, -1/60);
						color_screen_set_time(0, false, 60);
					}
					else
					{
						sayingOne = CharacterType.Self;
					}
					break;	
				
				case 26:
					sayingOne = CharacterType.Miko;
					break;
					
				default:
					sayingOne = CharacterType.Self;
					break;
            }
			break;
		#endregion
    
		default:
			sayingOne = CharacterType.Self;
			break;
	}
}
#endregion

#region 剧情房间
if(position == 5){
    switch (place){
        case 1:{
			if (order == 1) sayingOne = -3;
            break;
        }break;
        case 2:{
			if (order == 1) sayingOne = 11;
            break;
        }break;
    }
}
#endregion

showBubble=!nobubble
if sayingOne>=0{
    chr_saying[sayingOne]=1
    bubble_position = chr_position[sayingOne]
}else{
    bubble_position = 0
	if sayingOne == -2
		bubble_position = 2
	if sayingOne == -3
		bubble_position = 3
}

character_replace_order(sayingOne)


#region 村民音效
if chr_saying[0]{
    switch position{
	    case 0: 
			#region 关卡
	        switch place{
		        case 0:
					#region 序章
		            if order=1 audio_play_sound(sndShort2,10,0)
		            if order=7 audio_play_sound(sndSc1,10,0)
					#endregion
					break;
            
		        case 1:
					#region 万圣夜
		            switch (time){
			            case 1:case 9:case 11:
			                if order=1 audio_play_sound(sndShort2,10,0)
			                if order=51 audio_play_sound(sndShort2,10,0)
			            break;
                
			            case 2:
			                if order=1 audio_play_sound(sndShort2,10,0)
			                if order=5 audio_play_sound(sndSc1,10,0)
			                if order=51 audio_play_sound(sndShort2,10,0)
			            break;
			            case 3:case 4:case 6:case 8:
			                if order=1 audio_play_sound(sndShort2,10,0)
			                if order=51 audio_play_sound(sndSc1,10,0)
			            break;
			            case 7:
			                if order=1 audio_play_sound(sndLong2,10,0)
			                if order=4 audio_play_sound(sndShort1,10,0)
			                if order=51 audio_play_sound(sndSc1,10,0)
			            break;
		            }
					#endregion
					break;
            
		        case 2:
					#region 梦境世界
		            switch (time){
			            case 1:case 3:case 4:case 8:case 9:
			                if order=1 audio_play_sound(sndSc1,10,0)
			                if order=51 audio_play_sound(sndShort3,10,0)
							break;
			            case 2:case 5:case 6:case 7:
			                if order=1 audio_play_sound(sndLong3,10,0)
			                if order=51 audio_play_sound(sndSc1,10,0)
							break;
		            }
					#endregion
					break;
					
		        case 3:
					#region 辉针城
		            switch (time){
			            case 1:
			                if order=1 audio_play_sound(sndShort2,10,0)
			                if order=51 audio_play_sound(sndShort3,10,0)
			            break;
			            case 2:
			                if order=1 audio_play_sound(sndShort3,10,0)
			                if order=51 audio_play_sound(sndSc1,10,0)
			            break;
			            case 3:if order=1 or order=51 audio_play_sound(sndShort3,10,0)break;
			            case 4:case 5:case 6:if order=51 audio_play_sound(sndShort3,10,0)break;
						case 10:if (order == 1) audio_play_sound(sndLong2,10,0);break;
		            }
					#endregion
					break;
					
				case 4:
					#region 梦殿大祀庙
		            switch (time){
			            case 1: case 2: case 3: case 4: case 5: case 6: case 7:
			                if (order=51) 
								audio_play_sound(sndShort3,10,0);
							break;
						case 8: case 9:
							if (order=51) 
								audio_play_sound(sndSc1,10,0);
							break;
		            }
					#endregion
					break;
	        }
			#endregion
			break;

	    case 1:
			#region 地图
	        switch (place){
	        case 1:
	            switch (time){
	                case 1:
	                    switch order{
	                        case 1:audio_play_sound(sndSc2,10,0)break;
	                    }
	                break;
	                case 6:
	                    switch order{
	                        case 1:audio_play_sound(sndShort3,10,0)break;
	                    }
	            break;
	            }
	        break;
	        case 2:
	            switch (time){
	                case 3:if (order == 1) audio_play_sound(sndShort3,10,0)break;
	                case 4:if (order == 1) audio_play_sound(sndLong2,10,0)break;
	            }
	        break;
	        case 3:
	            switch (time){
	                case 3:if (order == 1) audio_play_sound(sndLong1,10,0)break;
	            }
	        break;
	        case 13:
	            switch (time){
	                case 1:if (order == 1) audio_play_sound(sndShort3,10,0)break;
	                case 2:if (order == 1) audio_play_sound(sndLong2,10,0)break;
	            }
	        break;
	        }
			#endregion
			break;
    
	    case 2: 
			#region 纸条
	        switch (place){
	            case 1:case 2:case 3:case 4:case 14:
					switch order{
						case 1:audio_play_sound(sndShort3,10,0)
						break;
					}
					break;
				}
			#endregion
			break;
    
	    case 3:
			#region 商店
	        switch (time){
	            case 1:case 2:case 3:
					switch order{
						case 1:audio_play_sound(sndShort3,10,0)
						break;
					}
					break;
	        }
			#endregion
			break;
    }
}else if (showBubble) audio_play_sound(sndTalk,10,0)

#endregion 