///@params type
///@param owner

var type = argument0,
	owner = argument1;

var chess = instance_create_depth(720 * (owner.side != WeaponChess.own_side) +40, 220, 0, HeroPower);
with (chess)
{
	self.type = type;
	self.owner = owner;
	self.base_cost = chess_get_power_cost(type);
	self.buffed_cost = buffed_cost;
	self.cost = base_cost + buffed_cost;
}
return chess;
