///@params side
///@param type
///@params [buffed_attack]
///@params [buffed_health]

if (argument_count < 2)
{
	show_error("hero_create() 中的参数数量小于2！", 0)
}
var side = argument[0],
	type = argument[1],
	startup = 1,
	buffed_attack = 0,
	buffed_health = 0;
if (argument_count > 2)
{
	buffed_attack = argument[2];
}
if (argument_count > 3)
{
	buffed_health = argument[3];
}

var chess = instance_create_depth(720 * (side != WeaponChess.own_side) +40, 320, 0, Hero);
with (chess)
{
	position_init(y+32,0)
	self.type = type;
	self.side = side;
	self.buffed_attack = buffed_attack;
	self.buffed_health = buffed_health;
	self.base_max_health = 30;
	self.max_health = self.base_max_health + self.buffed_health;
	self.current_health = self.max_health;
	self.attack_mode = ChessAttackMode.None;
	stealth = 0;
	race = hero_get_race(type);
}
return chess;
