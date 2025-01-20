var keyFrame1,keyFrame2,frame,steps,value = argument0;
            keyFrame1=0
            keyFrame2=0
            frame=0
            steps=0
            
            keyFrame1=0;keyFrame2=3
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle= lerp(image_a,0, linear(frame / steps))
                head_angle= lerp(head_a,0, linear(frame / steps))
                body_angle= lerp(body_a,70, linear(frame / steps))
                skirt_angle= lerp(skirt_a,-80, linear(frame / steps))
                skirt_xscale= lerp(skirt_xsc,1, linear(frame / steps))
                skirt_yscale= lerp(skirt_ysc,0.7, linear(frame / steps))
                RUarm_angle= lerp(RUarm_a,-70, linear(frame / steps))
                LUarm_angle= lerp(LUarm_a,0, linear(frame / steps))
                RLarm_angle= lerp(RLarm_a,0, linear(frame / steps))
                LLarm_angle= lerp(LLarm_a,0, linear(frame / steps))
                RUleg_angle= lerp(RUleg_a,-160, linear(frame / steps))
                RLleg_angle= lerp(RLleg_a,90, linear(frame / steps))
                LUleg_angle= lerp(LUleg_a,-70, linear(frame / steps))
                LLleg_angle= lerp(LLleg_a,90, linear(frame / steps))
                Rfoot_angle= lerp(Rfoot_a,0, linear(frame / steps))
                Lfoot_angle= lerp(Lfoot_a,0, linear(frame / steps))
                
                if is_skip_over(actionFrame,value,1){
                    have_head = 0
                    with instance_create_depth(head_x,head_y-24,depth,SekibankiHead){
                        position_init(other.z,other.y-other.head_y)
                        shadow_init(0.5,0.5,1,other.x,other.ground)
                        image_angle = other.head_angle
                    }
                }
                if is_skip_over(actionFrame,value,keyFrame2) {
                    sekibanki_action_save()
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
                RUarm_angle= lerp(RUarm_a,0, ease_in_and_out(frame / steps))
                LUarm_angle= lerp(LUarm_a,90, ease_in_and_out(frame / steps))
                RLarm_angle= lerp(RLarm_a,0, ease_in_and_out(frame / steps))
                LLarm_angle= lerp(LLarm_a,0, ease_in_and_out(frame / steps))
                RUleg_angle= lerp(RUleg_a,0, ease_in_and_out(frame / steps))
                x-=-0.5/225*sqr(frame-15)+0.5
                RLleg_angle= lerp(RLleg_a,0, ease_in_and_out(frame / steps))
                LLleg_angle= lerp(LLleg_a,0, ease_in_and_out(frame / steps))
                LUleg_angle= lerp(LUleg_a,0, ease_in_and_out(frame / steps))
                Rfoot_angle= lerp(Rfoot_a,0, ease_in_and_out(frame / steps))
                Lfoot_angle= lerp(Lfoot_a,0, ease_in_and_out(frame / steps))
                
               
                if is_skip_over(actionFrame,value,keyFrame2) sekibanki_action_save()
            }
             keyFrame1=60;keyFrame2=70
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
            
                RLleg_angle= lerp(RLleg_a,30,ease_in_and_out(frame / steps))
               
                if is_skip_over(actionFrame,value,keyFrame2) sekibanki_action_save()
            }
            
            if actionFrame>keyFrame2{
                actionFrame = keyFrame2
            }
	actionFrame+=value;
