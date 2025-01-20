var dir = ChessSpellTarget.None;
switch (argument0)
{
	case ChessType.MineTNT:
		dir = ChessSpellTarget.Place;
		break;
		
	case ChessType.DreamSilk:
		dir = ChessSpellTarget.FriendlyFamiliar;
		break;
	
	case ChessType.VortexHopper:
	case ChessType.GoldenApple:
	case ChessType.StoneFence:
	case ChessType.Devourer:
		dir = ChessSpellTarget.AllFamiliar;
		break;
}
return dir;