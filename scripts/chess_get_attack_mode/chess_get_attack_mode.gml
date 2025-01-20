var mode = ChessAttackMode.None;

switch (argument0)
{
	case ChessType.Dispenser:
	case ChessType.SmallDispenser:
	case ChessType.SoulForge:
	case ChessType.Silvenser:
	case ChessType.Drivenser:
	case ChessType.Pistenser:
	case ChessType.Totenser:
	case ChessType.WoodenDropper:
	case ChessType.StoneDropper:
	case ChessType.NoteBlock:
	case ChessType.Doublenser:
		mode = ChessAttackMode.Ranger;
		break;
	
	case ChessType.Impiston:
	case ChessType.SpikeBlock:
		mode = ChessAttackMode.Melee;
		break;
	
	
	case ChessType.TNT:
	case ChessType.Magichest:
	case ChessType.GravitationBomb:
		mode = ChessAttackMode.Destruction;
		break;
	
	case ChessType.TeslaCoil:
		mode = ChessAttackMode.Special;
		break;
}
return mode;