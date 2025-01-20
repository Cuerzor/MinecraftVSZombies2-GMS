/// @description 碰撞

event_inherited()
if pausing exit;

if (fire_type)
{
	var fire_damage = damage;
	if (fire_type == 2)
	{
		fire_damage = damage * 2;
	}
	
	with (other)
	{
		behurt(fire_damage,1,DamageType.Fire,0)
	}
	if (damage_sputter(id, other.id, fire_damage/4, DamageType.Fire))
	{
		if(fire_type == 2)
		{
			part_particles_create(partSystem,other.x,y,global.partCursedFire,1)
		}
		else
		{
			part_particles_create(partSystem,other.x,y,global.partFire,1)
		}
	}
}