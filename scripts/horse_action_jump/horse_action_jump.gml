var keyFrame1,keyFrame2,frame,steps,value = argument0;
    keyFrame1=0
    keyFrame2=0
    frame=0
    steps=0
            
keyFrame1=0;keyFrame2=20
if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
    frame=actionFrame-keyFrame1
    steps=keyFrame2-keyFrame1
                
    image_angle= lerp(image_a,10,  ease_in(frame / steps))
	FIleg_angle= lerp(FIleg_a,-10,  ease_in(frame / steps))
	FOleg_angle= lerp(FOleg_a,-10,  ease_in(frame / steps))
	HIleg_angle= lerp(HIleg_a,0,  ease_in(frame / steps))
	HOleg_angle= lerp(HOleg_a,0,  ease_in(frame / steps))
                
    if is_skip_over(actionFrame,value,keyFrame2) {
        horse_action_save()
		if (inGravity == 0)
		{
			fallSpeed = 15
			with Dullahan if riding and horse == other.id{
				event_user(0)
			}
		}else{
			actionFrame = 36
		}
    }
}
			
keyFrame1=20;keyFrame2=25
if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
    frame=actionFrame-keyFrame1
    steps=keyFrame2-keyFrame1
                
	FIleg_angle= lerp(FIleg_a,-45, linear(frame / steps))
	FOleg_angle= lerp(FOleg_a,-45, linear(frame / steps))
	HIleg_angle= lerp(HIleg_a,45, linear(frame / steps))
	HOleg_angle= lerp(HOleg_a,45, linear(frame / steps))
                
    if is_skip_over(actionFrame,value,keyFrame2) {
        horse_action_save()
    }
}
			
			
			
keyFrame1=20;keyFrame2=27
if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
    frame=actionFrame-keyFrame1
    steps=keyFrame2-keyFrame1
    //x= (actionFrame-20)/15*(jump_target-origin_x)+origin_x
	x+= 1/15*(jump_target-origin_x)
	/*with Object{
		if party!=other.party and row == other.row and id != other.id{
			if collision_rectangle(other.x-other.sprite_width/2*sign(other.image_xscale),
			other.y-other.sprite_height/2,
			other.x,
			other.y-other.sprite_height,id,0,0){
				with other{
					actionFrame = 36
					audio_play_sound(sndBonk,10,0)
				}
			}
		}
	}*/
				
				
    image_angle=0
                
    if is_skip_over(actionFrame,value,keyFrame2) {
        horse_action_save()
    }
}
			
keyFrame1=28;keyFrame2=35
if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
    frame=actionFrame-keyFrame1
    steps=keyFrame2-keyFrame1
    //x= (actionFrame-20)/15*(jump_target-origin_x)+origin_x
	x+= 1/15*(jump_target-origin_x)
	with Object{
		if party!=other.party and row == other.row and id != other.id{
			if collision_rectangle(other.x-other.sprite_width/2*sign(other.image_xscale),
			other.y-other.sprite_height/2,
			other.x,
			other.y-other.sprite_height,id,0,0){
				with other{
					actionFrame = 36
					audio_play_sound(sndBonk,10,0)
				}
			}
		}
	}
				
    image_angle= lerp(image_a,45, ease_in(frame / steps))
	FIleg_angle= lerp(FIleg_a,-60, ease_in(frame / steps))
	FOleg_angle= lerp(FOleg_a,-60, ease_in(frame / steps))
	HIleg_angle= lerp(HIleg_a,-30, ease_in(frame / steps))
	HOleg_angle= lerp(HOleg_a,-30, ease_in(frame / steps))				
                
    if is_skip_over(actionFrame,value,keyFrame2) {
        horse_action_save()
		audio_play_sound(choose(sndHorseGallop1,sndHorseGallop2,sndHorseGallop3,sndHorseGallop4),10,0)
    }
}
			
keyFrame1=36;keyFrame2=38
if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
    frame=actionFrame-keyFrame1
    steps=keyFrame2-keyFrame1
                
    image_angle= lerp(image_a,0, ease_out(frame / steps))
	FIleg_angle= lerp(FIleg_a,0, ease_out(frame / steps))
	FOleg_angle= lerp(FOleg_a,0, ease_out(frame / steps))
	HIleg_angle= lerp(HIleg_a,0, ease_out(frame / steps))
	HOleg_angle= lerp(HOleg_a,0, ease_out(frame / steps))	
	neck_angle = lerp(neck_a,75, ease_out(frame / steps))			
                
    if is_skip_over(actionFrame,value,keyFrame2) {
        horse_action_save()
    }
}
			
keyFrame1=38;keyFrame2=50
if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
    frame=actionFrame-keyFrame1
    steps=keyFrame2-keyFrame1
                
    image_angle= lerp(image_a,0, ease_in(frame / steps))
	FIleg_angle= lerp(FIleg_a,0, ease_in(frame / steps))
	FOleg_angle= lerp(FOleg_a,0, ease_in(frame / steps))
	HIleg_angle= lerp(HIleg_a,0, ease_in(frame / steps))
	HOleg_angle= lerp(HOleg_a,0, ease_in(frame / steps))	
	neck_angle = lerp(neck_a,22.5, ease_in(frame / steps))			
                
    if is_skip_over(actionFrame,value,keyFrame2) {
        horse_action_save()
    }
}
			
if actionFrame>keyFrame2{
    horse_action_play(0)
	jumping = 0
}
actionFrame+=value