var keyFrame1,keyFrame2,frame,steps,value = argument0;
            keyFrame1=0
            keyFrame2=0
            frame=0
            steps=0
            
            keyFrame1=0;keyFrame2=6
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle= lerp(image_a,0, linear(frame / steps))
                head_angle= lerp(head_a,0, linear(frame / steps))
                body_angle= lerp(body_a,0, linear(frame / steps))
                skirt_angle= lerp(skirt_a,0, linear(frame / steps))
                skirt_xscale= lerp(skirt_xsc,1, linear(frame / steps))
                skirt_yscale= lerp(skirt_ysc,1, linear(frame / steps))
                RUarm_angle= lerp(RUarm_a,-105, linear(frame / steps))
                LUarm_angle= lerp(LUarm_a,105, linear(frame / steps))
                RLarm_angle= lerp(RLarm_a,0, linear(frame / steps))
                LLarm_angle= lerp(LLarm_a,0, linear(frame / steps))
				leg_height= lerp(leg_height_a,44, linear(frame / steps))

                if is_skip_over(actionFrame,value,keyFrame2) {
                    kagerou_action_save()
                }
            }
            if actionFrame>keyFrame2{
				if ready_to_charge = 0{
					do{
						charging_x = irandom(600)+220
						charging_z = irandom(400)+160
					}until point_distance(x,z,charging_x,charging_z) >=300
					
					if (LevelMain.difficulty == game_difficulty.Easy)
						charging_times =0
					else if (LevelMain.difficulty == game_difficulty.Normal)
						charging_times =2
					else if (LevelMain.difficulty == game_difficulty.Hard)
						charging_times =4
					ready_to_charge =1
					audio_play_sound(sndKagerouWolf,10,0)
				}
				action = -1
            }
	actionFrame+=value;