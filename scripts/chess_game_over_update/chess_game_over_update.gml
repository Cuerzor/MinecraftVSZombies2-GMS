with (WeaponChess)
{
	with (Hero)
	{
		if (current_health <= 0)
		{
			other.game_over = true;
			if (side == WeaponChess.own_side)
			{
				other.victory = false;
			}
		}
	}
}