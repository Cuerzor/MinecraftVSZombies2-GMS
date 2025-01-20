/// @param chess
var unable = 0,
	chess = argument0;
with (chess)
{
	if (object_index == Familiar)
	{
		if (attack_times >= max_attack_times or attack_mode == ChessAttackMode.None or (in_dormancy and !pounce) 
		or (attack <= 0 and attack_mode != ChessAttackMode.Destruction and attack_mode != ChessAttackMode.Special) or side != WeaponChess.display_current_side)
		{
			unable = 1;
		}
	}
	else if (object_index == Hero)
	{
		if (attack_times >= max_attack_times or attack_mode == ChessAttackMode.None
		or (attack <= 0 and attack_mode != ChessAttackMode.Special) or side != WeaponChess.display_current_side)
		{
			unable = 1;
		}
	}
}
return unable;