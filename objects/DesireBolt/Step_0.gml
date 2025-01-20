event_inherited();
if pausing exit;



if (instance_exists(owner))
{
	var parabola_target_x = 30,
		parabola_target_y = owner.height + 32 - height_start;
		
	if (parabola_target_y != 0)
	{
		parabola_h = (parabola_k  * parabola_target_x - sqrt(parabola_k * sqr(parabola_target_x) * (parabola_k - parabola_target_y))) / parabola_target_y;
	}
	else
	{
		parabola_h = parabola_target_x / 2;
		
	}
	var parabola_a = -parabola_k / sqr(parabola_h);
	
	row=get_row(z)
	depth = -z-6
	if parabola_x > parabola_target_x {
	    with (owner)
		{
			item_create(x,z,height,StarShard);
		}
	    instance_destroy()
	}

	x = lerp(xstart,owner.x,parabola_x / parabola_target_x);
	z = lerp(zstart,owner.z,parabola_x / parabola_target_x);

	parabola_x += 1;
	
	height = parabola_a * sqr(parabola_x - parabola_h) + parabola_k;
	position_set(1,0)
	
	
	
}
else
{
	instance_destroy();
}