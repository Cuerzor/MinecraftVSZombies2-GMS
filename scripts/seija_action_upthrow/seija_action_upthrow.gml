var keyFrame1,keyFrame2,frame,steps,value = argument0;
            keyFrame1=0
            keyFrame2=0
            frame=0
            steps=0
            
            keyFrame1=0;keyFrame2=30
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


				if is_skip_over(actionFrame,value,20) {
                    audio_play_sound(sndMagicCharge,10,0)
                }
				if actionFrame>=20{
					for (var i = 0 ;i<4 ;i++){
						repeat (3){
						switch (i){
							
							case 0 :
								with (instance_create_depth(x-800,y-sprite_height,-709,DarkSmoke)){
									center_x = other.x-400
									center_y = other.y+400*sqrt(3)
									radius = random_range(775,825)
									angle = random_range(110,130)
									angle_speed = -3
									image_blend = c_red
									target_x = other.x
									target_y = other.y
								}
							break; 
							case 1 :
								with (instance_create_depth(x-800,y-sprite_height,-709,DarkSmoke)){
									center_x = other.x-400
									center_y = other.y-400*sqrt(3)
									radius = random_range(775,825)
									angle = random_range(230,250)
									angle_speed = 3
									image_blend = c_blue
									target_x = other.x
									target_y = other.y
								}
							break; 
							case 2 :
								with (instance_create_depth(x,y-sprite_height+800,-709,DarkSmoke)){
									center_x = other.x-400*sqrt(3)
									center_y = other.y+400/sqrt(3)
									radius = random_range(725,775)
									angle = random_range(320,340)
									angle_speed = 3
									image_blend = c_blue
									target_x = other.x
									target_y = other.y
								}
							break; 
							case 3 :
								with (instance_create_depth(x,y-sprite_height-800,-709,DarkSmoke)){
									center_x = other.x-400*sqrt(3)
									center_y = other.y-400/sqrt(3)
									radius = random_range(725,775)
									angle = random_range(20,40)
									angle_speed = -3
									image_blend = c_red
									target_x = other.x
									target_y = other.y
								}
							break; 
							}
						}
					}
				}
                if is_skip_over(actionFrame,value,keyFrame2) {
                    seija_action_save()
                }
            }
           
            
            keyFrame1=30;keyFrame2=50
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
				alternation= lerp(alternation_a,-7, ease_in_and_out(frame / steps))
                head_angle= lerp(head_a,-25, ease_in_and_out(frame / steps))
                body_angle= lerp(body_a,10, ease_in_and_out(frame / steps))
                skirt_angle= lerp(skirt_a,0, ease_in_and_out(frame / steps))
                skirt_xscale= lerp(skirt_xsc,1, ease_in_and_out(frame / steps))
                skirt_yscale= lerp(skirt_ysc,1, ease_in_and_out(frame / steps))
                RUarm_angle= lerp(RUarm_a,-45, ease_in_and_out(frame / steps))
                LUarm_angle= lerp(LUarm_a,-30, ease_in_and_out(frame / steps))
                RLarm_angle= lerp(RLarm_a,0, ease_in_and_out(frame / steps))
                LLarm_angle= lerp(LLarm_a,0, ease_in_and_out(frame / steps))
                RUleg_angle= lerp(RUleg_a,-20, ease_in_and_out(frame / steps))
                RLleg_angle= lerp(RLleg_a,30, ease_in_and_out(frame / steps))
                LLleg_angle= lerp(LLleg_a,0, ease_in_and_out(frame / steps))
                LUleg_angle= lerp(LUleg_a,0, ease_in_and_out(frame / steps))

				
                if is_skip_over(actionFrame,value,keyFrame2) {
					
                    seija_action_save()
					for (var i =0;i<5;i++){
						switch i{
							case 0 :enemy_create(200,300,65)break;
							case 1 :enemy_create(1000,300,65)break;
							case 2 :enemy_create(200,900,65)break;
							case 3 :enemy_create(1000,900,65)break;
							case 4 :enemy_create(600,-80,65)break;
						}
					}
					if instance_exists(Glowstone){
					var glwstn = -4;
					
					for (var i=0;i< instance_number(Glowstone);i++){
						glwstn = instance_find(Glowstone, irandom(instance_number(Glowstone)-1))
						if !glwstn.spectral and glwstn.party == party{
							break;
						}
					}
					with (glwstn){
						//audio_play_sound(sndBoon,10,0)
						levitated = 1
					}
					}
                }
            }
            
            keyFrame1=51;keyFrame2=60
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                alternation= lerp(alternation_a,-7, ease_in_and_out(frame / steps))
                head_angle= lerp(head_a,-25, ease_in_and_out(frame / steps))
                body_angle= lerp(body_a,-50, ease_in_and_out(frame / steps))
                skirt_angle= lerp(skirt_a,0, ease_in_and_out(frame / steps))
                skirt_xscale= lerp(skirt_xsc,1, ease_in_and_out(frame / steps))
                skirt_yscale= lerp(skirt_ysc,1, ease_in_and_out(frame / steps))
                RUarm_angle= lerp(RUarm_a,-45, ease_in_and_out(frame / steps))
                LUarm_angle= lerp(LUarm_a,-135, ease_in_and_out(frame / steps))
                RLarm_angle= lerp(RLarm_a,0, ease_in_and_out(frame / steps))
                LLarm_angle= lerp(LLarm_a,0, ease_in_and_out(frame / steps))
                RUleg_angle= lerp(RUleg_a,-30, ease_in_and_out(frame / steps))
                RLleg_angle= lerp(RLleg_a,10, ease_in_and_out(frame / steps))
                LLleg_angle= lerp(LLleg_a,0, ease_in_and_out(frame / steps))
                LUleg_angle= lerp(LUleg_a,0, ease_in_and_out(frame / steps))

                if is_skip_over(actionFrame,value,keyFrame2) {
                    seija_action_save()
                }
            }
            keyFrame1=61;keyFrame2=80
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
                RLleg_angle= lerp(RLleg_a,10, ease_in_and_out(frame / steps))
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