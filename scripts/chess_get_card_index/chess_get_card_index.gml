var index = ChessCardIndex.Neutral;
switch (argument0)
{
	case ChessType.MineTNT:
	case ChessType.Drivenser:
	case ChessType.Devourer:
		index = ChessCardIndex.Mechanist;
		break;
		
	case ChessType.SoulForge:
		index = ChessCardIndex.Warlock;
		break;
}
return index;