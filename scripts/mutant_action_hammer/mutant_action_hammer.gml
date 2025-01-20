var keyFrame1,keyFrame2,frame,steps,value = argument0;
            keyFrame1=0
            keyFrame2=0
            frame=0
            steps=0
            
            keyFrame1=0;keyFrame2=27
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
            
                image_angle= lerp(image_a,-30, ease_out(frame / steps))
                head_angle= lerp(head_a,0, ease_out(frame / steps))
                body_angle= lerp(body_a,0, ease_out(frame / steps))
                RUarm_angle= lerp(RUarm_a,-60, ease_out(frame / steps))
                LUarm_angle= lerp(LUarm_a,-120, ease_out(frame / steps))
                RLarm_angle= lerp(RLarm_a,-30, ease_out(frame / steps))
                LLarm_angle= lerp(LLarm_a,-30, ease_out(frame / steps))
                RUleg_angle= lerp(RUleg_a,-30, ease_out(frame / steps))
                RLleg_angle= lerp(RLleg_a,15, ease_out(frame / steps))
                LUleg_angle= lerp(LUleg_a,0, ease_out(frame / steps))
                LLleg_angle= lerp(LLleg_a,30, ease_out(frame / steps))
                hammer_angle= lerp(hammer_a,0, ease_out(frame / steps))
                leg_height= lerp(legh,58, ease_out(frame / steps))
                
                if is_skip_over(actionFrame,value,keyFrame2) {
                    mutant_action_save()
                }
            }
            
            
            keyFrame1=27;keyFrame2=40
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
            
                image_angle= lerp(image_a,0, ease_in(frame / steps))
                head_angle= lerp(head_a,0, ease_in(frame / steps))
                body_angle= lerp(body_a,45, ease_in(frame / steps))
                RUarm_angle= lerp(RUarm_a,-30, ease_in(frame / steps))
                LUarm_angle= lerp(LUarm_a,-45, ease_in(frame / steps))
                RLarm_angle= lerp(RLarm_a,0, ease_in(frame / steps))
                LLarm_angle= lerp(LLarm_a,0, ease_in(frame / steps))
                RUleg_angle= lerp(RUleg_a,-60, ease_in(frame / steps))
                RLleg_angle= lerp(RLleg_a,90, ease_in(frame / steps))
                LUleg_angle= lerp(LUleg_a,30, ease_in(frame / steps))
                LLleg_angle= lerp(LLleg_a,15, ease_in(frame / steps))
                hammer_angle= lerp(hammer_a,30, ease_in(frame / steps))
                leg_height= lerp(legh,50, ease_in(frame / steps))
                
               
                if is_skip_over(actionFrame,value,keyFrame2) mutant_action_save()
            }
            keyFrame1=40;keyFrame2=60
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
            
                image_angle= lerp(image_a,0, ease_in(frame / steps))
                head_angle= lerp(head_a,0, ease_in(frame / steps))
                body_angle= lerp(body_a,0, ease_in(frame / steps))
                RUarm_angle= lerp(RUarm_a,0, ease_in(frame / steps))
                LUarm_angle= lerp(LUarm_a,0, ease_in(frame / steps))
                RLarm_angle= lerp(RLarm_a,0, ease_in(frame / steps))
                LLarm_angle= lerp(LLarm_a,0, ease_in(frame / steps))
                RUleg_angle= lerp(RUleg_a,0, ease_in(frame / steps))
                RLleg_angle= lerp(RLleg_a,0, ease_in(frame / steps))
                LUleg_angle= lerp(LUleg_a,0, ease_in(frame / steps))
                LLleg_angle= lerp(LLleg_a,0, ease_in(frame / steps))
                hammer_angle= lerp(hammer_a,0, ease_in(frame / steps))
                leg_height= lerp(legh,58, ease_in_and_out(frame / steps))
                
               
                if is_skip_over(actionFrame,value,keyFrame2) mutant_action_save()
            }
            if actionFrame>keyFrame2{
                action = 0
                mode = 1
            }
			
actionFrame += value;