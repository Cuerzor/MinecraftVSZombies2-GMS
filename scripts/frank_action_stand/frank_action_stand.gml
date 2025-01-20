var keyFrame1,keyFrame2,frame,steps,value = argument0;
            keyFrame1=0
            keyFrame2=0
            frame=0
            steps=0
            
            keyFrame1=0;keyFrame2=30
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle=lerp(image_a,11.25, ease_out(frame / steps))
                head_angle=lerp(head_a,-4.5, ease_out(frame / steps))
                body_angle=lerp(body_a,0, ease_out(frame / steps))
                RUarm_angle=lerp(RUarm_a,70.75, ease_out(frame / steps))
                LUarm_angle=lerp(LUarm_a,70.75, ease_out(frame / steps))
                RLarm_angle=lerp(RLarm_a,-10, ease_out(frame / steps))
                LLarm_angle=lerp(LLarm_a,-10, ease_out(frame / steps))
                RUleg_angle=lerp(RUleg_a,0, ease_out(frame / steps))
                RLleg_angle=lerp(RLleg_a,0, ease_out(frame / steps))
                LLleg_angle=lerp(LLleg_a,0, ease_out(frame / steps))
                LUleg_angle=lerp(LUleg_a,0, ease_out(frame / steps))
                legheight=lerp(legheight_a,91, ease_out(frame / steps))
                
                if is_skip_over(actionFrame,value,keyFrame2) frank_action_save()
            }
            
            keyFrame1=30;keyFrame2=60
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2{
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle=lerp(image_a,-11.25, ease_in(frame / steps))
                head_angle=lerp(head_a,4.5, ease_in(frame / steps))
                body_angle=lerp(body_a,0, ease_in(frame / steps))
                RUarm_angle=lerp(RUarm_a,109.25, ease_in(frame / steps))
                LUarm_angle=lerp(LUarm_a,109.25, ease_in(frame / steps))
                RLarm_angle=lerp(RLarm_a,-10, ease_in(frame / steps))
                LLarm_angle=lerp(LLarm_a,-10, ease_in(frame / steps))
                RUleg_angle=lerp(RUleg_a,0, ease_in(frame / steps))
                RLleg_angle=lerp(RLleg_a,0, ease_in(frame / steps))
                LLleg_angle=lerp(LLleg_a,0, ease_in(frame / steps))
                LUleg_angle=lerp(LUleg_a,0, ease_in(frame / steps))
                legheight=lerp(legheight_a,91, ease_in(frame / steps))
                
                if is_skip_over(actionFrame,value,keyFrame2) frank_action_save()
                
            }
            if actionFrame>keyFrame2 actionFrame=0
	actionFrame+= value
