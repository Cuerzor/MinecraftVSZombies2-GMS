/// @description 碰撞

event_inherited()
if pausing exit;

if (damage_sputter(id, other.id, damage/4, DamageType.Fire))
{
	part_particles_create(partSystem,other.x,y,global.partFire,1)
}