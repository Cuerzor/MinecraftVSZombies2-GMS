var newstr = "";
switch (argument0) 
{
	case "{POUNCE}":
		newstr = strChessPounce;
		break;
	case "{TAUNT}":
		newstr = strChessTaunt;
		break;
	case "{STEALTH}":
		newstr = strChessStealth;
		break;
	case "{NOCTURNAL}":
		newstr = strChessNocturnal;
		break;
	case "{INFILTRATION}":
		newstr = strChessInfiltration;
		break;
	case "{SPECIAL_ATTACK}":
		newstr = strChessSpecialAttack;
		break;
	case "{AQUATIC}":
		newstr = strChessAquatic;
		break;
	case "{TERRESTRIAL}":
		newstr = strChessTerrestrial;
		break;
	case "{AMPHIBIOUS}":
		newstr = strChessAmphibious;
		break;
	case "{STARTUP}":
		newstr = strChessStartup;
		break;
	case "{DEATHWORDS}":
		newstr = strChessDeathwords;
		break;
	case "{FREEZE}":
		newstr = strChessFreeze;
		break;
	case "{SEAL}":
		newstr = strChessSeal;
		break;
	case "{PETRIFY}":
		newstr = strChessPetrify;
		break;
	case "{MIRROR_SHIELD}":
		newstr = strChessMirrorShield;
		break;
}
return newstr;