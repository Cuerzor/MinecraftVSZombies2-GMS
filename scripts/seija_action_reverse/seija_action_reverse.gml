var keyFrame1,keyFrame2,frame,steps,value = argument0;
            keyFrame1=0
            keyFrame2=0
            frame=0
            steps=0
            
            keyFrame1=0;keyFrame2=55
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
				alternation=lerp(alternation_a, -7, ease_in_and_out(frame / steps))
                head_angle=lerp(head_a, -25, ease_in_and_out(frame / steps))
                body_angle=lerp(body_a, -50, ease_in_and_out(frame / steps))
                skirt_angle=lerp(skirt_a, 0, ease_in_and_out(frame / steps))
                skirt_xscale=lerp(skirt_xsc, 1, ease_in_and_out(frame / steps))
                skirt_yscale=lerp(skirt_ysc, 1, ease_in_and_out(frame / steps))
                RUarm_angle=lerp(RUarm_a, -45, ease_in_and_out(frame / steps))
                LUarm_angle=lerp(LUarm_a, -135, ease_in_and_out(frame / steps))
                RLarm_angle=lerp(RLarm_a, 0, ease_in_and_out(frame / steps))
                LLarm_angle=lerp(LLarm_a, 0, ease_in_and_out(frame / steps))
                RUleg_angle=lerp(RUleg_a, -30, ease_in_and_out(frame / steps))
                RLleg_angle=lerp(RLleg_a, 60, ease_in_and_out(frame / steps))
                LLleg_angle=lerp(LLleg_a, 0, ease_in_and_out(frame / steps))
                LUleg_angle=lerp(LUleg_a, 0, ease_in_and_out(frame / steps))


				if is_skip_over(actionFrame,value,1) {
					var aim_x,aim_h,aim_z,aimed_objs,repeat_time = 1;
					aim_x = 0
					aim_h = 0
					aim_z = 400
					var is_hard = (LevelMain.difficulty == game_difficulty.Hard);
					if (is_hard)
					{
						repeat_time = 3;
					}
					var object_number = 0;
					with (Object)
					{
						if (party != other.party and !charmed)
						{
							object_number ++;
						}
					}
					repeat_time = min(object_number,repeat_time)
					for(var i = 0; i < repeat_time; i++)
					{
						aimed_objs[i] = noone;
						
						with Weapon{
							var allowed = true;
							for (var j = 0; j <= i; j++)
							{
								if (id == aimed_objs[j])
								{
									allowed = false;
									break;
								}
							}
							if !loyal and !charmed and party!=other.party and allowed{
								aim_x = x
								aim_h = Theight
								aim_z = z
								aimed_objs[i] = id;
							}
						}
						var sphere, xx = x, yy = y-45*image_yscale;
						if (i == 1)
						{
							xx = x-45;
							yy = y-15*image_yscale;
						}
						if (i == 2)
						{
							xx = x+45;
							yy = y-15*image_yscale;
						}
						
						sphere = instance_create_depth(xx,yy,depth-1,PsychicSphere)
						sphere.aim_x = aim_x
						sphere.aim_y = aim_h
						sphere.aim_z = aim_z
						sphere.image_xscale = image_xscale
						sphere.image_yscale = image_yscale
						sphere.owner = id
						with sphere position_init(other.z,other.z - yy)
						sphere.party = party
					}
				}
                if is_skip_over(actionFrame,value,keyFrame2) {
                    seija_action_save()
                }
            }
           
            
            keyFrame1=56;keyFrame2=60
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
				alternation=lerp(alternation_a,-7, ease_in_and_out(frame / steps))
                head_angle=lerp(head_a,-25, ease_in_and_out(frame / steps))
                body_angle=lerp(body_a,-55, ease_in_and_out(frame / steps))
                skirt_angle=lerp(skirt_a,0, ease_in_and_out(frame / steps))
                skirt_xscale=lerp(skirt_xsc,1, ease_in_and_out(frame / steps))
                skirt_yscale=lerp(skirt_ysc,1, ease_in_and_out(frame / steps))
                RUarm_angle=lerp(RUarm_a,-30, ease_in_and_out(frame / steps))
                LUarm_angle=lerp(LUarm_a,-150, ease_in_and_out(frame / steps))
                RLarm_angle=lerp(RLarm_a,0, ease_in_and_out(frame / steps))
                LLarm_angle=lerp(LLarm_a,0, ease_in_and_out(frame / steps))
                RUleg_angle=lerp(RUleg_a,-40, ease_in_and_out(frame / steps))
                RLleg_angle=lerp(RLleg_a,10, ease_in_and_out(frame / steps))
                LLleg_angle=lerp(LLleg_a,0, ease_in_and_out(frame / steps))
                LUleg_angle=lerp(LUleg_a,0, ease_in_and_out(frame / steps))

				

            }
            
            keyFrame1=61;keyFrame2=65
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                alternation=lerp(alternation_a,-7, ease_in_and_out(frame / steps))
                head_angle=lerp(head_a,0, ease_in_and_out(frame / steps))
                body_angle=lerp(body_a,0, ease_in_and_out(frame / steps))
                skirt_angle=lerp(skirt_a,0, ease_in_and_out(frame / steps))
                skirt_xscale=lerp(skirt_xsc,1, ease_in_and_out(frame / steps))
                skirt_yscale=lerp(skirt_ysc,1, ease_in_and_out(frame / steps))
                RUarm_angle=lerp(RUarm_a,-30, ease_in_and_out(frame / steps))
                LUarm_angle=lerp(LUarm_a,-90, ease_in_and_out(frame / steps))
                RLarm_angle=lerp(RLarm_a,0, ease_in_and_out(frame / steps))
                LLarm_angle=lerp(LLarm_a,0, ease_in_and_out(frame / steps))
                RUleg_angle=lerp(RUleg_a,-30, ease_in_and_out(frame / steps))
                RLleg_angle=lerp(RLleg_a,60, ease_in_and_out(frame / steps))
                LLleg_angle=lerp(LLleg_a,0, ease_in_and_out(frame / steps))
                LUleg_angle=lerp(LUleg_a,0, ease_in_and_out(frame / steps))


				
                if is_skip_over(actionFrame,value,keyFrame2) {
                    seija_action_save()
                }
            }
            keyFrame1=95;keyFrame2=125
            if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
                frame=actionFrame-keyFrame1
                steps=keyFrame2-keyFrame1
                
                alternation=lerp(alternation_a,-7, ease_in_and_out(frame / steps))
                head_angle=lerp(head_a,-25, ease_in_and_out(frame / steps))
                body_angle=lerp(body_a,-20, ease_in_and_out(frame / steps))
                skirt_angle=lerp(skirt_a,0, ease_in_and_out(frame / steps))
                skirt_xscale=lerp(skirt_xsc,1, ease_in_and_out(frame / steps))
                skirt_yscale=lerp(skirt_ysc,1, ease_in_and_out(frame / steps))
                RUarm_angle=lerp(RUarm_a,-45, ease_in_and_out(frame / steps))
                LUarm_angle=lerp(LUarm_a,-100, ease_in_and_out(frame / steps))
                RLarm_angle=lerp(RLarm_a,0, ease_in_and_out(frame / steps))
                LLarm_angle=lerp(LLarm_a,0, ease_in_and_out(frame / steps))
                RUleg_angle=lerp(RUleg_a,-30, ease_in_and_out(frame / steps))
                RLleg_angle=lerp(RLleg_a,60, ease_in_and_out(frame / steps))
                LLleg_angle=lerp(LLleg_a,0, ease_in_and_out(frame / steps))
                LUleg_angle=lerp(LUleg_a,0, ease_in_and_out(frame / steps))

                if is_skip_over(actionFrame,value,keyFrame2) {
                    seija_action_save()
                }
            }

            
            if actionFrame>keyFrame2{
                action = 0
            }
	actionFrame += value;