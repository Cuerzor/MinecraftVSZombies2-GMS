switch (type)
{
	case ChessType.Furnace:
		chess_add_effect(id, ChessAction.GainEnergy, ChessEvent.YourTurnStart, ChessTarget.Heroes, ChessTargetModifier.Self, 25)
		break;
	case ChessType.SmallDispenser:
		range = 3;
		break;
	case ChessType.MoonlightSensor:
		var gainer = chess_add_effect(id, ChessAction.GainEnergy, ChessEvent.YourTurnStart, ChessTarget.Heroes, ChessTargetModifier.Self, 15)
		var changer = chess_add_effect(id, ChessAction.SensorYieldUp, ChessEvent.YourTurnStart, gainer, ChessTargetModifier.Self, 0)
		with (changer)
		{
			animation = ChessAnimation.MoonPhase;
		}
		break;
	case ChessType.Glowstone:
		chess_add_effect(id, ChessAction.GainAbility, ChessEvent.Ongoing, ChessTarget.Familiars, ChessTargetModifier.Surrounding, ChessAttribute.MirrorShield)
		chess_add_effect(id, ChessAction.DestroyAbility, ChessEvent.Ongoing, ChessTarget.Familiars, ChessTargetModifier.Surrounding, ChessAttribute.Stealth)
		break;
}