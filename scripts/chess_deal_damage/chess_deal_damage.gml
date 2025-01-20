/// @param dealer
/// @param chess
/// @param damage
/// @param animator
var dealer = argument0, chess = argument1, damage = argument2, animator = argument3;

if (WeaponChess.game_over)
	exit;

with (dealer)
{
	/*with (ChessBuff)
	{
		if (owner == other.id and buff_type == ChessAttribute.Stealth)
		{
			instance_destroy()
		}
	}*/
	for (var index = 0; index < ds_list_size(buffers);index++)
	{
		var list = ds_list_find_value(buffers,index),
			type = ds_list_find_value(list,0),
			val = ds_list_find_value(list,1);
		if (type == ChessAttribute.Stealth)
		{
			ds_list_delete(buffers,index)
		}
	}
	
}
with (chess)
{
	
	current_health -= damage;
	if (object_index != Hero)
	{
		if (current_health <= 0)
		{
			chess_destroy(1)
		}
	}
}

chess_game_over_update();