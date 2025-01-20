/// @description 对话人物初始化

var lvl = global.level;

hide_gui()

if lvl!=22 choosing=1

if (level_has_plot(lvl)){
    alarm[1]=60
    character_init()
    with Character{
        switch (lvl){
            case 1.03 :case 1.08:
                villager=1
                orant=1
				break;
            
            case 2.02:
                villager=1
                doremy=1
				break;
            
            case 2.08:case 2.11:
                villager=1
                doremy=5
				break;
            
            case 3.05:
                cuerzor =1
				break;
			
			case 3.07:case 3.11:
                sekibanki =1
				break;
			
			case 3.08:
                raiko =1;raiko_position=-1; cuerzor=1;
				break;
			
			case 3.09:
				villager=1
                sekibanki =4
				break;
			
			case 4.01:
				villager=1;
                villager_position=1;
				miko = 1;
				miko_position = -1;
				break;
				
			case 4.02: case 4.05:
				miko = 1;
				break;
				
			case 4.03:
				futo = 1;
				toziko = 1;
				toziko_position = -1;
				break;
			
			case 4.08:
				miko = 1;
				cuerzor = 1;
				miko_position = -1;
				break;
			
			case 4.09:
				miko = 1;
				break;
            
            default :
                villager=1
				break;
        }
    }
}
else
{
    camera_move(30,1)
	enemy_controller_preview_enemies();
}