///@params type
///@params rank
///@params row
///@params side
///@params [startup]
///@params [buffed_attack]
///@params [buffed_health]

//if (WeaponChess.game_over)
//{
//	exit;
//}
if (argument_count < 4)
{
	show_error("familiar_create() 中的参数数量小于4！", 0)
}
var type = argument[0],
	rank = argument[1],
	row = argument[2],
	side = argument[3],
	startup = 1,
	buffed_attack = 0,
	buffed_health = 0;
if (argument_count > 4)
{
	startup = argument[4];
}
if (argument_count > 5)
{
	buffed_attack = argument[5];
}
if (argument_count > 6)
{
	buffed_health = argument[6];
}

var chess = instance_create_depth(40 + rank*80, ((8 - WeaponChess.row_count) * 40) + (row-1) * 80 + 40, 0, Familiar);
with (chess)
{
	position_init(y+32,0)
	self.type = type;
	self.row = row;
	self.rank = rank;
	self.side = side;
	if (buffed_attack!=0)
	{
		chess_buff(id,ChessAttribute.Attack,buffed_attack)
	}
	if (buffed_health!=0)
	{
		chess_buff(id,ChessAttribute.Health,buffed_health)
	}
	self.base_attack = chess_get_attack(type);
	self.attack = self.base_attack + self.buffed_attack;
	self.base_max_health = chess_get_health(type);
	self.max_health = self.base_max_health + self.buffed_health;
	self.current_health = self.max_health;
	self.attack_mode = chess_get_attack_mode(type);
	range = chess_get_range(type);
	range_shape = chess_get_range_shape(type);
	pounce_granted = chess_get_pounce(type);
	taunt_granted = chess_get_taunt(type);
	mirror_shield_granted = chess_get_mirror_shield(type);
	stealth = chess_get_stealth(type);
	race = familiar_get_race(type)
	familiar_init()
}

chess_ongoing_update()
chess_game_over_update();
return chess;
