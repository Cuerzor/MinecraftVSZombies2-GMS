/// @param attacker
/// @param defender
var power_type = argument0,
	target = argument1,
	usable = false;

var stealth_able = !(target.stealth and target.side != WeaponChess.current_side);
if (!target.mirror_shield and stealth_able)
{
	if (target.object_index == Familiar and (chess_power_target(power_type) == ChessSpellTarget.AllFamiliar
	or (chess_power_target(power_type) == ChessSpellTarget.FriendlyFamiliar and target.side == WeaponChess.current_side)
	or (chess_power_target(power_type) == ChessSpellTarget.EnemyFamiliar and target.side != WeaponChess.current_side)))
	{
		usable = true;
	}
}
return usable;