var weapon_x = argument0, weapon_z = argument1, place_weapon = argument2 ,place_room,weapon = noone;

with (Room)
{
	if (row == get_row(weapon_z) and weapon_x >= x and weapon_x < x + 80)
	{
		place_room = id;
	}
}
var ehgt = get_eheight(weapon_x,weapon_z)
weapon = instance_create_depth(weapon_x,weapon_z-32-ehgt,0,place_weapon);
with (weapon)
{
	position_init(weapon_z,0);
	shadow_y=ground
	row = get_row(weapon_z);
	roomPlace = place_room;

	switch (place_weapon)
	{
	case LilyPad:
		break;
		
		
	case DreamSilk:
		with (Weapon){
			if (row == get_row(weapon_z) and abs(x - weapon_x) < 32)
			{
				sleeping = 1;
				sleeping_timer= 900;
			}
		}
		break;
	
	
	case StoneFence:
		place_room.fence = id
		break;

	case Devourer:
			position_init(weapon_z,48);
			with (Spawner)
			{
				if (row == other.row and abs(x - other.x) < 32)
					other.spawner = id;
			}
		break;
		
	default:
				
		if place_weapon == VortexHopper and place_room.type=1 height=-24
		if place_room.lilypad {
			place_room.lilypad.passenger=id
			carrier=place_room.lilypad
		}
		break;
	} 
}
return weapon;