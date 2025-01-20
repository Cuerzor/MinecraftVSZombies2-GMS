var keyFrame1,keyFrame2,frame,steps,value = argument0;
            keyFrame1=0
            keyFrame2=0
            frame=0
            steps=0
            
            
            keyFrame1=1;keyFrame2=5
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
				alternation= lerp(alternation_a,-7, ease_in_and_out(frame / steps))
                head_angle= lerp(head_a,-25, ease_in_and_out(frame / steps))
                body_angle= lerp(body_a,-55, ease_in_and_out(frame / steps))
                skirt_angle= lerp(skirt_a,0, ease_in_and_out(frame / steps))
                skirt_xscale= lerp(skirt_xsc,1, ease_in_and_out(frame / steps))
                skirt_yscale= lerp(skirt_ysc,1, ease_in_and_out(frame / steps))
                RUarm_angle= lerp(RUarm_a,-30, ease_in_and_out(frame / steps))
                LUarm_angle= lerp(LUarm_a,-150, ease_in_and_out(frame / steps))
                RLarm_angle= lerp(RLarm_a,0, ease_in_and_out(frame / steps))
                LLarm_angle= lerp(LLarm_a,0, ease_in_and_out(frame / steps))
                RUleg_angle= lerp(RUleg_a,-40, ease_in_and_out(frame / steps))
                RLleg_angle= lerp(RLleg_a,10, ease_in_and_out(frame / steps))
                LLleg_angle= lerp(LLleg_a,0, ease_in_and_out(frame / steps))
                LUleg_angle= lerp(LUleg_a,0, ease_in_and_out(frame / steps))

				

            }
            
            keyFrame1=6;keyFrame2=10
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                alternation= lerp(alternation_a,-7, ease_in_and_out(frame / steps))
                head_angle= lerp(head_a,0, ease_in_and_out(frame / steps))
                body_angle= lerp(body_a,30, ease_in_and_out(frame / steps))
                skirt_angle= lerp(skirt_a,0, ease_in_and_out(frame / steps))
                skirt_xscale= lerp(skirt_xsc,1, ease_in_and_out(frame / steps))
                skirt_yscale= lerp(skirt_ysc,1, ease_in_and_out(frame / steps))
                RUarm_angle= lerp(RUarm_a,-30, ease_in_and_out(frame / steps))
                LUarm_angle= lerp(LUarm_a,-60, ease_in_and_out(frame / steps))
                RLarm_angle= lerp(RLarm_a,0, ease_in_and_out(frame / steps))
                LLarm_angle= lerp(LLarm_a,0, ease_in_and_out(frame / steps))
                RUleg_angle= lerp(RUleg_a,-30, ease_in_and_out(frame / steps))
                RLleg_angle= lerp(RLleg_a,60, ease_in_and_out(frame / steps))
                LLleg_angle= lerp(LLleg_a,0, ease_in_and_out(frame / steps))
                LUleg_angle= lerp(LUleg_a,0, ease_in_and_out(frame / steps))


				
                if is_skip_over(actionFrame,value,keyFrame2) {
                    seija_action_save()
					
					with ReverseSatellite {
						behurt(1800,1,0,1)
					}
                }
            }
            keyFrame1=40;keyFrame2=70
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                alternation= lerp(alternation_a,-7, ease_in_and_out(frame / steps))
                head_angle= lerp(head_a,-25, ease_in_and_out(frame / steps))
                body_angle= lerp(body_a,-20, ease_in_and_out(frame / steps))
                skirt_angle= lerp(skirt_a,0, ease_in_and_out(frame / steps))
                skirt_xscale= lerp(skirt_xsc,1, ease_in_and_out(frame / steps))
                skirt_yscale= lerp(skirt_ysc,1, ease_in_and_out(frame / steps))
                RUarm_angle= lerp(RUarm_a,-45, ease_in_and_out(frame / steps))
                LUarm_angle= lerp(LUarm_a,-100, ease_in_and_out(frame / steps))
                RLarm_angle= lerp(RLarm_a,0, ease_in_and_out(frame / steps))
                LLarm_angle= lerp(LLarm_a,0, ease_in_and_out(frame / steps))
                RUleg_angle= lerp(RUleg_a,-30, ease_in_and_out(frame / steps))
                RLleg_angle= lerp(RLleg_a,60, ease_in_and_out(frame / steps))
                LLleg_angle= lerp(LLleg_a,0, ease_in_and_out(frame / steps))
                LUleg_angle= lerp(LUleg_a,0, ease_in_and_out(frame / steps))

                if is_skip_over(actionFrame,value,keyFrame2) {
                    seija_action_save()
                }
            }

            
            if actionFrame>keyFrame2{
                action = 0
            }
	actionFrame += value;