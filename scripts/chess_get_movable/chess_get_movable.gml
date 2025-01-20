/// @param mover
/// @param rank
/// @param row
var mover = argument0,
	rank = argument1,
	row = argument2;
var chess = noone;

if (rank < 1 or rank > 8 or row < 1 or row > WeaponChess.row_count)
{
	return false;
}

with (Familiar)
{
	if (self.rank == rank and self.row == row)
	{
		return false;
	}
}
if (mover.attack_mode != ChessAttackMode.Melee)
{
	return false;
}
else if (mover.attack_mode == ChessAttackMode.Melee)
{
	if ((row != mover.row and rank != mover.rank) or !mover.movable or mover.attack_times > mover.max_attack_times or mover.in_dormancy)
	{
		return false;
	}
	with (Familiar)
	{
		if (side != mover.side and id != mover.id and taunt)
		{
			var blocked = false;
			if (self.row == mover.row)
			{
				blocked = (mover.rank < self.rank and self.rank < rank) or (mover.rank > self.rank and self.rank > rank);
			}else if (self.rank == mover.rank)
			{
				blocked = (mover.row < self.row and self.row < row) or (mover.row > self.row and self.row > row);
			}

			if (blocked)
			{
				return false;
			}
		}
	}
}
return true;