var keyFrame1,keyFrame2,frame,steps,value = argument0;
            keyFrame1=0
            keyFrame2=0
            frame=0
            steps=0
            
            keyFrame1=0;keyFrame2=10
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle= lerp(image_a,-10, ease_out(frame / steps))
                head_angle= lerp(head_a,-10, ease_out(frame / steps))
                body_angle= lerp(body_a,-10, ease_out(frame / steps))
                Rarm_angle= lerp(Rarm_a,-100, ease_out(frame / steps))
                Larm_angle= lerp(Larm_a,-100, ease_out(frame / steps))
                tail_angle= lerp(tail_a,15, ease_out(frame / steps))
                
                if is_skip_over(actionFrame,value,keyFrame2) wakasagihime_action_save()
            }
			
			if is_skip_over(actionFrame,value,5){
                with instance_create_depth(x+10,y,depth,WaterColumn){
                    other.column = id
                    audio_play_sound(sndLaunch,10,0)
                    position_init(other.z,other.height)
                    party = other.party
                }
            }
            
            keyFrame2=100
            if actionFrame>keyFrame2 {
                action=0
                actionFrame=0
            }
            
	actionFrame+=value;