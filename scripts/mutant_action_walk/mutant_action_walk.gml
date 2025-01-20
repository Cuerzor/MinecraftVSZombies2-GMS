var keyFrame1,keyFrame2,frame,steps,value = argument0;

            keyFrame1=0
            keyFrame2=0
            frame=0
            steps=0
            
            keyFrame1=0;keyFrame2=15
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
            
                image_angle= lerp(image_a,0, linear(frame / steps))
                head_angle= lerp(head_a,0, linear(frame / steps))
                body_angle= lerp(body_a,0, linear(frame / steps))
                RUleg_angle= lerp(RUleg_a,15, linear(frame / steps))
                RLleg_angle= lerp(RLleg_a,30, linear(frame / steps))
                LUleg_angle= lerp(LUleg_a,-60, linear(frame / steps))
                LLleg_angle= lerp(LLleg_a,60, linear(frame / steps))
                hammer_angle= lerp(hammer_a,0, linear(frame / steps))
                leg_height= lerp(legh,58, ease_in(frame / steps))
                
                if is_skip_over(actionFrame,value,keyFrame2) {
                    image_a=image_angle
                    head_a=head_angle
                    body_a=body_angle
                    RUleg_a=RUleg_angle
                    RLleg_a=RLleg_angle
                    LUleg_a=LUleg_angle
                    LLleg_a=LLleg_angle
                    hammer_a=hammer_angle
                    legh=leg_height
                }
            }
            
            
            keyFrame1=16;keyFrame2=20
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
            
                image_angle= lerp(image_a,0, linear(frame / steps))
                head_angle= lerp(head_a,0, linear(frame / steps))
                body_angle= lerp(body_a,0, linear(frame / steps))
                RUleg_angle= lerp(RUleg_a,30, linear(frame / steps))
                RLleg_angle= lerp(RLleg_a,30, linear(frame / steps))
                LUleg_angle= lerp(LUleg_a,-30, linear(frame / steps))
                LLleg_angle= lerp(LLleg_a,30, linear(frame / steps))
                hammer_angle= lerp(hammer_a,0, linear(frame / steps))
                leg_height= lerp(legh,54, ease_out(frame / steps))
                
               
                if is_skip_over(actionFrame,value,keyFrame2) {
                    image_a=image_angle
                    head_a=head_angle
                    body_a=body_angle
                    RUleg_a=RUleg_angle
                    RLleg_a=RLleg_angle
                    LUleg_a=LUleg_angle
                    LLleg_a=LLleg_angle
                    hammer_a=hammer_angle
                    legh=leg_height
                }
            }
            
            keyFrame1=21;keyFrame2=35
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
            
                image_angle= lerp(image_a,0, linear(frame / steps))
                head_angle= lerp(head_a,0, linear(frame / steps))
                body_angle= lerp(body_a,0, linear(frame / steps))
                RUleg_angle= lerp(RUleg_a,-60, linear(frame / steps))
                RLleg_angle= lerp(RLleg_a,60, linear(frame / steps))
                LUleg_angle= lerp(LUleg_a,15, linear(frame / steps))
                LLleg_angle= lerp(LLleg_a,30, linear(frame / steps))
                hammer_angle= lerp(hammer_a,0, linear(frame / steps))
                leg_height= lerp(legh,58,ease_in(frame / steps))
               
                if is_skip_over(actionFrame,value,keyFrame2) {
                    image_a=image_angle
                    head_a=head_angle
                    body_a=body_angle
                    RUleg_a=RUleg_angle
                    RLleg_a=RLleg_angle
                    LUleg_a=LUleg_angle
                    LLleg_a=LLleg_angle
                    hammer_a=hammer_angle
                    legh=leg_height
                }
            }
            
            keyFrame1=36;keyFrame2=40
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
            
                image_angle= lerp(image_a,0, linear(frame / steps))
                head_angle= lerp(head_a,0, linear(frame / steps))
                body_angle= lerp(body_a,0, linear(frame / steps))
                RUleg_angle= lerp(RUleg_a,-30, linear(frame / steps))
                RLleg_angle= lerp(RLleg_a,30, linear(frame / steps))
                LUleg_angle= lerp(LUleg_a,30, linear(frame / steps))
                LLleg_angle= lerp(LLleg_a,30, linear(frame / steps))
                hammer_angle= lerp(hammer_a,0, linear(frame / steps))
                leg_height= lerp(legh,54,ease_out(frame / steps))
               
                if is_skip_over(actionFrame,value,keyFrame2) {
                    image_a=image_angle
                    head_a=head_angle
                    body_a=body_angle
                    RUleg_a=RUleg_angle
                    RLleg_a=RLleg_angle
                    LUleg_a=LUleg_angle
                    LLleg_a=LLleg_angle
                    hammer_a=hammer_angle
                    legh=leg_height
                }
            }
            
            
            keyFrame1=0;keyFrame2=20
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
            
                RUarm_angle= lerp(RUarm_a,-30, ease_in_and_out(frame / steps))
                LUarm_angle= lerp(LUarm_a,30, ease_in_and_out(frame / steps))
                RLarm_angle= lerp(RLarm_a,-30, ease_in_and_out(frame / steps))
                LLarm_angle= lerp(LLarm_a,-30, ease_in_and_out(frame / steps))
                
                if is_skip_over(actionFrame,value,keyFrame2) {
                    RUarm_a=RUarm_angle
                    LUarm_a=LUarm_angle
                    RLarm_a=RLarm_angle
                    LLarm_a=LLarm_angle
                }
            }
            keyFrame1=21;keyFrame2=40
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
            
                RUarm_angle= lerp(RUarm_a,30, ease_in_and_out(frame / steps))
                LUarm_angle= lerp(LUarm_a,-30, ease_in_and_out(frame / steps))
                RLarm_angle= lerp(RLarm_a,-30, ease_in_and_out(frame / steps))
                LLarm_angle= lerp(LLarm_a,-30, ease_in_and_out(frame / steps))
                
                if is_skip_over(actionFrame,value,keyFrame2) {
                    RUarm_a=RUarm_angle
                    LUarm_a=LUarm_angle
                    RLarm_a=RLarm_angle
                    LLarm_a=LLarm_angle
                }
            }
            
            if actionFrame>keyFrame2
			{
                actionFrame = 0
            }
actionFrame += value;