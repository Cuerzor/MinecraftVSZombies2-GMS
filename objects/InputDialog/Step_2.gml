var i;

if type>=0{
    if choice=1 {
        choice = 0
        var nameTesting,reset;

        reset=0
		
        for (i=1;i<=global.TotalPlayers;i+=1){
            nameTesting=save_read_user("user_"+string(i)+".dat", UserSave.Name,"");
            if input==nameTesting {
                reset=1
            }
            if reset break;
        }



        if input=="" {
            txt = "你丫根本没输名字吧！"
            input = ""
        }
        else if reset {
            txt = "名称与已有玩家名称重复！"
            input = ""
        }
        else if input=="Toriel" {
            txt= "孩子，我觉得你应该起个自己\n的名字"
            input = ""
        }
        else if input=="ӵ" {
            txt = "我和Toriel意见一致"
            input = ""
        }
        else if input=="Cuerzor" {
            txt = "所以，你是想要取代我吗？"
            input = ""
        }
        
        else{
            global.Name=input
            //游戏开始，新建存档
            if type == 0{
    
                save_write_user(userPath, UserSave.Name,input)
                save_load_users()
            
                instance_destroy()
            }else
			//创建新玩家
            if type == 1{
                global.RunningPlayer=global.MaxNumber+1
                save_write_users(UsersSave.RunningPlayer,global.RunningPlayer)
				userPath = working_directory+"user_"+string(global.RunningPlayer)+".dat";
				//save_load_users()
                //save_load_user()
                save_write_user(userPath, UserSave.Name,input)
                save_load_users()
                save_load_user()
                room_restart()
            }else 
			//修改名称
			if type == 2{
                var path;
                
                if player 
					path="user_"+string(player)+".dat" 
                else 
					path=userPath
    
                save_write_user(path, UserSave.Name,input)
			
                instance_destroy()
            }
        }
    }
    if choice=2 {
        instance_destroy()
    }
}