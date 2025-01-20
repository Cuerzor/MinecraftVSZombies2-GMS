/// @param attacker
/// @param defender
var spell_type = argument0,
	target = argument1,
	attackable = false;

var stealth_able = !(target.stealth and target.side != WeaponChess.current_side);
if (!target.mirror_shield and stealth_able)
{
	if (target.object_index == Familiar and (chess_spell_target(spell_type) == ChessSpellTarget.AllFamiliar
	or (chess_spell_target(spell_type) == ChessSpellTarget.FriendlyFamiliar and target.side == WeaponChess.current_side)
	or (chess_spell_target(spell_type) == ChessSpellTarget.EnemyFamiliar and target.side != WeaponChess.current_side)))
	{
		attackable = true;
	}
}
return attackable;