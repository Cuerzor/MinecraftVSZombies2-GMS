/// @fuction chess_add_effect(chess, action, event, target, target_modifier, val0...)
var chess = argument[0],
	runner_action = argument[1],
	runner_event = argument[2],
	runner_target = argument[3],
	runner_target_modifier = argument[4],
	value0 = 0,
	value1 = 0,
	runner = noone;
if (argument_count >= 6)
{
	value0 = argument[5];
}
if (argument_count >= 7)
{
	value1 = argument[6];
}

if (WeaponChess.game_over)
	exit;

runner = instance_create_depth(0,0,0,ChessActionRunner)
with (runner)
{
	owner = chess;
	action = runner_action;
	event = runner_event;
	target = runner_target;
	target_modifier = runner_target_modifier;
	value[0] = value0;
	value[1] = value1;
}
return runner;

chess_game_over_update();