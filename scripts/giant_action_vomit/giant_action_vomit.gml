/// @param speed

var keyFrame1,keyFrame2,frame,steps,value = argument0;

keyFrame1=0
keyFrame2=0
frame=0
steps=0
			
keyFrame1=0;
keyFrame2=30;
if (actionFrame >= keyFrame1 and actionFrame <= keyFrame2) 
{
    frame = actionFrame-keyFrame1;
    steps = keyFrame2-keyFrame1;
            
			
	butt_angle = lerp(butt_a, 0, ease_in_and_out(frame / steps));
	waist_angle = lerp(waist_a, -20, ease_in_and_out(frame / steps));
	chest_angle = lerp(chest_a, 20, ease_in_and_out(frame / steps));
	neck_angle = lerp(neck_a, 6, ease_in_and_out(frame / steps));
	head_angle = lerp(head_a, 25, ease_in_and_out(frame / steps));
	jaws_angle = lerp(jaws_a, -20, ease_in_and_out(frame / steps));
	outer_upper_arm_angle = lerp(outer_upper_arm_a, 0, ease_in_and_out(frame / steps));
	outer_lower_arm_angle = lerp(outer_lower_arm_a, 0, ease_in_and_out(frame / steps));
	inner_upper_arm_angle = lerp(inner_upper_arm_a, 0, ease_in_and_out(frame / steps));
	inner_lower_arm_angle = lerp(inner_lower_arm_a, 0, ease_in_and_out(frame / steps));
                
    if is_skip_over(actionFrame, value, keyFrame2) 
	{
        giant_action_save();
    }
}

keyFrame1=35;
keyFrame2=50;
if (actionFrame >= keyFrame1 and actionFrame <= keyFrame2) 
{
    frame = actionFrame-keyFrame1;
    steps = keyFrame2-keyFrame1;
            
			
	butt_angle = lerp(butt_a, 0, ease_in_and_out(frame / steps));
	waist_angle = lerp(waist_a, -20, ease_in_and_out(frame / steps));
	chest_angle = lerp(chest_a, 10, ease_in_and_out(frame / steps));
	neck_angle = lerp(neck_a, -10, ease_in_and_out(frame / steps));
	head_angle = lerp(head_a, -20, ease_in_and_out(frame / steps));
	jaws_angle = lerp(jaws_a, 20, ease_in_and_out(frame / steps));
	outer_upper_arm_angle = lerp(outer_upper_arm_a, 5, ease_in_and_out(frame / steps));
	outer_lower_arm_angle = lerp(outer_lower_arm_a, 7, ease_in_and_out(frame / steps));
	inner_upper_arm_angle = lerp(inner_upper_arm_a, 4, ease_in_and_out(frame / steps));
	inner_lower_arm_angle = lerp(inner_lower_arm_a, 12, ease_in_and_out(frame / steps));
	
	
	
    if is_skip_over(actionFrame, value, keyFrame2) 
	{
        giant_action_save();
    }
}

keyFrame1=50;
keyFrame2=80;
if (actionFrame >= keyFrame1 and actionFrame <= keyFrame2) 
{
    frame = actionFrame-keyFrame1;
    steps = keyFrame2-keyFrame1;
            
			
	butt_angle = lerp(butt_a, 0, ease_in_and_out(frame / steps));
	waist_angle = lerp(waist_a, 0, ease_in_and_out(frame / steps));
	chest_angle = lerp(chest_a, 0, ease_in_and_out(frame / steps));
	neck_angle = lerp(neck_a, 0, ease_in_and_out(frame / steps));
	head_angle = lerp(head_a, 0, ease_in_and_out(frame / steps));
	jaws_angle = lerp(jaws_a, 0, ease_in_and_out(frame / steps));
	outer_upper_arm_angle = lerp(outer_upper_arm_a, 0, ease_in_and_out(frame / steps));
	outer_lower_arm_angle = lerp(outer_lower_arm_a, 0, ease_in_and_out(frame / steps));
	inner_upper_arm_angle = lerp(inner_upper_arm_a, 0, ease_in_and_out(frame / steps));
	inner_lower_arm_angle = lerp(inner_lower_arm_a, 0, ease_in_and_out(frame / steps));
	
    if is_skip_over(actionFrame, value, keyFrame2) 
	{
        giant_action_save();
    }
}

actionFrame += value;

if (actionFrame >= keyFrame2)
{
    giant_action_play(0);
}