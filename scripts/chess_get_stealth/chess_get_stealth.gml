var undersize = false;
switch (argument0)
{
	case ChessType.MoonlightSensor:
	case ChessType.GravityBlock:
	case ChessType.SpikeBlock:
		undersize = true;
		break;
}
return undersize;