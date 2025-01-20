/// @description 连接敌人
linked_number = 0;
damage_resistance = 0;
if (mode != 0 and !dead)
{
	with (Enemy)
	{
		if (object_index != EmperorZombie and party == other.party and !dead)
		{
			var allow = true;
			for (var j = 0 ; j < other.linked_number;j ++)
			{
				if (id == other.linked_zombies[j])
				{
					allow = false;
					break;
				}
			}
			if (allow)
			{
				other.linked_zombies[other.linked_number] = id;
				other.linked_number ++;
			}
		}
		if (other.linked_number >= 10)
		{
			break;
		}
	}
	damage_resistance = linked_number / 10;
	
	for (var zom = 0 ; zom < other.linked_number;zom ++)
	{
		var zombie = linked_zombies[zom];
		with(zombie)
		{
			if (!dead)
			{
				linked_emperor_zombie = other.id;
				rally_focus = true;
			}
		}
	}
}