var type = ChessRangeShape.OneInCircle;
switch (argument0)
{
	//前方
	case ChessType.Dispenser: 
	case ChessType.SmallDispenser: 
	case ChessType.SoulForge: 
	case ChessType.Silvenser:
	case ChessType.Magichest:
	case ChessType.Drivenser: 
	case ChessType.Pistenser: 
	case ChessType.Totenser:
	case ChessType.WoodenDropper: 
	case ChessType.StoneDropper: 
	case ChessType.NoteBlock: 
		type = ChessRangeShape.Ahead; 
		break;
		
	case ChessType.Doublenser:
		type = ChessRangeShape.AheadOrRear;
		break;
	
	//圆形之一
	case ChessType.Impiston:
	case ChessType.TeslaCoil:
		type = ChessRangeShape.OneInCircle; 
		break;
	
	//圆形
	case ChessType.TNT: 
	case ChessType.GravitationBomb:
		type = ChessRangeShape.Circle; 
		break;
}
return type;