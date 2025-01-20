enum ChessAction
{
	None,
	GainEnergy,
	GainAbility,
	PassLoadtime,
	DealDamage,
	RestoreHealth,
	DestroyCharacter,
	ChangeCard,
	ChangeFamiliarPosition,
	SensorYieldUp,
	DestroyAbility
}
action = ChessAction.None;
enum ChessEvent
{
	None,
	YourTurnStart,
	EachTurnStart,
	YourTurnEnd,
	EachTurnEnd,
	DamageDealt,
	DamageTaken,
	Ongoing
}
event = ChessEvent.None;
owner = noone;
target = ChessTarget.None;
target_modifier = ChessTargetModifier.All;
target_chess = noone;
target_number = 127;
attacked_chess = noone;
value[0] = 0;
value[1] = 0;
previous_value[0]=0;
previous_value[1]=0;
animation = ChessAnimation.None;
animation_subject = noone;

