var keyFrame1,keyFrame2,frame,steps,value = argument0;

keyFrame1=0
keyFrame2=0
frame=0
steps=0

#region body
keyFrame1=0;keyFrame2=15
if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
    frame=actionFrame-keyFrame1
    steps=keyFrame2-keyFrame1
            
    body_angle= lerp(body_a,10, ease_out(frame / steps))
    RUarm_angle= lerp(RUarm_a,-10, ease_out(frame / steps))
    LUarm_angle= lerp(LUarm_a,-10, ease_out(frame / steps))
    RLarm_angle= lerp(RLarm_a,0, ease_out(frame / steps))
    LLarm_angle= lerp(LLarm_a,0, ease_out(frame / steps))
                
    if is_skip_over(actionFrame,value,keyFrame2) {
        body_a = body_angle;
	    RUarm_a = RUarm_angle;
	    LUarm_a = LUarm_angle;
	    RLarm_a = RLarm_angle;
	    LLarm_a = LLarm_angle;
    }
}
            
keyFrame1=16;keyFrame2=30
if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
    frame=actionFrame-keyFrame1
    steps=keyFrame2-keyFrame1
            
    body_angle= lerp(body_a,0, ease_in(frame / steps))
    RUarm_angle= lerp(RUarm_a,0, ease_in(frame / steps))
    LUarm_angle= lerp(LUarm_a,0, ease_in(frame / steps))
    RLarm_angle= lerp(RLarm_a,0, ease_in(frame / steps))
    LLarm_angle= lerp(LLarm_a,0, ease_in(frame / steps))
                
    if is_skip_over(actionFrame,value,keyFrame2) {
        body_a = body_angle;
	    RUarm_a = RUarm_angle;
	    LUarm_a = LUarm_angle;
	    RLarm_a = RLarm_angle;
	    LLarm_a = LLarm_angle;
    }
}
#endregion

#region other
keyFrame1=0;keyFrame2=10
if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
    frame=actionFrame-keyFrame1
    steps=keyFrame2-keyFrame1
            
    image_angle= lerp(image_a,0, ease_in_and_out(frame / steps))
    head_angle= lerp(head_a,-5, ease_in_and_out(frame / steps))
    RUleg_angle= lerp(RUleg_a,0, ease_in_and_out(frame / steps))
    RLleg_angle= lerp(RLleg_a,0, ease_in_and_out(frame / steps))
    LUleg_angle= lerp(LUleg_a,0, ease_in_and_out(frame / steps))
    LLleg_angle= lerp(LLleg_a,0, ease_in_and_out(frame / steps))
    hammer_angle= lerp(hammer_a,0, ease_in_and_out(frame / steps))
    leg_height= lerp(legh,58, ease_in_and_out(frame / steps))
                
    if is_skip_over(actionFrame,value,keyFrame2) {
        image_a = image_angle;
	    head_a = head_angle;
	    RUleg_a = RUleg_angle;
	    RLleg_a = RLleg_angle;
	    LUleg_a = LUleg_angle;
	    LLleg_a = LLleg_angle;
	    hammer_a = hammer_angle;
	    legh = leg_height;
    }
}

keyFrame1=11;keyFrame2=15
if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
    frame=actionFrame-keyFrame1
    steps=keyFrame2-keyFrame1
            
    image_angle= lerp(image_a,0, ease_in_and_out(frame / steps))
    head_angle= lerp(head_a,0, ease_in_and_out(frame / steps))
    RUleg_angle= lerp(RUleg_a,0, ease_in_and_out(frame / steps))
    RLleg_angle= lerp(RLleg_a,0, ease_in_and_out(frame / steps))
    LUleg_angle= lerp(LUleg_a,0, ease_in_and_out(frame / steps))
    LLleg_angle= lerp(LLleg_a,0, ease_in_and_out(frame / steps))
    hammer_angle= lerp(hammer_a,0, ease_in_and_out(frame / steps))
    leg_height= lerp(legh,58, ease_in_and_out(frame / steps))
                
    if is_skip_over(actionFrame,value,keyFrame2) {
        image_a = image_angle;
	    head_a = head_angle;
	    RUleg_a = RUleg_angle;
	    RLleg_a = RLleg_angle;
	    LUleg_a = LUleg_angle;
	    LLleg_a = LLleg_angle;
	    hammer_a = hammer_angle;
	    legh = leg_height;
    }
}

keyFrame1=16;keyFrame2=30
if actionFrame>=keyFrame1 and actionFrame<=keyFrame2 {
    frame=actionFrame-keyFrame1
    steps=keyFrame2-keyFrame1
            
    image_angle= lerp(image_a,0, ease_in_and_out(frame / steps))
    head_angle= lerp(head_a,0, ease_in_and_out(frame / steps))
    RUleg_angle= lerp(RUleg_a,0, ease_in_and_out(frame / steps))
    RLleg_angle= lerp(RLleg_a,0, ease_in_and_out(frame / steps))
    LUleg_angle= lerp(LUleg_a,0, ease_in_and_out(frame / steps))
    LLleg_angle= lerp(LLleg_a,0, ease_in_and_out(frame / steps))
    hammer_angle= lerp(hammer_a,0, ease_in_and_out(frame / steps))
    leg_height= lerp(legh,58, ease_in_and_out(frame / steps))
                
    if is_skip_over(actionFrame,value,keyFrame2) {
        image_a = image_angle;
	    head_a = head_angle;
	    RUleg_a = RUleg_angle;
	    RLleg_a = RLleg_angle;
	    LUleg_a = LUleg_angle;
	    LLleg_a = LLleg_angle;
	    hammer_a = hammer_angle;
	    legh = leg_height;
    }
}

#endregion
			
if actionFrame>keyFrame2
{
    actionFrame = 0;
}
actionFrame += value