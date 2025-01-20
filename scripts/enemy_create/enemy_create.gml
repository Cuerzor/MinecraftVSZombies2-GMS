/// @param x
/// @param y
/// @param zombie_type
/// @param [party]

var zombie,obj;
obj = enemy_get_object(argument[2])
zombie = instance_create_depth(argument[0],argument[1],0,obj)
zombie.mode = 1
zombie.type = argument[2]
if global.GameMode == game_mode.PVE{
	zombie.original_party = !global.OwnParty
}if global.GameMode == game_mode.PVP{
	zombie.original_party = 1
}
if argument_count > 3{
	zombie.original_party = argument[3]
}
zombie.party = zombie.original_party;

with (zombie)
{
	if type=2 {
	    armor_type=1
	    armor_health=370
	}if type=3{
	    armor_type=2
	    armor_health=1110
	}if type=4{
	    armor_type=3
		armor_health=200
	    basic_xspeed=-80/111
	}if type=15{
	    armor_type=4
	    armor_health=100
	}if type=16{
	    armor_type=5
	    armor_health=100
	}if type=22{
	    armor_type=6
	    armor_health=50
	}
	if type=20{
	    reflection_barrier = instance_create_depth(x - 10, y, depth - 1, ReflectionBarrier)
		reflection_barrier.owner = id;
		with (reflection_barrier)
		{
			position_init(other.z,other.height)
		}
	}
	if type == EnemyType.SkeletonWarrior{
	    armor_type=7
	    armor_health=300
	}


	if (LevelMain.difficulty == game_difficulty.Easy and party != global.OwnParty) armor_health /=2


}

return zombie;