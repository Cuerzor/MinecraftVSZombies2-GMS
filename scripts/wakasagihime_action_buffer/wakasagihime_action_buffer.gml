var keyFrame1,keyFrame2,frame,steps,value = argument0;
            keyFrame1=0
            keyFrame2=0
            frame=0
            steps=0
            
            keyFrame1=0;keyFrame2=3
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle= lerp(image_a,0, ease_out(frame / steps))
                head_angle= lerp(head_a,10, ease_out(frame / steps))
                body_angle= lerp(body_a,10, ease_out(frame / steps))
                Rarm_angle= lerp(Rarm_a,80, ease_out(frame / steps))
                Larm_angle= lerp(Larm_a,80, ease_out(frame / steps))
                tail_angle= lerp(tail_a,15, ease_out(frame / steps))
                
                if is_skip_over(actionFrame,value,keyFrame2) wakasagihime_action_save()
            }
            
            keyFrame1=4;keyFrame2=33
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2{
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle= lerp(image_a,0, ease_in_and_out(frame / steps))
                head_angle= lerp(head_a,0, ease_in_and_out(frame / steps))
                body_angle= lerp(body_a,0, ease_in_and_out(frame / steps))
                Rarm_angle= lerp(Rarm_a,90, ease_in_and_out(frame / steps))
                Larm_angle= lerp(Larm_a,90, ease_in_and_out(frame / steps))
                tail_angle= lerp(tail_a,0, ease_in_and_out(frame / steps))
                
                if is_skip_over(actionFrame,value,keyFrame2) wakasagihime_action_save()
                
            }
            if actionFrame>keyFrame2 {
                action=0
                actionFrame=0
            }
	actionFrame += value;
