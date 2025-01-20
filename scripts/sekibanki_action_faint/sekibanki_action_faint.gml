var keyFrame1,keyFrame2,frame,steps,value = argument0;
            keyFrame1=0
            keyFrame2=0
            frame=0
            steps=0
            
            keyFrame1=0;keyFrame2=15
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle= lerp(image_a,0, ease_in(frame / steps))
                head_angle= lerp(head_a,0, ease_in(frame / steps))
                body_angle= lerp(body_a,0, ease_in(frame / steps))
                skirt_angle= lerp(skirt_a,0, ease_in(frame / steps))
                skirt_xscale= lerp(skirt_xsc,1, ease_in(frame / steps))
                skirt_yscale= lerp(skirt_ysc,1, ease_in(frame / steps))
                RUarm_angle= lerp(RUarm_a,0, ease_in(frame / steps))
                LUarm_angle= lerp(LUarm_a,0, ease_in(frame / steps))
                RLarm_angle= lerp(RLarm_a,0, ease_in(frame / steps))
                LLarm_angle= lerp(LLarm_a,0, ease_in(frame / steps))
                RUleg_angle= lerp(RUleg_a,0, ease_in(frame / steps))
                x-=-0.5/225*sqr(frame-15)+0.5
                RLleg_angle= lerp(RLleg_a,90, ease_in(frame / steps))
                LLleg_angle= lerp(LLleg_a,90, ease_in(frame / steps))
                LUleg_angle= lerp(LUleg_a,0, ease_in(frame / steps))
                Rfoot_angle= lerp(Rfoot_a,0, ease_in(frame / steps))
                Lfoot_angle= lerp(Lfoot_a,0, ease_in(frame / steps))

                if is_skip_over(actionFrame,value,keyFrame2) {
                    sekibanki_action_save()
                }
            }
            
            keyFrame1=15;keyFrame2=22
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                
                RUarm_angle= lerp(RUarm_a,-10, linear(frame / steps))
                LUarm_angle= lerp(LUarm_a,-10, linear(frame / steps))

                if is_skip_over(actionFrame,value,keyFrame2) {
                    sekibanki_action_save()
                }
            }
            
            keyFrame1=22;keyFrame2=30
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                RUarm_angle= lerp(RUarm_a,10, linear(frame / steps))
                LUarm_angle= lerp(LUarm_a,10, linear(frame / steps))

                if is_skip_over(actionFrame,value,keyFrame2) {
                    sekibanki_action_save()
                }
            }
            
            keyFrame1=15;keyFrame2=29
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                body_angle= lerp(body_a,20, linear(frame / steps))
                RLleg_angle= lerp(RLleg_a,70, linear(frame / steps))
                LLleg_angle= lerp(LLleg_a,70, linear(frame / steps))
                x-=-0.75/sqr(7.5)*sqr(frame-7.5)+0.75
                
                if is_skip_over(actionFrame,value,keyFrame2) {
                    sekibanki_action_save()
                }
            }
            
            keyFrame1=30;keyFrame2=45
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
            
                image_angle= lerp(image_a,0, ease_in(frame / steps))
                head_angle= lerp(head_a,0, ease_in(frame / steps))
                body_angle= lerp(body_a,90, ease_in(frame / steps))
                skirt_angle= lerp(skirt_a,0, ease_in(frame / steps))
                skirt_xscale= lerp(skirt_xsc,0.7, ease_in(frame / steps))
                skirt_yscale= lerp(skirt_ysc,1, ease_in(frame / steps))
                
                LUarm_angle= lerp(LUarm_a,-45, ease_in(frame / steps))
                RLarm_angle= lerp(RLarm_a,0, ease_in(frame / steps))
                LLarm_angle= lerp(LLarm_a,0, ease_in(frame / steps))
                
                RUleg_angle= lerp(RUleg_a,0, ease_in(frame / steps))
                x-=-3/sqr(7.5)*sqr(frame-7.5)+3
                RLleg_angle= lerp(RLleg_a,0, ease_in(frame / steps))
                LLleg_angle= lerp(LLleg_a,30, ease_in(frame / steps))
                LUleg_angle= lerp(LUleg_a,-30, ease_in(frame / steps))
                Rfoot_angle= lerp(Rfoot_a,30, ease_in(frame / steps))
                Lfoot_angle= lerp(Lfoot_a,30, ease_in(frame / steps))
                
               
                if is_skip_over(actionFrame,value,keyFrame2) sekibanki_action_save()
            }
            keyFrame1=30;keyFrame2=45
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
            
                RUarm_angle= lerp(RUarm_a,-220, ease_in(frame / steps))
                RcapeT_angle =  lerp(RUarm_a,-180, ease_in(frame / steps))
                RLleg_angle= lerp(RLleg_a,20, ease_in(frame / steps))
                LLleg_angle= lerp(LLleg_a,50, ease_in(frame / steps))
               
                if is_skip_over(actionFrame,value,keyFrame2) sekibanki_action_save()
            }
            
            keyFrame1=45;keyFrame2=55
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
            
                RUarm_angle= lerp(RUarm_a,-180, ease_in(frame / steps))
                RLleg_angle= lerp(RLleg_a,0, ease_in(frame / steps))
                LLleg_angle= lerp(LLleg_a,30, ease_in(frame / steps))
               
                if is_skip_over(actionFrame,value,keyFrame2) sekibanki_action_save()
            }
            
            
            if actionFrame>keyFrame2{
                actionFrame = keyFrame2
            }
	actionFrame += value;