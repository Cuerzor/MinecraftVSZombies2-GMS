/// @param chess
var chess = argument0;

if (WeaponChess.game_over)
	exit;

with (ChessPlace)
{
	#region 地雷触发
	if (mined)
	{
		if (chess.rank == rank and chess.row == row)
		{
			if (chess.height<=0)
			{
				chess_animate(-10,ChessAnimation.MineExplosion,noone,chess.image,0,0)
				with (chess)
				{
					chess_destroy(true);
				}
			
				mined = 0;
			}
		}	
	}
	#endregion
}

chess_game_over_update();