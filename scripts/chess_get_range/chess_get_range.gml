var range = 9;
switch (argument0)
{
	case ChessType.Impiston:
	case ChessType.TNT: 
	case ChessType.Magichest:
	case ChessType.GravitationBomb:
		range = 1; 
		break;
		
	case ChessType.TeslaCoil:
		range = 2; 
		break;
}
return range;