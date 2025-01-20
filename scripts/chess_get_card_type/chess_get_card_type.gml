var type = ChessCardType.Familiar;

switch (argument0)
{
	case ChessType.MineTNT:
	case ChessType.VortexHopper:
	case ChessType.GoldenApple:
	case ChessType.StoneFence:
	case ChessType.Devourer:
		type = ChessCardType.Spell;
		break;
}

return type;