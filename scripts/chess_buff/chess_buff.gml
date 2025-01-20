/// @param chess
/// @param type
/// @param value

var chess = argument0, type = argument1, value = argument2;

if (WeaponChess.game_over)
	exit;
with (chess)
{
	var list = ds_list_create();
	ds_list_add(list, type);
	ds_list_add(list, value);
	ds_list_add(buffers, list);
	ds_list_mark_as_list(buffers, ds_list_find_index(buffers, list));
}
/*
with (instance_create_depth(0, 0, 0, ChessBuff))
{
	owner = chess;
	buff_type = type;
	self.value = value;
}*/
chess_game_over_update();