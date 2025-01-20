var keyFrame1,keyFrame2,frame,steps,value = argument0;
            keyFrame1=0
            keyFrame2=0
            frame=0
            steps=0
            
            keyFrame1=0;keyFrame2=10
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle=lerp(image_a,0, ease_out(frame / steps))
                head_angle=lerp(head_a,-10, ease_out(frame / steps))
                body_angle=lerp(body_a,-10, ease_out(frame / steps))
                Rarm_angle=lerp(Rarm_a,80, ease_out(frame / steps))
                Larm_angle=lerp(Larm_a,80, ease_out(frame / steps))
                tail_angle=lerp(tail_a,-15, ease_out(frame / steps))
                
                if is_skip_over(actionFrame,value,keyFrame2) wakasagihime_action_save()
            }
            
            keyFrame1=11;keyFrame2=20
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2{
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle= lerp(image_a,0, ease_in(frame / steps))
                head_angle= lerp(head_a,0, ease_in(frame / steps))
                body_angle= lerp(body_a,65, ease_in(frame / steps))
                Rarm_angle= lerp(Rarm_a,-60, ease_in(frame / steps))
                Larm_angle= lerp(Larm_a,-60, ease_in(frame / steps))
                tail_angle= lerp(tail_a,0, ease_in(frame / steps))
                
                if is_skip_over(actionFrame,value,keyFrame2) wakasagihime_action_save()
            }
            keyFrame1=21;keyFrame2=23
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2{
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle= lerp(image_a,0, ease_in(frame / steps))
                head_angle= lerp(head_a,0, ease_in(frame / steps))
                body_angle= lerp(body_a,60, ease_in(frame / steps))
                Rarm_angle= lerp(Rarm_a,-70, ease_in(frame / steps))
                Larm_angle= lerp(Larm_a,-70, ease_in(frame / steps))
                tail_angle= lerp(tail_a,0, ease_in(frame / steps))
                
                if is_skip_over(actionFrame,value,keyFrame2) wakasagihime_action_save()
            }
            keyFrame1=24;keyFrame2=30
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2{
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle= lerp(image_a,0, ease_in(frame / steps))
                head_angle= lerp(head_a,0, ease_in(frame / steps))
                body_angle= lerp(body_a,65, ease_in(frame / steps))
                Rarm_angle= lerp(Rarm_a,-60, ease_in(frame / steps))
                Larm_angle= lerp(Larm_a,-60, ease_in(frame / steps))
                tail_angle= lerp(tail_a,0, ease_in(frame / steps))
                
                if is_skip_over(actionFrame,value,keyFrame2) wakasagihime_action_save()
            }
	actionFrame += value;