event_inherited()

position_update(-40);
row = get_row(z);

depth = - z - 5;

if pausing exit;

expand += pi * 0.1;
expand = expand mod (pi * 4)

move_timer = alarm_go(move_timer)
if (alarm_triggered(move_timer))
{
	moving = true;
	move_original_x = x;
}

with (Object)
{
	if (place_meeting(x,y,other.id) and row == other.row and party != other.party)
	{
		behurt(10, 1, DamageType.Normal, true)
	}
}

if (moving)
{
	var target_x,
		total_frame = 10;
	
	if (move_original_x > level_center_x)
	{
		target_x = move_original_x - 560;
	}
	else
	{
		target_x = move_original_x + 560;
	}
	
	moving_lerp ++;
	moving_lerp = clamp(moving_lerp, 0, total_frame);
	x = lerp(move_original_x, target_x, moving_lerp / total_frame);
	
	if (moving_lerp >= total_frame)
	{
		moving = false;
		move_original_x = x;
		moving_lerp = 0;
	}
}

if (dispersing)
{
	var target_x,
		target_z,
		total_frame = 15;
	
	target_x = original_x + (80 - 80 * (order div 4));
	target_z = original_z + (120 - 80 * (order mod 4));
	
	disperse_lerp ++;
	disperse_lerp = clamp(disperse_lerp, 0, 15);
	x = lerp(original_x, target_x, ease_out(disperse_lerp / total_frame));
	z = lerp(original_z, target_z, ease_out(disperse_lerp / total_frame));
	
	if (disperse_lerp >= total_frame)
	{
		dispersing = false;
		original_x = x;
		original_z = z;
		disperse_lerp = 0;
	}
}

if (gathering)
{
	var target_x,
		target_z,
		total_frame = 15;
	
	target_x = original_x - (80 - 80 * (order div 4));
	target_z = original_z - (120 - 80 * (order mod 4));
	
	gather_lerp ++;
	gather_lerp = clamp(gather_lerp, 0, 15);
	x = lerp(original_x, target_x, ease_in(gather_lerp / total_frame));
	z = lerp(original_z, target_z, ease_in(gather_lerp / total_frame));
	
	if (gather_lerp >= total_frame)
	{
		gathering = false;
		original_x = x;
		original_z = z;
		gather_lerp = 0;
	}
}