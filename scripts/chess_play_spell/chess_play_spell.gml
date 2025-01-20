/// @fuction chess_play_spell(order, target)
/// @param order
/// @param target
/// @param show_preview
var order = argument0,target = argument1,show_preview = argument2;
if (WeaponChess.game_over)
	exit;

with (WeaponChess)
{
	var side = current_side;
	chess_play_card(side,order,target,show_preview);
}
chess_ongoing_update()
chess_game_over_update();