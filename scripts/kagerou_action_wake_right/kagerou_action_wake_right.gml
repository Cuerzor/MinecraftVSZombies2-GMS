var keyFrame1,keyFrame2,frame,steps,value = argument0;
            keyFrame1=0
            keyFrame2=0
            frame=0
            steps=0
			
			keyFrame1=30;keyFrame2=60
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle=lerp(image_a,-90, ease_in_and_out(frame / steps))
                head_angle=lerp(head_a,10, ease_in_and_out(frame / steps))
                body_angle=lerp(body_a,0, ease_in_and_out(frame / steps))
                skirt_angle=lerp(skirt_a,0, ease_in_and_out(frame / steps))
                skirt_xscale=lerp(skirt_xsc,0.5, ease_in_and_out(frame / steps))
                skirt_yscale=lerp(skirt_ysc,1, ease_in_and_out(frame / steps))
				RUarm_angle=lerp(RUarm_a,0, ease_in_and_out(frame / steps))
                LUarm_angle=lerp(LUarm_a,0, ease_in_and_out(frame / steps))
                RLarm_angle=lerp(RLarm_a,0, ease_in_and_out(frame / steps))
                LLarm_angle=lerp(LLarm_a,0, ease_in_and_out(frame / steps))
				leg_height=lerp(leg_height_a,44, ease_in_and_out(frame / steps))

                if is_skip_over(actionFrame,value,keyFrame2) {
                    kagerou_action_save()
                }
            }
            
            keyFrame1=61;keyFrame2=90
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle=lerp(image_a,-90, ease_in(frame / steps))
                head_angle=lerp(head_a,0, ease_in(frame / steps))
                body_angle=lerp(body_a,50, ease_in(frame / steps))
                skirt_angle=lerp(skirt_a,-50, ease_in(frame / steps))
                skirt_xscale=lerp(skirt_xsc,0.5, ease_in(frame / steps))
                skirt_yscale=lerp(skirt_ysc,1, ease_in(frame / steps))
				RUarm_angle=lerp(RUarm_a,40, ease_in(frame / steps))
                LUarm_angle=lerp(LUarm_a,40, ease_in(frame / steps))
                RLarm_angle=lerp(RLarm_a,-90, ease_in(frame / steps))
                LLarm_angle=lerp(LLarm_a,-90, ease_in(frame / steps))
				leg_height=lerp(leg_height_a,44, ease_in(frame / steps))

                if is_skip_over(actionFrame,value,keyFrame2) {
                    kagerou_action_save()
                }
            }
			
			keyFrame1=91;keyFrame2=105
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle=lerp(image_a,-90, ease_out(frame / steps))
                head_angle=lerp(head_a,0, ease_out(frame / steps))
                body_angle=lerp(body_a,45, ease_out(frame / steps))
                skirt_angle=lerp(skirt_a,-45, ease_out(frame / steps))
                skirt_xscale=lerp(skirt_xsc,0.5, ease_out(frame / steps))
                skirt_yscale=lerp(skirt_ysc,1, ease_out(frame / steps))
				RUarm_angle=lerp(RUarm_a,45, ease_out(frame / steps))
                LUarm_angle=lerp(LUarm_a,45, ease_out(frame / steps))
                RLarm_angle=lerp(RLarm_a,-90, ease_out(frame / steps))
                LLarm_angle=lerp(LLarm_a,-90, ease_out(frame / steps))
				leg_height=lerp(leg_height_a,44, ease_out(frame / steps))

                if is_skip_over(actionFrame,value,keyFrame2) {
                    kagerou_action_save()
                }
            }
			
			if is_skip_over(actionFrame,value,135) {
                character_create(9,2,1)
            }
	actionFrame += value;