var side = argument0;

if (WeaponChess.game_over)
	exit;

//show_message("回合开始:"+string(side))
with (HeroPower)
{
	if (owner.side == side)
	{
		used = false;
		chess_animate(0,ChessAnimation.HeroPowerSwitch,image,noone,false,0);
	}
}

if(side == WeaponChess.own_side)
{
	chess_animate(-2000,ChessAnimation.YourTurnStart,noone,noone,0,0)
}
with (WeaponChess)
{
	for (var order = 0; order < max_card_number_in_hand; order++)
	{
		chess_card_load_progress[side,order] ++;
	}
}
with (Chess)
{
	attack_times = 0;
}
with (Familiar)
{
	in_dormancy = false;
}
var inserter = noone;
with (ChessActionRunner)
{
	if ((event == ChessEvent.YourTurnStart and owner.side == side) or event == ChessEvent.EachTurnStart)
	{
		event_user(0)
	}
}

chess_game_over_update();
