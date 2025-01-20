/// @description

// Inherit the parent event
event_inherited();

if (pausing) exit;

dispel_timer = timer_go(dispel_timer);
if (dispel_timer <= 0)
{
	instance_destroy();
}

if (dispel_timer <= 45)
{
	image_xscale -= 1/45;
	image_alpha -= 1/45;
}
else
{
	image_xscale += 1/15;
	image_alpha += 1/15;
}
image_xscale = clamp(image_xscale, 0, 1);
image_alpha = clamp(image_alpha, 0, 1);

image_yscale = image_xscale;

with (Object)
{
	if (party != other.party && point_distance(x, z, other.x, other.z) <= image_xscale * 80 && height <= 0)
	{
		var damage = 1/5;
		if (LevelMain.difficulty == game_difficulty.Easy)
		{
			damage = 1/15;
		}
		behurt(damage, 1, DamageType.Normal, false)
	}
}