/// @param attacker
/// @param defender
var power_type = argument0,
	target = argument1;

var stealth_able = !(target.stealth and target.side != WeaponChess.current_side);
if (target.mirror_shield)
{
	return ChessAdvice.MirrorShielded;
}
if (!stealth_able)
{
	return ChessAdvice.Stealth;
}

if (target.object_index == Familiar)
{
	if (chess_power_target(power_type) == ChessSpellTarget.FriendlyFamiliar)
	{
		if (target.side != WeaponChess.current_side)
			return ChessAdvice.ChooseAFriendlyFamilar;
	}
	if (chess_power_target(power_type) == ChessSpellTarget.EnemyFamiliar)
	{
		if (target.side == WeaponChess.current_side)
			return ChessAdvice.ChooseAnEnemyFamiliar;
	}
}
else
{
	return ChessAdvice.ChooseAFamiliar;
}

return ChessAdvice.Unknown;