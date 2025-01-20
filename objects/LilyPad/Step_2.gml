event_inherited()

if stopped exit;

mask_index=sprEmpty
if !instance_exists(passenger) {
    passenger=-4
	if (!instance_exists(protector))
	{
		mask_index=sprLilyPad
	}
}

if (mask_index == sprEmpty)
{
	with Enemy if atkobj=other.id atkobj=noone
}

with Weapon {
	if object_index != StoneFence and object_index!=LilyPad{
		if row== other.row and roomPlace == other.roomPlace {
			other.passenger = id
		}
	}
}

if moving=0 {
    roomPlace.lilypad=id
}else {
    xspeed=(targetx-x)/4
    z+=(targety-z)/4
    if x=targetx and z=targety {
        moving=0
        xspeed=0
		zspeed = 0
		yspeed = 0
    }
}

