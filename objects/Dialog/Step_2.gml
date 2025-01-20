var i;

if type=0{
    if choice=1 {
        with Character{
            order=5
            bubble_xscale=0
            bubble_yscale=0
        }
        audio_play_sound(sndSc1,10,0)
        instance_destroy()
        LevelMain.rsw=0
    }if choice=2 {
        with Character{
            order=6
            bubble_xscale=0
            bubble_yscale=0
        }
        audio_play_sound(sndSc1,10,0)
        instance_destroy()
    }
}


if type=2 or type=3{
    if choice=1{
		part_system_clear(global.ps_above)
		if (instance_exists(WeaponChess))
		{
            switch (WeaponChess.level)
			{
				case 1: room_goto(roomMausoleumMap); break;
			}
		}
		else if (room == roomRumourCrusher)
		{
            switch (global.CrusherLevel)
			{
				case 1: room_goto(roomTeruharijouMap); break;
				case 2: room_goto(roomMausoleumMap); break;
			}
		}
		else
		{
	        LevelMain.MusicVolume=mm_get_volume(music)
	        if LevelMain.choosing=0{
	            with MenuDialog instance_destroy()
	            with Dialog instance_destroy()
	            with Button3 instance_destroy()
				with Button5 instance_destroy()
	            with Button2 if type != 8 instance_destroy()
				with Scroll instance_destroy()
            
	            if LevelMain.stage!= 13 and global.level!= -1{
					directory_create(working_directory+"\\saves")
	                //game_save(get_save_path(global.level))
					level_save(get_save_path(global.level))
	            }
	        }
		
            
            if global.level <= 0 or global.level >13 room_goto(roomMainMenu);
			switch (code_to_chapter(global.level)) 
			{
				case 1: room_goto(roomHalloweenMap); break;
				case 2: room_goto(roomDreamlandMap); break;
				case 3: room_goto(roomTeruharijouMap); break;
				case 4: room_goto(roomMausoleumMap); break;
				
				default: room_goto(roomMainMenu); break;
			}
		}
    }
    if choice=2{
        with FirstDialog stop=0
        instance_destroy()
        
    }
}if type=4{
    if choice=1{
        if global.Money>=750 {
            Character.order=7
            global.Money-=750
            Wallet.FMoney=global.Money
            
            save_write_user(userPath, UserSave.Money,global.Money)
            
            
            audio_play_sound(sndSc1,10,0)
            global.CardSlots=7
            
            save_write_user(userPath, UserSave.CardSlots,global.CardSlots)
        }else{
            Character.order=9
            audio_play_sound(sndShort2,10,0)
        }
        instance_destroy()
        with button[2] instance_destroy()
        with button[3] instance_destroy()
        Wallet.display_timer=60
    }
    if choice=2{
        if global.Money >= 750{
            Character.order=8
            audio_play_sound(sndShort3,10,0)
        }else{
            Character.order=10
            audio_play_sound(sndShort3,10,0)
        }
        instance_destroy()
        with button[2] instance_destroy()
        with button[3] instance_destroy()
        
    }
}
//重新开始
if type=5{
    if choice=1{
		if (room == roomRumourCrusher or instance_exists(WeaponChess))
		{
		}
		else{
			if file_exists(get_save_path(global.level))
				file_delete(get_save_path(global.level))
			part_system_clear(global.ps_above)
		}
        music_stop_all()
        room_restart()
        ps_clear()
    }
    if choice=2{
        with FirstDialog stop=0
        instance_destroy()
        
    }
}
//删除存档
if type=6{
    if choice=1{
        MenuDialog.stop=0
        with MenuDialog {
            file_delete("user_"+string(player[choosing])+".dat")
            
            
            var dir,str;
            dir=working_directory+"\\saves\\"
            str=""
            str=file_find_first(dir+"*.dat",0)
            while(str!=""){
                if string_count("game"+string(player[choosing]),str)>0{
                    file_delete(dir+str)
                }
                str=file_find_next()
            }
            file_find_close()
            
            save_load_users()
            choosing=1
            if global.RunningPlayer=player[choosing]{
                for(i=choosing+1; i <= 255;i+=1){
					if file_exists("user_"+string(i)+".dat")
					{
	                    global.RunningPlayer=i
						save_write_users(UsersSave.RunningPlayer,global.RunningPlayer)
						break;
					}
                }
            }
			user_path_update()
			save_load_user()
			room_restart()
        }
        
        
        with MainMenu event_perform(ev_create,0)
        Adventure.stop=1
        instance_destroy()
    }
    if choice=2{
        with FirstDialog stop=0
        instance_destroy()
        
    }
}

//No Carrying
if type=7{

    if choice=1{
		switch subtype{
            case 1:NoBeater[category]=0
            break;
            case 2:NoProducer=0
            break;
            case 3:NoSmallDispenser=0
            break;
            case 4:NoUpgradeBase[category]=0
            break;
            case 5:NoWaterWeapon=0
            break;
            case 6:NoGlowstoneDust=0
            break;
        }
		
        
        choice=0
    }
    if choice=2{
        Card.stop=0
        Button.stop=0
        instance_destroy()
    }
}

//Store
if type =9{
    if choice=1{
        global.Money-=price
        Wallet.FMoney=global.Money
        save_write_user(userPath, UserSave.Money,global.Money)
        
        if goods=1{
            global.CardSlots+=1
            save_write_user(userPath, UserSave.CardSlots,global.CardSlots)
        }if goods=2{
            global.StarShardSlots+=1
            save_write_user(userPath, UserSave.StarShardSlots,global.StarShardSlots)
        }
		if goods=3{
            global.ObsidianFirstAidGot = true;
            save_write_user(userPath, UserSave.ObsidianFirstAidGot,global.ObsidianFirstAidGot)
        }
		if goods>=5 and goods<=12{
            global.Taboo[goods-5]=1
            save_write_user(userPath,UserSave.Taboo1+goods-5,global.Taboo[goods-5])
        }
        Goods.stop=0
        Button.stop=0
        instance_destroy()
    }
    if choice=2{
        Goods.stop=0
        Button.stop=0
        instance_destroy()
        
    }
}
// 结束游戏
if type=10{
    if choice=1 {
        game_end()
    }if choice=2 {
        instance_destroy()
    }
}

