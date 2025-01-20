var keyFrame1,keyFrame2,frame,steps,value = argument0;
            keyFrame1=0
            keyFrame2=0
            frame=0
            steps=0

            keyFrame1=0;keyFrame2=7
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle= lerp(image_a,-11.25, ease_in(frame / steps))
                head_angle= lerp(head_a,-22.5, ease_in(frame / steps))
                body_angle= lerp(body_a,0, ease_in(frame / steps))
                RUarm_angle= lerp(RUarm_a,-78.75, ease_in(frame / steps))
                LUarm_angle= lerp(LUarm_a,90, ease_in(frame / steps))
                RLarm_angle= lerp(RLarm_a,0, ease_in(frame / steps))
                LLarm_angle= lerp(LLarm_a,0, ease_in(frame / steps))
                RUleg_angle= lerp(RUleg_a,0, ease_in(frame / steps))
                RLleg_angle= lerp(RLleg_a,0, ease_in(frame / steps))
                LLleg_angle= lerp(LLleg_a,0, ease_in(frame / steps))
                LUleg_angle= lerp(LUleg_a,0, ease_in(frame / steps))
                legheight= lerp(legheight_a,91, ease_in(frame / steps))
                
                RLarm_sprite=sprFrankLowerArm2
                
                if is_skip_over(actionFrame,value,keyFrame2) frank_action_save()
            }
            
            keyFrame1=22;keyFrame2=30
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle= lerp(image_a,-30, ease_in_and_out(frame /  steps))
                head_angle= lerp(head_a,4.5, ease_in_and_out(frame /  steps))
                body_angle= lerp(body_a,0, ease_in_and_out(frame /  steps))
                RUarm_angle= lerp(RUarm_a,109.25, ease_in_and_out(frame /  steps))
                LUarm_angle= lerp(LUarm_a,109.25, ease_in_and_out(frame /  steps))
                RLarm_angle= lerp(RLarm_a,-10, ease_in_and_out(frame /  steps))
                LLarm_angle= lerp(LLarm_a,-10, ease_in_and_out(frame /  steps))
                RUleg_angle= lerp(RUleg_a,0, ease_in_and_out(frame /  steps))
                RLleg_angle= lerp(RLleg_a,0, ease_in_and_out(frame /  steps))
                LLleg_angle= lerp(LLleg_a,0, ease_in_and_out(frame /  steps))
                LUleg_angle= lerp(LUleg_a,0, ease_in_and_out(frame /  steps))
                legheight= lerp(legheight_a,91, ease_in_and_out(frame /  steps))
                
                RLarm_sprite=sprFrankLowerArm1
                
                if is_skip_over(actionFrame,value,keyFrame2) frank_action_save()
            }
            
            if actionFrame>keyFrame2 {
                RLarm_sprite=sprFrankLowerArm
                action=0
                actionFrame=0
            }
			
		if is_skip_over(actionFrame,value,22){
                
			with instance_create_depth(x,y-240,depth,Rocket){
				type=1
				target=other.rocketTargetx
				targetg=other.rocketTargetg
				height=240
				z=other.z
				party=other.party
				trg=instance_create_depth(other.rocketTargetx,other.rocketTargetg-get_eheight(other.rocketTargetx,other.rocketTargetg)-32,-730,Target)
			}
		}
	actionFrame += value