var keyFrame1,keyFrame2,frame,steps,value = argument0;
            keyFrame1=0
            keyFrame2=0
            frame=0
            steps=0
            
            keyFrame1=0;keyFrame2=30
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle= lerp(image_a,0, ease_out(frame / steps))
                head_angle= lerp(head_a,0, ease_out(frame / steps))
                body_angle= lerp(body_a,0, ease_out(frame / steps))
                RUarm_angle= lerp(RUarm_a,90, ease_out(frame / steps))
                LUarm_angle= lerp(LUarm_a,90, ease_out(frame / steps))
                RLarm_angle= lerp(RLarm_a,0, ease_out(frame / steps))
                LLarm_angle= lerp(LLarm_a,0, ease_out(frame / steps))
                RUleg_angle= lerp(RUleg_a,0, ease_out(frame / steps))
                LUleg_angle= lerp(LUleg_a,0, ease_out(frame / steps))
                RLleg_angle= lerp(RLleg_a,0, ease_out(frame / steps))
                LLleg_angle= lerp(LLleg_a,0, ease_out(frame / steps))
                legheight= lerp(legheight_a,91, ease_out(frame / steps))
                
                if is_skip_over(actionFrame,value,keyFrame2) frank_action_save()
            }
            
            keyFrame1=90;keyFrame2=100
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
                LUleg_angle= lerp(LUleg_a,0, ease_in(frame / steps))
                RLleg_angle= lerp(RLleg_a,90, ease_in(frame / steps))
                LLleg_angle= lerp(LLleg_a,90, ease_in(frame / steps))
                legheight= lerp(legheight_a,55, ease_in(frame / steps))
                x_offset= lerp(0,-45, ease_in(frame / steps))
                
                haveHead=0
                
                if is_skip_over(actionFrame,value,keyFrame2) frank_action_save()
				
				if is_skip_over(actionFrame,value,90) {
					audio_play_sound(sndPowerOff,10,0)
					var Expl;
					Expl=part_emitter_create(partSystem)
					part_emitter_region(partSystem,Expl,head_x-20,head_x+20,head_y-40,head_y,ps_shape_ellipse,ps_distr_linear)
					part_emitter_burst(partSystem,Expl,global.partExplosion,3)
					part_emitter_burst(partSystem,Expl,global.partSmoke,3)
					part_emitter_destroy(partSystem,Expl)
					audio_play_sound(choose(sndExplosion1,sndExplosion2,sndExplosion3,sndExplosion4),10,0)
					with (instance_create_depth(head_x,head_y-21,depth,FrankHead))
					{
						position_init(other.z,other.ground-other.head_y)
						xspeed=-7
						shadow_init(1,1,1,x,ground)
						image_index=other.image_index
					}
				}
            }
            
            keyFrame1=100;keyFrame2=115
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                image_angle= lerp(image_a,0, ease_in(frame / steps))
                head_angle= lerp(head_a,0, ease_in(frame / steps))
                body_angle= lerp(body_a,10, ease_out(frame / steps))
                RUarm_angle= lerp(RUarm_a,80, ease_in(frame / steps))
                LUarm_angle= lerp(LUarm_a,80, ease_in(frame / steps))
                RLarm_angle= lerp(RLarm_a,0, ease_in(frame / steps))
                LLarm_angle= lerp(LLarm_a,0, ease_in(frame / steps))
                RUleg_angle= lerp(RUleg_a,0, ease_in(frame / steps))
                LUleg_angle= lerp(LUleg_a,0, ease_in(frame / steps))
                RLleg_angle= lerp(RLleg_a,85, ease_in(frame / steps))
                LLleg_angle= lerp(LLleg_a,85, ease_in(frame / steps))
                legheight= lerp(legheight_a,58, ease_out(frame / steps))
                
                if is_skip_over(actionFrame,value,keyFrame2) frank_action_save()
            }
            
            keyFrame1=115;keyFrame2=130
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
                LUleg_angle= lerp(LUleg_a,0, ease_in(frame / steps))
                RLleg_angle= lerp(RLleg_a,90, ease_in(frame / steps))
                LLleg_angle= lerp(LLleg_a,90, ease_in(frame / steps))
                legheight= lerp(legheight_a,55, ease_in(frame / steps))
                
                if is_skip_over(actionFrame,value,keyFrame2) frank_action_save()
                if is_skip_over(actionFrame,value,keyFrame2) death=1
            }
			
		if is_skip_over(actionFrame,value,15*((actionFrame-1) div 15 +1)) audio_play_sound(sndElectricSpark,10,0)
        if is_skip_over(actionFrame,value,45*((actionFrame-1) div 45 +1)) audio_play_sound(sndElectricity,10,0)
	actionFrame += value