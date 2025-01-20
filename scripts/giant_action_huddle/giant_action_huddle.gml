/// @param speed

var keyFrame1,keyFrame2,frame,steps,value = argument0;

keyFrame1=0
keyFrame2=0
frame=0
steps=0
			
keyFrame1=0;
keyFrame2=20;
if (actionFrame >= keyFrame1 and actionFrame <= keyFrame2) 
{
    frame = actionFrame-keyFrame1;
    steps = keyFrame2-keyFrame1;
            
	xscale_value -= 1/20;
	image_yscale = xscale_value;
			
	butt_angle = lerp(butt_a, 0, ease_in_and_out(frame / steps));
	waist_angle = lerp(waist_a, 0, ease_in_and_out(frame / steps));
	chest_angle = lerp(chest_a, 15, ease_in_and_out(frame / steps));
	neck_angle = lerp(neck_a, 45, ease_in_and_out(frame / steps));
	head_angle = lerp(head_a, 15, ease_in_and_out(frame / steps));
	jaws_angle = lerp(jaws_a, -15, ease_in_and_out(frame / steps));
	outer_upper_arm_angle = lerp(outer_upper_arm_a, -35, ease_in_and_out(frame / steps));
	outer_lower_arm_angle = lerp(outer_lower_arm_a, 20, ease_in_and_out(frame / steps));
	inner_upper_arm_angle = lerp(inner_upper_arm_a, -35, ease_in_and_out(frame / steps));
	inner_lower_arm_angle = lerp(inner_lower_arm_a, 15, ease_in_and_out(frame / steps));
                
    if is_skip_over(actionFrame, value, keyFrame2) 
	{
        giant_action_save();
    }
}

actionFrame += value;

if (actionFrame >= keyFrame2)
{
    cell_form = true;
	xscale_sign = 1;
	xscale_value = 1;
	image_yscale = xscale_value;
	recombining = true;
	recombine_stage = 0;
	recombine_timer = 30;
	for (var i = 0; i < 12; i++)
	{
		carcasses[i] = instance_create_depth(x,y,0,GiantCarcass);
		with (carcasses[i])
		{
			position_init(other.z, other.height);
			order = i;
			party = other.party;
		}
	}
}