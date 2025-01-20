/// @param card

switch (argument0)
{
	case RumourCardType.NewspaperOfTheif:
		return RumourDetailsType.NewspaperOfTheif;
		break;
		
	case RumourCardType.Chisel:
		return RumourDetailsType.TrueChisel;
		break;
}

return RumourDetailsType.None;