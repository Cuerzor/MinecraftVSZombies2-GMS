var keyFrame1,keyFrame2,frame,steps,value = argument0;
            keyFrame1=0
            keyFrame2=0
            frame=0
            steps=0
            
            keyFrame1=0;keyFrame2=30
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle= lerp(image_a,0, ease_in_and_out(frame / steps))
                head_angle= lerp(head_a,-10, ease_in_and_out(frame / steps))
                body_angle= lerp(body_a,10, ease_in_and_out(frame / steps))
                Rarm_angle= lerp(Rarm_a,80, ease_in_and_out(frame / steps))
                Larm_angle= lerp(Larm_a,80, ease_in_and_out(frame / steps))
                tail_angle= lerp(tail_a,30, ease_in_and_out(frame / steps))
                
                if is_skip_over(actionFrame,value,keyFrame2) wakasagihime_action_save()
            }
            
            keyFrame1=31;keyFrame2=60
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
            if actionFrame>keyFrame2 actionFrame=0
    actionFrame += value;
