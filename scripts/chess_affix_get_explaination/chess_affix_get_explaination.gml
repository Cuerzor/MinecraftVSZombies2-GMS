var newstr = "";
switch (argument0) 
{
	case "{POUNCE}":
		newstr = strChessPounceExplaination;
		break;
	case "{TAUNT}":
		newstr = strChessTauntExplaination;
		break;
	case "{STEALTH}":
		newstr = strChessStealthExplaination;
		break;
	case "{NOCTURNAL}":
		newstr = strChessNocturnalExplaination;
		break;
	case "{INFILTRATION}":
		newstr = strChessInfiltrationExplaination;
		break;
	case "{SPECIAL_ATTACK}":
		newstr = strChessSpecialAttackExplaination;
		break;
	case "{AQUATIC}":
		newstr = strChessAquaticExplaination;
		break;
	case "{TERRESTRIAL}":
		newstr = strChessTerrestrialExplaination;
		break;
	case "{AMPHIBIOUS}":
		newstr = strChessAmphibiousExplaination;
		break;
	case "{STARTUP}":
		newstr = strChessStartupExplaination;
		break;
	case "{DEATHWORDS}":
		newstr = strChessDeathwordsExplaination;
		break;
	case "{FREEZE}":
		newstr = strChessFreezeExplaination;
		break;
	case "{SEAL}":
		newstr = strChessSealExplaination;
		break;
	case "{PETRIFY}":
		newstr = strChessPetrifyExplaination;
		break;
	case "{MIRROR_SHIELD}":
		newstr = strChessMirrorShieldExplaination;
		break;
}
return newstr;