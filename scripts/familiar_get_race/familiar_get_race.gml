var type = ChessRace.None;
switch (argument0)
{
	case ChessType.Dispenser:
	case ChessType.SmallDispenser:
	case ChessType.MoonlightSensor:
	case ChessType.Impiston:
	case ChessType.Silvenser:
	case ChessType.Drivenser:
	case ChessType.Pistenser:
	case ChessType.Totenser:
	case ChessType.WoodenDropper:
	case ChessType.StoneDropper:
	case ChessType.TeslaCoil:
	case ChessType.NoteBlock:
	case ChessType.Doublenser:
		type = ChessRace.Mech;
		break;
}
return type;