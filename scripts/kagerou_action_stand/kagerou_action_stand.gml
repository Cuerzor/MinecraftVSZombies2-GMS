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
                head_angle= lerp(head_a,0, ease_in_and_out(frame / steps))
                body_angle= lerp(body_a,0, ease_in_and_out(frame / steps))
                skirt_angle= lerp(skirt_a,0, ease_in_and_out(frame / steps))
                skirt_xscale= lerp(skirt_xsc,0.95, ease_in_and_out(frame / steps))
                skirt_yscale= lerp(skirt_ysc,1.05, ease_in_and_out(frame / steps))
                RUarm_angle= lerp(RUarm_a,-5, ease_in_and_out(frame / steps))
                LUarm_angle= lerp(LUarm_a,5, ease_in_and_out(frame / steps))
                RLarm_angle= lerp(RLarm_a,-15, ease_in_and_out(frame / steps))
                LLarm_angle= lerp(LLarm_a,-15, ease_in_and_out(frame / steps))
				leg_height= lerp(leg_height_a,46, ease_in_and_out(frame / steps))

                if is_skip_over(actionFrame,value,keyFrame2) {
                    kagerou_action_save()
                }
            }
			keyFrame1=30;keyFrame2=60
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle= lerp(image_a,0, ease_in_and_out(frame / steps))
                head_angle= lerp(head_a,0, ease_in_and_out(frame / steps))
                body_angle= lerp(body_a,0, ease_in_and_out(frame / steps))
                skirt_angle= lerp(skirt_a,0, ease_in_and_out(frame / steps))
                skirt_xscale= lerp(skirt_xsc,1, ease_in_and_out(frame / steps))
                skirt_yscale= lerp(skirt_ysc,1, ease_in_and_out(frame / steps))
                RUarm_angle= lerp(RUarm_a,-15, ease_in_and_out(frame / steps))
                LUarm_angle= lerp(LUarm_a,15, ease_in_and_out(frame / steps))
                RLarm_angle= lerp(RLarm_a,-15, ease_in_and_out(frame / steps))
                LLarm_angle= lerp(LLarm_a,-15, ease_in_and_out(frame / steps))
				leg_height= lerp(leg_height_a,44, ease_in_and_out(frame / steps))

                if is_skip_over(actionFrame,value,keyFrame2) {
                    kagerou_action_save()
                }
            }
            if actionFrame>keyFrame2{
                actionFrame = 0
            }
	actionFrame+=value;
