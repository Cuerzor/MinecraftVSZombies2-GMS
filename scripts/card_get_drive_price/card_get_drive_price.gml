/// @param type

var Dprc;
Dprc=0

switch argument0{
	case 9: case 30: Dprc=25 break;
	case 24: Dprc=75 break;
}

if instance_exists(LevelMain){
	if (LevelMain.difficulty == game_difficulty.Easy){
		Dprc=0
	}
}



return Dprc;
