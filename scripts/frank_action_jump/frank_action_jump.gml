var keyFrame1,keyFrame2,frame,steps,value = argument0;
            keyFrame1=0
            keyFrame2=0
            frame=0
            steps=0

            keyFrame1=0;keyFrame2=15
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle= lerp(image_a,0, ease_in_and_out(frame / steps))
                head_angle= lerp(head_a,22.5, ease_in_and_out(frame / steps))
                body_angle= lerp(body_a,45, ease_in_and_out(frame / steps))
                
                RUarm_angle= lerp(RUarm_a,135, ease_in_and_out(frame / steps))
                RLarm_angle= lerp(RLarm_a,-22.5, ease_in_and_out(frame / steps))
                
                LUarm_angle= lerp(LUarm_a,60, ease_in_and_out(frame / steps))
                LLarm_angle= lerp(LLarm_a,-90, ease_in_and_out(frame / steps))
                
                RUleg_angle= lerp(RUleg_a,-45, ease_in_and_out(frame / steps))
                RLleg_angle= lerp(RLleg_a,90, ease_in_and_out(frame / steps))
                
                LUleg_angle= lerp(LUleg_a,-60, ease_in_and_out(frame / steps))
                LLleg_angle= lerp(LLleg_a,60, ease_in_and_out(frame / steps))
                legheight= lerp(legheight_a,70, ease_in_and_out(frame / steps))
                
                if is_skip_over(actionFrame,value,keyFrame2) frank_action_save()
            }
            
            keyFrame1=15;keyFrame2=30
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle= lerp(image_a,0, ease_in_and_out(frame / steps))
                head_angle= lerp(head_a,-22.5, ease_in_and_out(frame / steps))
                body_angle= lerp(body_a,-45, ease_in_and_out(frame / steps))
                
                RUarm_angle= lerp(RUarm_a,-75, ease_in_and_out(frame / steps))
                RLarm_angle= lerp(RLarm_a,-22.5, ease_in_and_out(frame / steps))
                
                LUarm_angle= lerp(LUarm_a,45, ease_in_and_out(frame / steps))
                LLarm_angle= lerp(LLarm_a,0, ease_in_and_out(frame / steps))
                
                RUleg_angle= lerp(RUleg_a,-45, ease_in_and_out(frame / steps))
                RLleg_angle= lerp(RLleg_a,90, ease_in_and_out(frame / steps))
                LUleg_angle= lerp(LUleg_a,-22.5, ease_in_and_out(frame / steps))
                LLleg_angle= lerp(LLleg_a,0, ease_in_and_out(frame / steps))
                legheight= lerp(legheight_a,91, ease_in_and_out(frame / steps))
                
                
				
				if is_skip_over(actionFrame,value,23){
					var jump_x,jump_g,rm;
					jump_x=x
					jump_g=z
					rm=-4
					do{
						rm=instance_find(Room,irandom(instance_number(Room)-1))
						if rm.x<580 or (x>rm.x and x<=rm.x+80) or rm.type!=0 rm=-4
					}until rm!=-4
                
					with rm{
						jump_x=x+64
						jump_g=z-3
					}
					var maxJumptime,a,b,c;
					a=-156.8
					b=400
					c=-height
					maxJumptime=ceil((-b-sqrt(sqr(b)-4*a*c))/(2*a)*10)
                
					zspeed=(jump_g-z)/maxJumptime
					xspeed=(jump_x-x)/maxJumptime
					inAir=1
                
				}
				
				if is_skip_over(actionFrame,value,keyFrame2) {
					frank_action_save()
					jumping=1
				}
            }
            
            
            
            keyFrame1=31;keyFrame2=34
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle= lerp(image_a,0, linear(frame / steps))
                head_angle= lerp(head_a,22.5, linear(frame / steps))
                body_angle= lerp(body_a,75, linear(frame / steps))
                
                RUarm_angle= lerp(RUarm_a,-22.5, linear(frame / steps))
                RLarm_angle= lerp(RLarm_a,-22.5, linear(frame / steps))
                LUarm_angle= lerp(LUarm_a,67.5, linear(frame / steps))
                LLarm_angle= lerp(LLarm_a,-90, linear(frame / steps))
                
                RUleg_angle= lerp(RUleg_a,-60, linear(frame / steps))
                LUleg_angle= lerp(LUleg_a,0, linear(frame / steps))
                RLleg_angle= lerp(RLleg_a,60, linear(frame / steps))
                LLleg_angle= lerp(LLleg_a,90, linear(frame / steps))
                legheight= lerp(legheight_a,70, linear(frame / steps))
                
                if is_skip_over(actionFrame,value,keyFrame2) frank_action_save()
            }
            
            keyFrame1=54;keyFrame2=84
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle= lerp(image_a,0, ease_in(frame / steps))
                head_angle= lerp(head_a,0, ease_in(frame / steps))
                body_angle= lerp(body_a,0, ease_in(frame / steps))
                RUarm_angle= lerp(RUarm_a,90, ease_in(frame / steps))
                LUarm_angle= lerp(LUarm_a,90, ease_in(frame / steps))
                RLarm_angle= lerp(RLarm_a,0, ease_in(frame / steps))
                LLarm_angle= lerp(LLarm_a,0, ease_in(frame / steps))
                RUleg_angle= lerp(RUleg_a,0, ease_in(frame / steps))
                RLleg_angle= lerp(RLleg_a,0, ease_in(frame / steps))
                LLleg_angle= lerp(LLleg_a,0, ease_in(frame / steps))
                LUleg_angle= lerp(LUleg_a,0, ease_in(frame / steps))
                legheight= lerp(legheight_a,91, ease_in(frame / steps))
                
                if is_skip_over(actionFrame,value,keyFrame2) frank_action_save()
            }
            
            if actionFrame>keyFrame2 action=0
		actionFrame += value