var keyFrame1,keyFrame2,frame,steps,value = argument0;

            keyFrame1=0
            keyFrame2=0
            frame=0
            steps=0
            
            keyFrame1=0;keyFrame2=25
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
            
                image_angle= lerp(image_a,0, ease_out(frame / steps))
                head_angle= lerp(head_a,0, ease_out(frame / steps))
                body_angle= lerp(body_a,15, ease_out(frame / steps))
                RUarm_angle= lerp(RUarm_a,-180, ease_out(frame / steps))
                LUarm_angle= lerp(LUarm_a,0, ease_out(frame / steps))
                RLarm_angle= lerp(RLarm_a,-90, ease_out(frame / steps))
                LLarm_angle= lerp(LLarm_a,0, ease_out(frame / steps))
                RUleg_angle= lerp(RUleg_a,0, ease_out(frame / steps))
                RLleg_angle= lerp(RLleg_a,0, ease_out(frame / steps))
                LUleg_angle= lerp(LUleg_a,0, ease_out(frame / steps))
                LLleg_angle= lerp(LLleg_a,0, ease_out(frame / steps))
                hammer_angle= lerp(hammer_a,0, ease_out(frame / steps))
                leg_height= lerp(legh,58, ease_out(frame / steps))
                
                if is_skip_over(actionFrame,value,keyFrame2) {
                    mutant_action_save()
                }
            }
            
            
            keyFrame1=26;keyFrame2=40
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
            
                image_angle= lerp(image_a,-15, ease_in(frame / steps))
                head_angle= lerp(head_a,0, ease_in(frame / steps))
                body_angle= lerp(body_a,-15, ease_in(frame / steps))
                RUarm_angle= lerp(RUarm_a,-60, ease_in(frame / steps))
                LUarm_angle= lerp(LUarm_a,0, ease_in(frame / steps))
                RLarm_angle= lerp(RLarm_a,0, ease_in(frame / steps))
                LLarm_angle= lerp(LLarm_a,0, ease_in(frame / steps))
                RUleg_angle= lerp(RUleg_a,-45, ease_in(frame / steps))
                RLleg_angle= lerp(RLleg_a,30, ease_in(frame / steps))
                LUleg_angle= lerp(LUleg_a,0, ease_in(frame / steps))
                LLleg_angle= lerp(LLleg_a,0, ease_in(frame / steps))
                hammer_angle= lerp(hammer_a,0, ease_in(frame / steps))
                leg_height= lerp(legh,58, ease_in(frame / steps))
                
               
                if is_skip_over(actionFrame,value,keyFrame2) mutant_action_save()
				
				if is_skip_over(actionFrame,value,35) {
					have_imp = 0
					audio_play_sound(sndSwing,10,0)
					audio_play_sound(choose(sndImpLaugh1,sndImpLaugh2),10,0)
					with enemy_create(x+(basket_x-210)*image_xscale,y-(basket_y-256),64){
						position_init(other.z,256-other.basket_y)
						fallSpeed = 10*other.image_yscale
						being_thrown = 1
						charmed = other.charmed 
						mind_clearable = other.mind_clearable 
						controller = other.controller
					}
				}
            }
            keyFrame1=41;keyFrame2=45
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
            
                image_angle=  lerp(image_a,0, linear(frame / steps))
                head_angle=  lerp(head_a,0, linear(frame / steps))
                body_angle=  lerp(body_a,0, linear(frame / steps))
                RUarm_angle=  lerp(RUarm_a,0, linear(frame / steps))
                LUarm_angle=  lerp(LUarm_a,0, linear(frame / steps))
                RLarm_angle=  lerp(RLarm_a,0, linear(frame / steps))
                LLarm_angle=  lerp(LLarm_a,0, linear(frame / steps))
                RUleg_angle=  lerp(RUleg_a,0, linear(frame / steps))
                RLleg_angle=  lerp(RLleg_a,0, linear(frame / steps))
                LUleg_angle=  lerp(LUleg_a,0, linear(frame / steps))
                LLleg_angle=  lerp(LLleg_a,0, linear(frame / steps))
                hammer_angle=  lerp(hammer_a,0, linear(frame / steps))
                leg_height=  lerp(legh,58, linear(frame / steps))
                
               
                if is_skip_over(actionFrame,value,keyFrame2) mutant_action_save()
            }
            if actionFrame>keyFrame2{
                action = 0
                mode = 1
                throwing_imp = 0
            }
actionFrame += value