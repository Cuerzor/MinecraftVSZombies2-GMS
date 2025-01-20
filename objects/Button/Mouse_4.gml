
enum ButtonType
{
	Yes = 0,
	No = 1,
	Confirm = 2,
	Retry = 3,
	BackToRoom = 4,
	Resume = 5,
	Menu = 6,
	Restart = 7,
	StartGame = 8,
	Back = 9,
	OK = 10,
	Rename = 11,
	Delete = 12,
	Continue = 13,
	ContinueGame = 14,
	Options = 15,
	MoreOptions = 16,
	SwitchTurn = 17,
	ViewField = 18
}

if clickable{
	audio_play_sound(sndClick,10,0)
	var dia;
	switch (type){

		//是
		case 0:obj.choice=1
			break;
		//否
		case 1:obj.choice=2
			break;

		//确定
		case 2:
		    with Goods stop=0
		    with Button stop=0
		    with obj instance_destroy()
		    instance_destroy()
			break;
		//再试一次
		case 3:
			room_restart()
			break;

		case 4:
			#region 返回
			if (instance_exists(WeaponChess))
			{
				if (!WeaponChess.game_over)
				{
					with instance_create_depth(camera_get_view_x(view_camera[0])+400-128,camera_get_view_y(view_camera[0])+300-64,-1010,Dialog)
					{
						type=3
						obj=other.id
					}
				}
				else
				{
					room_goto(get_last_map())
				}
			}
			else
			{
				var lastroom = get_last_map()
			    switch (returnRoom){
			        case lastroom:
			            if instance_exists(LevelMain){ 
			                if LevelMain.choosing=0 and !LevelMain.death and inLevel{
			                    with instance_create_depth(Camera.x-128,Camera.y-64,-1010,Dialog){
			                        type=3
			                        obj=other.id
			                    }
			                }else {
			                    if global.level<12{
									room_goto(get_last_map())
								}else{
									room_goto(roomMainMenu)
								}
							}
			            }
						else if (room == roomRumourCrusher)
						{
							if (!RumourCrusher.game_over)
							{
								with instance_create_depth(camera_get_view_x(view_camera[0])+400-128,camera_get_view_y(view_camera[0])+300-64,-1010,Dialog){
									type=3
									obj=other.id
								}
							}else{
								room_goto(get_last_map())
							}
						}
						else room_goto(get_last_map())
			        break;
        
			        case roomMainMenu:{
			            if inLevel{
			                dia=instance_create_depth(Camera.x-128,Camera.y-64,-1010,Dialog)
			                dia.type=2
			                dia.obj=id
			            }else room_goto(roomMainMenu)
			        }break;
        
			        default: room_goto(returnRoom);
			        break;
        
			    }
			}
			#endregion
			break;

		case 5:
			#region 回到游戏
			if (instance_exists(LevelMain))
			{
				resume()
			}
			else if (room == roomRumourCrusher)
			{
				mm_resume(music)
				RumourCrusher.pausing = false;
			}
			else if (instance_exists(WeaponChess))
			{
				WeaponChess.pausing = false;
			}
		    if instance_exists(MenuDialog) with MenuDialog instance_destroy()
		        instance_destroy()
			#endregion
			break;

		case 6:
			#region 菜单
			if (instance_exists(LevelMain))
			{
				if !LevelMain.snow_screen{
					LevelMain.pausing=2
					pause()
					instance_create_depth(Camera.x-160,Camera.y-160,-1000,MenuDialog)
				}
			}
			else if (room == roomRumourCrusher)
			{
				mm_pause(music)
				RumourCrusher.pausing = 1;
				audio_play_sound(sndPause,10,0)
				instance_create_depth(400-160,300-160,-1000,MenuDialog)
			}
			else if (instance_exists(WeaponChess) and WeaponChess.game_over = false)
			{
				WeaponChess.pausing = 1;
				instance_create_depth(400-160,300-160,-1000,MenuDialog)
			}
			#endregion
			break;
    
		//重新开始
		case 7:
		    dia=instance_create_depth(camera_get_view_x(view_camera[0])+400-128,camera_get_view_y(view_camera[0])+300-64,-1010,Dialog)
		    dia.type=5
		    dia.obj=id
			break;

		//开始摇滚吧！
		case 8:
			#region 开始摇滚吧！
		    var no_beater,
				no_producer=1,
				no_small_dispenser=1,
				no_upgrade_base,
				no_water_weapon=0,
				no_glowstone_dust=0,
	
			for (i=1;i<=4;i+=1){
				no_beater[i]=0
		    }
			for (i=1;i<=16;i+=1){
				no_upgrade_base[i]=0
		    }
	
	
			if EnemyController.GHOS=1 no_beater[1]=1
		    if EnemyController.CAVE=1 or EnemyController.MOTH=1 no_beater[2]=1
		    if EnemyController.GHAS=1 or EnemyController.CHAR=1 or EnemyController.ANUB=1 no_beater[3]=1
			if EnemyController.WICK=1 no_beater[4]=1
		    var i,no_base;
		    if LevelMain.stage=2 or LevelMain.stage=7 or LevelMain.stage=9{
		        if get_level_cards(2)>=1 no_water_weapon=1
		    }
		    with Card{
		        if choosing=2 or choosing=1{
					#region 针对性
		            //幽灵
		            if type=7 or type=10 or type == 18 no_beater[1]=0
					//低矮
		            if type == 5 or type=15 or type == 18 or type == 21 or type == 22 or type == 23 
					or type == 26 or type == 101
						no_beater[2]=0
					//飞行
		            if type=17 or type == 101 no_beater[3]=0
					//背后攻击
		            if type=31 no_beater[4]=0
					#endregion
					
					//生产者
		            if type=2 or (LevelMain.time=0 and type=6) no_producer=0
					//小型发射器
		            if LevelMain.time or type=5 no_small_dispenser=0
					//紫卡
		            if type=101 {
						//狙击发射器
		                no_upgrade_base[1]=1
		                with Card if type=1 no_upgrade_base[1]=0
		            }if type=102 {
						//反重力方块
		                no_upgrade_base[2]=1
		                with Card if type=15 no_upgrade_base[2]=0
		            }if type=103 {
						//金质投掷器
		                no_upgrade_base[3]=1
		                with Card if type=21 no_upgrade_base[3]=0
		            }if type=115 {
						//钻石尖刺
		                no_upgrade_base[15]=1
		                with Card if type=22 no_upgrade_base[15]=0
		            }
		            if type=13 or type=16 no_water_weapon=0
		            if LevelMain.time=1 and (type=5 or type=6 or type=10 or type=25) no_glowstone_dust=1
		        }
		    }
		    no_base =0
		    for (i=1;i<=16;i+=1){
		        if no_upgrade_base[i] {
		            no_base =1
		            break;
		        }
		    }
			var beater_ready = 1;
			for (i=1;i<=4;i+=1){
		        if no_beater[i] {
		            beater_ready = 0;
		            break;
		        }
		    }
			var is_endless = 0;
			with LevelMain if endless{
				is_endless = 1;
			}
		    if (beater_ready == 0 or no_producer or no_small_dispenser or no_base 
			or no_water_weapon or no_glowstone_dust) and is_endless = 0{
		        dia=instance_create_depth(Camera.x-128,Camera.y-64,-1010,Dialog)
		        dia.obj=id
				with dia{
					type = 7
					for(i=4;i>=1;i-=1){
						NoBeater[i]=no_beater[i]
					}
					NoProducer=no_producer
					NoSmallDispenser=no_small_dispenser
					for(i=16;i>=1;i-=1){
						NoUpgradeBase[i]=no_upgrade_base[i]
					}
					NoWaterWeapon=no_water_weapon
					NoGlowstoneDust=no_glowstone_dust
				}
		        Card.stop=1
		        Button.stop=1
		    }else 
				card_confirm();
		    stop=1
			#endregion
			break;

		//返回
		case 9:
			if room=roomMainMenu{
		        if instance_exists(MenuDialog) with MenuDialog instance_destroy()
		        instance_destroy()
		    }if instance_exists(Map){
		        //with LevelButton stop=0
		        if instance_exists(MenuDialog) with MenuDialog instance_destroy()
		        instance_destroy()
		        Map.stop=0
		    }
		break;

		//好
		case 10:
		        global.RunningPlayer=obj.player[obj.choosing]
		        save_write_users(UsersSave.RunningPlayer,global.RunningPlayer)
		        save_load_users()
		        save_load_user()
		        room_restart()
    
		break;
		//重命名
		case 11:
		    write_name(2,obj.player[obj.choosing])
		break;

		//删除
		case 12:
		    dia=instance_create_depth(272,236,-1010,Dialog)
		    dia.type=6
		    dia.obj=id
		break;

		//继续
		case 13: Paper.exe=1
		break;

		//继续游戏
		case 14:
		    if LevelMain.delete_save = 1 {
				file_delete(get_save_path(global.level))
			}else LevelMain.delete_save = 1
		    with ContinueDialog instance_destroy()
		    resume();
		    LevelMain.Loading=0
		    instance_destroy()
		break;

		//选项
		case 15:
		    switch (option){
		        //消耗品即时激活
		        case 1:
		            global.InstantActivation=!global.InstantActivation
		            save_write_user(userPath, UserSave.InstantActivation,global.InstantActivation)
		        break;
        
		        //启用光效
		        case 2:
		            global.AllowLighting=!global.AllowLighting
		            save_write_users(UsersSave.AllowLighting,global.AllowLighting)
		        break;
        
		        //全屏
		        case 3:
		            global.Fullscreen=!global.Fullscreen
		            window_set_fullscreen(global.Fullscreen)
		            Capiton.alarm[0]=2
		            save_write_users(UsersSave.Fullscreen,global.Fullscreen)
		        break;
        
		        //动态效果
		        case 4:
		            global.DynamicEffect=!global.DynamicEffect
		            save_write_users(UsersSave.DynamicEffect,global.DynamicEffect)
		        break;
		
				//难度
		        case 5:
		            global.Difficulty+=1
					if global.Difficulty > game_difficulty.Hard{
						global.Difficulty = game_difficulty.Easy
					}
					with LevelMain {
						if EnemyController.total_rounds == 0
							difficulty = global.Difficulty
					}
		            save_write_users(UsersSave.Difficulty,global.Difficulty)
		        break;
		    }
		break;

		//更多选项...
		case 16:
			dia=instance_create_depth(camera_get_view_x(view_camera[0])+400-160,camera_get_view_y(view_camera[0])+300-160,-1010,MoreOptionsDialog)
		    dia.obj=id
			break;
		
		//切换回合
		case 17:
			if (!WeaponChess.game_over)
			{
				chess_switch_turn()
				WeaponChess.display_current_side = WeaponChess.current_side;
			}
			break;
			
		
		case ButtonType.ViewField:
			#region 查看战场
			if (!CardChooser.viewing_field)
			{
				CardChooser.viewing_field = true;
				camera_move(30,CameraMode.ViewField);
			}
			break;
			#endregion
	}
}