/// @param x
/// @param y
/// @param order

var xx = argument0,yy = argument1,ordr = argument2;

var wpn = instance_create_depth(xx,yy,-821,ChessCard);
with (wpn)
{
	
	order = ordr;
	var side = WeaponChess.own_side,
		type = WeaponChess.chess_card_type[side,order];
	self.type = type;
	attack_mode = chess_get_attack_mode(type);
	buffed_attack		= WeaponChess.chess_card_buffed_attack[side,order];
	buffed_health		= WeaponChess.chess_card_buffed_health[side,order];
	buffed_price		= WeaponChess.chess_card_buffed_price[side,order];
	buffed_load_time	= WeaponChess.chess_card_buffed_load_time[side,order];
	command				= WeaponChess.chess_card_command[side,order];
	original_price		= chess_get_price(type);
	base_attack			= chess_get_attack(type);
	base_health			= chess_get_health(type);
	base_load_time		= chess_get_loadtime(type);
}
return wpn;