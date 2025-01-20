var dir = ChessSpellTarget.None;
switch (argument0)
{
	case ChessHeroPowerType.IronPickaxe:
		dir = ChessSpellTarget.FriendlyFamiliar;
		break;
}
return dir;