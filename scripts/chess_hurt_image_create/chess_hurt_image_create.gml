/// @params owner
/// @params damage
var owner = argument0,xx = owner.x,yy = owner.y,damage = argument1;
with (instance_create_depth(xx,yy,-800,ChessHurtImage))
{
	self.damage = damage;
	self.owner = owner;
}