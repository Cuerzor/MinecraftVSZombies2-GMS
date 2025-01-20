/// @param destroyed_event

var destroyed = argument0;
instance_destroy()


if (WeaponChess.game_over)
	exit;

with (ChessActionRunner)
{
	if (owner == other.id)
	{
		instance_destroy()
	}
}
/*
with (ChessBuff)
{
	if (owner == other.id)
	{
		instance_destroy()
	}
}*/
chess_ongoing_update();
chess_game_over_update();