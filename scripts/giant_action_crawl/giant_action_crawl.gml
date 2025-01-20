/// @param speed

var keyFrame1,keyFrame2,frame,steps,value = argument0;

keyFrame1=0
keyFrame2=0
frame=0
steps=0

#region 上臂缩放

keyFrame1=0;
keyFrame2=10;
if (actionFrame >= keyFrame1 and actionFrame <= keyFrame2) 
{
    frame = actionFrame-keyFrame1;
    steps = keyFrame2-keyFrame1;
            
	outer_upper_arm_yscale = lerp(outer_upper_arm_ysc, 0.5, ease_in_and_out(frame / steps));
                
    if is_skip_over(actionFrame, value, keyFrame2) 
	{
		outer_upper_arm_ysc = outer_upper_arm_yscale;
    }
}

keyFrame1=11;
keyFrame2=20;
if (actionFrame >= keyFrame1 and actionFrame <= keyFrame2) 
{
    frame = actionFrame-keyFrame1;
    steps = keyFrame2-keyFrame1;
            
	outer_upper_arm_yscale = lerp(outer_upper_arm_ysc, 1, ease_in_and_out(frame / steps));
                
    if is_skip_over(actionFrame, value, keyFrame2) 
	{
		outer_upper_arm_ysc = outer_upper_arm_yscale;
    }
}

keyFrame1=21;
keyFrame2=30;
if (actionFrame >= keyFrame1 and actionFrame <= keyFrame2) 
{
    frame = actionFrame-keyFrame1;
    steps = keyFrame2-keyFrame1;
            
	inner_upper_arm_yscale = lerp(inner_upper_arm_ysc, 0.5, ease_in_and_out(frame / steps));
                
    if is_skip_over(actionFrame, value, keyFrame2) 
	{
		inner_upper_arm_ysc = inner_upper_arm_yscale;
    }
}

keyFrame1=31;
keyFrame2=40;
if (actionFrame >= keyFrame1 and actionFrame <= keyFrame2) 
{
    frame = actionFrame-keyFrame1;
    steps = keyFrame2-keyFrame1;
            
	inner_upper_arm_yscale = lerp(inner_upper_arm_ysc, 1, ease_in_and_out(frame / steps));
                
    if is_skip_over(actionFrame, value, keyFrame2) 
	{
		inner_upper_arm_ysc = inner_upper_arm_yscale;
    }
}
            
#endregion
			
keyFrame1=0;
keyFrame2=20;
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
	outer_upper_arm_angle = lerp(outer_upper_arm_a, -35, ease_in_and_out(frame / steps));
	outer_lower_arm_angle = lerp(outer_lower_arm_a, 30, ease_in_and_out(frame / steps));
	inner_upper_arm_angle = lerp(inner_upper_arm_a, 40, ease_in_and_out(frame / steps));
	inner_lower_arm_angle = lerp(inner_lower_arm_a, -35, ease_in_and_out(frame / steps));
                
    if is_skip_over(actionFrame, value, keyFrame2) 
	{
        giant_action_save();
    }
}

keyFrame1=21;
keyFrame2=40;
if (actionFrame >= keyFrame1 and actionFrame <= keyFrame2) 
{
    frame = actionFrame-keyFrame1;
    steps = keyFrame2-keyFrame1;
            
			
	butt_angle = lerp(butt_a, 0, ease_in_and_out(frame / steps));
	waist_angle = lerp(waist_a, 7, ease_in_and_out(frame / steps));
	chest_angle = lerp(chest_a, 5, ease_in_and_out(frame / steps));
	neck_angle = lerp(neck_a, 0, ease_in_and_out(frame / steps));
	head_angle = lerp(head_a, 0, ease_in_and_out(frame / steps));
	jaws_angle = lerp(jaws_a, -5, ease_in_and_out(frame / steps));
	outer_upper_arm_angle = lerp(outer_upper_arm_a, 35, ease_in_and_out(frame / steps));
	outer_lower_arm_angle = lerp(outer_lower_arm_a, -50, ease_in_and_out(frame / steps));
	inner_upper_arm_angle = lerp(inner_upper_arm_a, -30, ease_in_and_out(frame / steps));
	inner_lower_arm_angle = lerp(inner_lower_arm_a, 20, ease_in_and_out(frame / steps));
                
	x -= 1;
	
    if is_skip_over(actionFrame, value, keyFrame2) 
	{
        giant_action_save();
    }
}
actionFrame += value;

if (actionFrame  > keyFrame2)
{
    actionFrame -= keyFrame2;
}