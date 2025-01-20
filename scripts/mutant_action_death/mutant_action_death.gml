var keyFrame1,keyFrame2,frame,steps,value = argument0;

            keyFrame1=0
            keyFrame2=0
            frame=0
            steps=0
            
            keyFrame1=0;keyFrame2=3
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
            
                image_angle=lerp(image_a,0, ease_out(frame / steps))
                head_angle=lerp(head_a,0, ease_out(frame / steps))
                body_angle=lerp(body_a,0, ease_out(frame / steps))
                RUarm_angle=lerp(RUarm_a,0, ease_out(frame / steps))
                LUarm_angle=lerp(LUarm_a,0, ease_out(frame / steps))
                RLarm_angle=lerp(RLarm_a,0, ease_out(frame / steps))
                LLarm_angle=lerp(LLarm_a,0, ease_out(frame / steps))
                RUleg_angle=lerp(RUleg_a,0, ease_out(frame / steps))
                RLleg_angle=lerp(RLleg_a,0, ease_out(frame / steps))
                LUleg_angle=lerp(LUleg_a,0, ease_out(frame / steps))
                LLleg_angle=lerp(LLleg_a,0, ease_out(frame / steps))
                hammer_angle=lerp(hammer_a,0, ease_out(frame / steps))
                leg_height=lerp(legh,58, ease_out(frame / steps))
                
                if is_skip_over(actionFrame,value,keyFrame2) {
                    mutant_action_save()
                    handing_hammer = 0
                }
            }
            
            
            keyFrame1=4;keyFrame2=18
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
            
                image_angle=lerp(image_a,-30, ease_in_and_out(frame / steps))
                head_angle=lerp(head_a,0, ease_in_and_out(frame / steps))
                body_angle=lerp(body_a,0, ease_in_and_out(frame / steps))
                RUleg_angle=lerp(RUleg_a,0, ease_in_and_out(frame / steps))
                RLleg_angle=lerp(RLleg_a,0, ease_in_and_out(frame / steps))
                LUleg_angle=lerp(LUleg_a,0, ease_in_and_out(frame / steps))
                LLleg_angle=lerp(LLleg_a,0, ease_in_and_out(frame / steps))
                hammer_angle=lerp(hammer_a,0, ease_in_and_out(frame / steps))
                leg_height=lerp(legh,58, ease_in_and_out(frame / steps))
                
               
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
            
            
            
            
            
            keyFrame1=18;keyFrame2=53
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
            
                image_angle=lerp(image_a,30, ease_in_and_out(frame / steps))
                head_angle=lerp(head_a,0, ease_in_and_out(frame / steps))
                body_angle=lerp(body_a,0, ease_in_and_out(frame / steps))
                RUleg_angle=lerp(RUleg_a,0, ease_in_and_out(frame / steps))
                RLleg_angle=lerp(RLleg_a,0, ease_in_and_out(frame / steps))
                LUleg_angle=lerp(LUleg_a,0, ease_in_and_out(frame / steps))
                LLleg_angle=lerp(LLleg_a,0, ease_in_and_out(frame / steps))
                hammer_angle=lerp(hammer_a,0, ease_in_and_out(frame / steps))
                leg_height=lerp(legh,58, ease_in_and_out(frame / steps));
                
               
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
            
            
            
            keyFrame1=54;keyFrame2=93
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
            
                image_angle=lerp(image_a,-30, ease_in_and_out(frame / steps))
                head_angle=lerp(head_a,0, ease_in_and_out(frame / steps))
                body_angle=lerp(body_a,0, ease_in_and_out(frame / steps))
                RUleg_angle=lerp(RUleg_a,0, ease_in_and_out(frame / steps))
                RLleg_angle=lerp(RLleg_a,0, ease_in_and_out(frame / steps))
                LUleg_angle=lerp(LUleg_a,0, ease_in_and_out(frame / steps))
                LLleg_angle=lerp(LLleg_a,0, ease_in_and_out(frame / steps))
                hammer_angle=lerp(hammer_a,0, ease_in_and_out(frame / steps))
                leg_height=lerp(legh,58, ease_in_and_out(frame / steps))
                
               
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
            
            
            keyFrame1=94;keyFrame2=123
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
            
                image_angle = lerp(image_a,90, ease_in(frame / steps))
                head_angle = lerp(head_a,-45, ease_in(frame / steps))
                body_angle = lerp(body_a,0, ease_in(frame / steps))
                RUarm_angle = lerp(RUarm_a,0, ease_in(frame / steps))
                LUarm_angle = lerp(LUarm_a,-60, ease_in(frame / steps))
                RLarm_angle = lerp(RLarm_a,0, ease_in(frame / steps))
                LLarm_angle = lerp(LLarm_a,0, ease_in(frame / steps))
                RUleg_angle = lerp(RUleg_a,0, ease_in(frame / steps))
                RLleg_angle = lerp(RLleg_a,0, ease_in(frame / steps))
                LUleg_angle = lerp(LUleg_a,-30, ease_in(frame / steps))
                LLleg_angle = lerp(LLleg_a,30, ease_in(frame / steps))
                hammer_angle = lerp(hammer_a,0, ease_in(frame / steps))
                leg_height = lerp(legh,58, ease_in(frame / steps))
                y_offset = lerp(0,-30, ease_in(frame / steps))
                
               
                if is_skip_over(actionFrame,value,keyFrame2) {
                    audio_play_sound(sndThump,10,0)
                    Camera.shake = 15
                    mutant_action_save()
                }
            }
            keyFrame1=124;keyFrame2=133
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
            
                
                image_angle = lerp(image_a,85,ease_out(frame / steps))
                head_angle = lerp(head_a,-60,ease_out(frame / steps))
                body_angle = lerp(body_a,5,ease_out(frame / steps))
                RUarm_angle = lerp(RUarm_a,0,ease_in(frame / steps))
                LUarm_angle = lerp(LUarm_a,-50,ease_in(frame / steps))
                RLarm_angle = lerp(RLarm_a,0,ease_in(frame / steps))
                LLarm_angle = lerp(LLarm_a,0,ease_in(frame / steps))
                RUleg_angle = lerp(RUleg_a,0,ease_in(frame / steps))
                RLleg_angle = lerp(RLleg_a,0,ease_in(frame / steps))
                LUleg_angle = lerp(LUleg_a,-30,ease_in(frame / steps))
                LLleg_angle = lerp(LLleg_a,30,ease_in(frame / steps))
                hammer_angle = lerp(hammer_a,0,ease_in(frame / steps))
                leg_height = lerp(legh,58,ease_in(frame / steps))
                y_offset = lerp(-30,-30,ease_in(frame / steps))
                
               
                if is_skip_over(actionFrame,value,keyFrame2) mutant_action_save()
            }
            keyFrame1=134;keyFrame2=138
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
            
                image_angle=lerp(image_a,90, ease_in(frame / steps))
                head_angle=lerp(head_a,-45, ease_in(frame / steps))
                body_angle=lerp(body_a,0, ease_in(frame / steps))
                RUarm_angle=lerp(RUarm_a,0, ease_in(frame / steps))
                LUarm_angle=lerp(LUarm_a,-60, ease_in(frame / steps))
                RLarm_angle=lerp(RLarm_a,0, ease_in(frame / steps))
                LLarm_angle=lerp(LLarm_a,0, ease_in(frame / steps))
                RUleg_angle=lerp(RUleg_a,0, ease_in(frame / steps))
                RLleg_angle=lerp(RLleg_a,0, ease_in(frame / steps))
                LUleg_angle=lerp(LUleg_a,-30, ease_in(frame / steps))
                LLleg_angle=lerp(LLleg_a,30, ease_in(frame / steps))
                hammer_angle=lerp(hammer_a,0, ease_in(frame / steps))
                leg_height=lerp(legh,58, ease_in(frame / steps))
                y_offset = lerp(-30,-30, ease_in(frame / steps))
                
               
                if is_skip_over(actionFrame,value,keyFrame2) {
                    mutant_action_save()
                }
            }
            
            keyFrame1=4;keyFrame2=32
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
            
                RUarm_angle=lerp(RUarm_a,30,ease_in_and_out(frame / steps))
                LUarm_angle=lerp(LUarm_a,30,ease_in_and_out(frame / steps))
                RLarm_angle=lerp(RLarm_a,0,ease_in_and_out(frame / steps))
                LLarm_angle=lerp(LLarm_a,0,ease_in_and_out(frame / steps))

                if is_skip_over(actionFrame,value,keyFrame2) {
                    RUarm_a=RUarm_angle
                    LUarm_a=LUarm_angle
                    RLarm_a=RLarm_angle
                    LLarm_a=LLarm_angle
                }
            }
            
            keyFrame1=33;keyFrame2=77
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
            
                RUarm_angle=lerp(RUarm_a,-30,ease_in_and_out(frame / steps))
                LUarm_angle=lerp(LUarm_a,-30,ease_in_and_out(frame / steps))
                RLarm_angle=lerp(RLarm_a,0,ease_in_and_out(frame / steps))
                LLarm_angle=lerp(LLarm_a,0,ease_in_and_out(frame / steps))

                if is_skip_over(actionFrame,value,keyFrame2) {
                    RUarm_a=RUarm_angle
                    LUarm_a=LUarm_angle
                    RLarm_a=RLarm_angle
                    LLarm_a=LLarm_angle
                }
            }
            
            keyFrame1=78;keyFrame2=93
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
            
                RUarm_angle=lerp(RUarm_a,30,ease_in_and_out(frame / steps))
                LUarm_angle=lerp(LUarm_a,30,ease_in_and_out(frame / steps))
                RLarm_angle=lerp(RLarm_a,0,ease_in_and_out(frame / steps))
                LLarm_angle=lerp(LLarm_a,0,ease_in_and_out(frame / steps))

                if is_skip_over(actionFrame,value,keyFrame2) {
                    RUarm_a=RUarm_angle
                    LUarm_a=LUarm_angle
                    RLarm_a=RLarm_angle
                    LLarm_a=LLarm_angle
                }
            }
            
            
            
            keyFrame1=139;keyFrame2=178
            
            //if actionFrame > 93 shadow_x = x-100
			if is_skip_over(actionFrame,value,163) death_timer = 1
			
			            
            if actionFrame>keyFrame2{
                is_skip_over(actionFrame,value,keyFrame2)
            }
actionFrame += value