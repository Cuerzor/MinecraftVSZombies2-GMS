if pausing exit;

music_stop_all()

var current_level = code_to_level(global.level),
	current_chapter = code_to_chapter(global.level);

with Item if object_index!=ClearItem event_perform(ev_mouse,ev_left_press)
if get_next_level(current_chapter)<=current_level{
    if global.level!=1.09 and global.level!=1.10
        global.Plot=global.level
}

pausable = 0
if LevelMain.clear=0{
    if sprite_index=sprMoneyChest {
        if is_money_chest {
			var dir,number;
			dir = 0
			if (LevelMain.difficulty == game_difficulty.Easy){
				number = 2
			}else if (LevelMain.difficulty == game_difficulty.Normal){
				number = 5
			}else if (LevelMain.difficulty == game_difficulty.Hard){
				number = 1
			}
			
            repeat number{
                dir+=180/(number+1)
				var money_type = 1;
				if (LevelMain.difficulty == game_difficulty.Hard)
					money_type = 2;
				collected_money_create(x, y, money_type, dir, 21);
            }
        }
    }else{
		//困难难度获得五个红宝石
		if (LevelMain.difficulty == game_difficulty.Hard and global.MoneyFound){
			var dir;
			dir = 0
			repeat 5{
                dir+=180/(5+1)
                collected_money_create(x, y, 1, dir, 21);
            }
		}
	
	}
    if current_level!=10 and global.level!=0 or get_next_level(current_chapter)>current_level
        LevelMain.clear=1
    else {
        LevelMain.clear = 2
        if global.level = 2.10 LevelMain.warp_alpha=-1.5
        instance_destroy()
    }
    
    if current_level == 11 and get_next_level(current_chapter)<=current_level 
	or global.level == 0{
        if get_next_level(current_chapter + 1)<1 {
			global.ClearedLevels ++;
            save_write_user(userPath, UserSave.ClearedLevels,global.ClearedLevels)
        }
    }
    
    audio_play_sound(sndPick,10,0)
    moving=1
    character_start_timer = 180;
    
    if current_level != 11{
    
    if get_next_level(current_chapter)<current_level+1 {
        global.ClearedLevels ++;
        save_write_user(userPath, UserSave.ClearedLevels,global.ClearedLevels)
        if current_level <10 {
			if (current_level != 5)
			{
				global.Cards++;
			}
            save_write_user(userPath, UserSave.Cards,global.Cards)
            
			if (global.level=1.05 and global.AlmanacFound=0)
			{
				global.AlmanacFound=1
				save_write_user(userPath, UserSave.AlmanacFound,global.AlmanacFound)
			}
			if (global.level=2.05 and global.StoreFound=0)
			{
				global.StoreFound=1
				save_write_user(userPath, UserSave.StoreFound,global.StoreFound)
			}
			if (global.level == 3.05){
                global.Taboo[14]=1
                save_write_user(userPath, UserSave.Taboo15,global.Taboo[14])
                global.StoreLevel=1
                save_write_user(userPath, UserSave.StoreLevel,global.StoreLevel)
                global.LevelLocked=1
                save_write_user(userPath, UserSave.LevelLocked,1)
                global.KourindouPlot = 1
                save_write_user(userPath, UserSave.KourindouPlot,1)
            }
			if (global.level == 3.09 or global.level == 4.09) {
				global.LevelLocked=1
                save_write_user(userPath, UserSave.LevelLocked,1)
			}
			if global.level=4.05 {    
				global.CommandBlockGot=1
                save_write_user(userPath, UserSave.CommandBlockGot,global.CommandBlockGot)
				global.StoreLevel=2
                save_write_user(userPath, UserSave.StoreLevel,global.StoreLevel)
                global.LevelLocked=1
                save_write_user(userPath, UserSave.LevelLocked,global.LevelLocked)
                global.KourindouPlot = 2
                save_write_user(userPath, UserSave.KourindouPlot,global.KourindouPlot)
            }
        }
    }
    
    }

	var ps;
	ps=part_system_create()
	part_system_depth(ps,depth-0.01)
	part_particles_create(ps,x,y,global.partStar,30)
	ps_destroy(ps)



	if sprite_index!=sprDreamKey {
		if LevelMain.nightmare audio_play_sound(sndAgony,10,0)
		else audio_play_sound(sndWinMusic,10,0) 
	}else audio_play_sound(sndFinalItem,10,0)

	with Character{
		character_init()
		switch global.level{
		    case 1.05:case 1.11:villager=1;orant=1
		    break;
		    case 3.04:villager=1;raiko=1
		    break;
			case 3.07:villager=1;sekibanki=6
		    break;
			case 3.09:villager=1;cuerzor=5
		    break;
		    default:villager=1
		    break;
		}
	}




}

