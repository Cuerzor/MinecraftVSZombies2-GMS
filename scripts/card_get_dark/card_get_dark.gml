//Environment About
//Field Exists
var LandExists,AirExists,WaterExists,value;
value=0
LandExists=1
WaterExists=0
AirExists=0

switch (LevelMain.stage){
    case 2: WaterExists=1
    break;
	case 7: WaterExists=1
    break;
}
if LevelMain.choosing{
    switch argument0{
    //Night Weapons
    case 5:case 6:case 10:case 25:if LevelMain.time=1 value=1
    break;
    //Water Weapons
    case 13:case 16: if !WaterExists value=1
    break;
    //Land Only Weapons
    case 4: case 15: case 22: case 23: case 24: case 33: case 103: case 115:  if !LandExists value=1
    break;
    //Other
    //Glowstone
    case 7: if (LevelMain.time == 1)  value=1
    break;
	//Devourer
	case 32: if (LevelMain.stage != 4)  value=1
    break;
    }
}
return value;
