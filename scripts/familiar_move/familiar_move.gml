/// @param chess
/// @param rank
/// @param row
var chess = argument0,
	rank = argument1,
	row = argument2;

if (WeaponChess.game_over)
	exit;

chess.attack_times ++;
chess_animate(-210,ChessAnimation.MeleeMotion,chess.image,noone,rank * 80 + 40,row * 80-8  + 40 * (8 - WeaponChess.row_count));

chess.x = rank * 80 + 40
chess.z = row * 80-8  + 40 * (8 - WeaponChess.row_count);
chess.rank = rank;
chess.row = row;
familiar_detect_place(chess);
chess_ongoing_update();

chess_game_over_update();