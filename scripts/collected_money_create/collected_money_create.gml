/// @param x
/// @param y
/// @param type
/// @param direction
/// @param collect_timer

var FKM;
FKM=instance_create_depth(argument0,argument1,-800,CollectedMoney)
switch (argument2)
{
	case 0: 
		FKM.sprite_index=sprEmerald;
		global.Money += 10;
		break;
	case 1: 
		FKM.sprite_index=sprRuby;
		global.Money += 50;
		break;
	case 2: 
		FKM.sprite_index=sprDiamond;
		global.Money += 1000;
		break;
}
Wallet.display_timer=150
global.Money=min(global.Money,999990)
save_write_user(userPath, UserSave.Money,global.Money)

FKM.dir = argument3;
FKM.collect_timer = argument4;