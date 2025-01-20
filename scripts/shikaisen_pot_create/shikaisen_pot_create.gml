var created_pot = noone;
with (argument0)
{
	created_pot = enemy_create(x+30,y-37,EnemyType.Pot,party);
	pot = created_pot;
	with (pot)
	{
		position_init(other.z,other.height + 37);
		owner = other.id
	}
}
return created_pot;