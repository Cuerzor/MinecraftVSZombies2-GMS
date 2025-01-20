event_inherited();

partSystem = ps_create(partSystem ,depth-1);
row=get_row(z)
depth = -z-1;

if pausing exit;

var ember_emitter = part_emitter_create(partSystem)
part_emitter_region(partSystem,ember_emitter,x-32,x+32,y-32,y+32,ps_shape_ellipse, ps_distr_gaussian)
part_emitter_burst(partSystem,ember_emitter,global.partEmber,-2)
part_emitter_destroy(partSystem,ember_emitter)

with (EnemyController)
{
	if (open)
	{
		other.zombie_speed = max(((wave mod waveInterval + 1) / waveInterval )*5,other.zombie_speed)
	}
	else
	{
		other.zombie_speed = 1;
	}
}

zombie_index += zombie_speed;
zombie_index = zombie_index mod 68
    
roomPlace=collision_point(x,y-32,Room,0,1)


