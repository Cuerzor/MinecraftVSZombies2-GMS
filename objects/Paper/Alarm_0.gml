character_init()
with Character{
switch (global.PaperType){
    case 1:case 3:
        villager = 1
    break;
    case 2:
        villager = 1
        orant = 1
    break;
	case 4:
        villager = 1;
        cuerzor = 1;
    break;
    case 14:
        villager = 1
        tokiko = 4
    break;
}
}
character_start(global.PaperType,0,1)