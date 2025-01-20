/// @param attacker
/// @param defender

var attacker = argument0, defender = argument1,attacker_damage = attacker.attack,defender_damage = defender.attack;

if (WeaponChess.game_over)
	exit;
var animator = noone;
if (attacker.attack_mode == ChessAttackMode.Ranger)
{
	animator = chess_animate(-810,ChessAnimation.AttackRanger,attacker.image,defender.image,attacker_damage,defender_damage)
}
if (attacker.attack_mode == ChessAttackMode.Melee)
{
	var def_damage = defender_damage;
	if (defender_damage = 0 or attacker.attack_mode != defender.attack_mode)
		def_damage = 0.01;
	animator = chess_animate(-810,ChessAnimation.AttackMelee,attacker.image,defender.image,attacker_damage,def_damage)
}

attacker.attack_times ++;
if (attacker.attack_mode == ChessAttackMode.Melee and attacker.attack_mode == defender.attack_mode)
{
	chess_deal_damage(attacker,defender,attacker_damage,animator);
	chess_deal_damage(defender,attacker,defender_damage,animator);
}
else
{
	chess_deal_damage(attacker,defender,attacker_damage,animator);
}

chess_game_over_update();