var keyFrame1,keyFrame2,frame,steps,value = argument0;
            keyFrame1=0
            keyFrame2=0
            frame=0
            steps=0
            
            keyFrame1=0;keyFrame2=10
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle= lerp(image_a,90, ease_in(frame / steps))
                head_angle= lerp(head_a,0, ease_in(frame / steps))
                body_angle= lerp(body_a,0, ease_in(frame / steps))
                skirt_angle= lerp(skirt_a,0, ease_in(frame / steps))
                skirt_xscale= lerp(skirt_xsc,0.5, ease_in(frame / steps))
                skirt_yscale= lerp(skirt_ysc,1, ease_in(frame / steps))
                RLarm_angle= lerp(RLarm_a,0, ease_in(frame / steps))
                LLarm_angle= lerp(LLarm_a,0, ease_in(frame / steps))
				leg_height= lerp(leg_height_a,44, ease_in(frame / steps))

                if is_skip_over(actionFrame,value,keyFrame2) {
                    image_a=image_angle
					head_a=head_angle
					body_a=body_angle
					skirt_a=skirt_angle
					skirt_xsc=skirt_xscale
					skirt_ysc=skirt_yscale

					RLarm_a=RLarm_angle
					LLarm_a=LLarm_angle
					leg_height_a = leg_height
                }
            }
			
			keyFrame1=0;keyFrame2=20
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                RUarm_angle= lerp(RUarm_a,0, ease_in(frame / steps))
                LUarm_angle= lerp(LUarm_a,-45, ease_in(frame / steps));

                if is_skip_over(actionFrame,value,keyFrame2) {
                    RUarm_a=RUarm_angle
					LUarm_a=LUarm_angle
                }
            }
					
					
			
            if actionFrame>keyFrame2{
                actionFrame = keyFrame2
            }
	actionFrame+= value;