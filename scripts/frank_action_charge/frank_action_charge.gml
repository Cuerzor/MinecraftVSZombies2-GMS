var keyFrame1,keyFrame2,frame,steps,value = argument0;
            keyFrame1=0
            keyFrame2=0
            frame=0
            steps=0
            
            keyFrame1=0;keyFrame2=7
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle=lerp(image_a,0,ease_in(frame /  steps))
                head_angle=lerp(head_a,0,ease_in(frame /  steps))
                body_angle=lerp(body_a,0,ease_in(frame /  steps))
                RUarm_angle=lerp(RUarm_a,0,ease_in(frame /  steps))
                LUarm_angle=lerp(LUarm_a,0,ease_in(frame /  steps))
                RLarm_angle=lerp(RLarm_a,0,ease_in(frame /  steps))
                LLarm_angle=lerp(LLarm_a,0,ease_in(frame /  steps))
                RUleg_angle=lerp(RUleg_a,0,ease_in(frame /  steps))
                RLleg_angle=lerp(RLleg_a,0,ease_in(frame /  steps))
                LLleg_angle=lerp(LLleg_a,0,ease_in(frame /  steps))
                LUleg_angle=lerp(LUleg_a,0,ease_in(frame /  steps))
                legheight=lerp(legheight_a,91,ease_in(frame /  steps))
                
                if is_skip_over(actionFrame,value,keyFrame2) frank_action_save()
            }
            
            if actionFrame=22 discharging=1
            
            keyFrame2=37
            /*keyFrame1=30;keyFrame2=37
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle=lerp(image_a,0,ease_in(frame /  steps))
                head_angle=lerp(head_a,0,ease_in(frame /  steps))
                body_angle=lerp(body_a,0,ease_in(frame /  steps))
                RUarm_angle=lerp(RUarm_a,90,ease_in(frame /  steps))
                LUarm_angle=lerp(LUarm_a,90,ease_in(frame /  steps))
                RLarm_angle=lerp(RLarm_a,0,ease_in(frame /  steps))
                LLarm_angle=lerp(LLarm_a,0,ease_in(frame /  steps))
                RUleg_angle=lerp(RUleg_a,0,ease_in(frame /  steps))
                RLleg_angle=lerp(RLleg_a,0,ease_in(frame /  steps))
                LLleg_angle=lerp(LLleg_a,0,ease_in(frame /  steps))
                LUleg_angle=lerp(LUleg_a,0,ease_in(frame /  steps))
                legheight=lerp(legheight_a,91,ease_in(frame /  steps))
                
                if is_skip_over(actionFrame,value,keyFrame2) frank_action_save()
            }*/
            
            if actionFrame>keyFrame2 {
                action=0
                actionFrame=0
            }
			actionFrame += value
            
