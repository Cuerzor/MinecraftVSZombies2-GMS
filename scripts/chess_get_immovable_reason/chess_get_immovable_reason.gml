/// @param mover
/// @param rank
/// @param row
var mover = argument0,
	rank = argument1,
	row = argument2;
var chess = noone;

if (rank < 1 or rank > 8 or row < 1 or row > WeaponChess.row_count)
{
	return ChessAdvice.InvaildTarget;
}

with (Familiar)
{
	if (self.rank == rank and self.row == row)
	{
		return ChessAdvice.InvaildTarget;
	}
}
if (mover.attack_mode != ChessAttackMode.Melee)
{
	return ChessAdvice.InvaildTarget;
}
else if (mover.attack_mode == ChessAttackMode.Melee)
{
	if (row != mover.row and rank != mover.rank) 
	{
		return ChessAdvice.InvaildTarget;
	}
	if (!mover.movable)
	{
		return ChessAdvice.Immovable;
	}
	if (mover.attack_times > mover.max_attack_times) 
	{
		return ChessAdvice.JobsDone;
	}
	if (mover.in_dormancy)
	{
		return ChessAdvice.NeedOneTurnPreparation;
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
				return ChessAdvice.BehindTaunt;
			}
		}
	}
}
return ChessAdvice.Unknown;