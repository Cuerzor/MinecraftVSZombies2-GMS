/// @param target_type
/// @param modifier
/// @param runner
/// @param chess
var target_type = argument0,
	modifier = argument1,
	runner = argument2,
	chess = argument3,
	targets,
	target_number = 0;
targets[target_number] = noone;
switch (target_type)
{
	case ChessTarget.Self:
		targets[target_number] = chess;
		target_number ++;
		if (target_number >= runner.target_number)
			return targets;
		break;
				
	case ChessTarget.AttackTarget:
		targets[target_number] = runner.attacked_chess;
		target_number = array_length_1d(targets)
		if (target_number >= runner.target_number)
			return targets;
		break;
				
	case ChessTarget.Characters:
		targets = chess_select_target_characters(modifier,runner,chess)
		target_number = array_length_1d(targets)
		if (target_number >= runner.target_number)
			return targets;
		break;
				
	case ChessTarget.Familiars:
		targets = chess_select_target_familiars(modifier,runner,chess)
		target_number = array_length_1d(targets)
		if (target_number >= runner.target_number)
			return targets;
		break;
				
	case ChessTarget.Heroes:
		targets = chess_select_target_heroes(modifier,runner,chess)
		target_number = array_length_1d(targets)
		if (target_number >= runner.target_number)
			return targets;
		break;
	
	default:
		targets[target_number] = target_type;
		target_number ++;
		if (target_number >= runner.target_number)
			return targets;
		break;
}
return targets;