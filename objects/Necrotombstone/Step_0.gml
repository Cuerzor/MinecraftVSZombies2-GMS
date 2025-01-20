event_inherited()


if (stopped) exit;

summon_timer = alarm_go(summon_timer)
if (alarm_triggered(summon_timer))
{
	with (enemy_create(x,y+32, EnemyType.SkeletonWarrior, party))
	{
		position_init(other.z, -160)
	}
}
if (summon_timer <= 0)
{
	summon_timer = 450;
}

if (bean)
{
	repeat(3)
	{
		with (enemy_create(x,y+32, EnemyType.SkeletonMage, party))
		{
			position_init(other.z, -160)
		}
	}
	bean = false;
}