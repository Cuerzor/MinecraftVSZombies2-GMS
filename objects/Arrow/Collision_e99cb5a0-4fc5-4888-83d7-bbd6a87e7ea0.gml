/// @description 变成火箭
event_inherited()
if pausing exit;

if (other.party == party and row == other.row and !other.unable)
{
	if (other.cursed_fire)
	{
		if (fire_type < 2)
			fire_type = 2;
	}
	else
	{
		if (fire_type < 1)
			fire_type = 1;
	}
}