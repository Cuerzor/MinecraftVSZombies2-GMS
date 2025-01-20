var bullet = argument0,
	defender = argument1,
	damage = argument2,
	damage_type = argument3;

if (instance_exists(defender))
{
	if (defender.texture!=3 and defender.texture!=4 and defender.texture != 11)
	{
		with (Object)
		{
		    if (isblown(bullet.x,bullet.y,bullet.z,bullet.party,8))
			{
		        behurt(damage,1,damage_type,0);
		    }
		}
		return true;
	}
}
return false;
