if type=1 or type=0{
    
    //Music
    btn[1]=button_create(x+60,y+45,Scroll,id,depth-1,0,strMusic,0,0)
    
    //Sound
    btn[2]=button_create(x+60,y+95,Scroll,id,depth-1,1,strSound,0,0)
    
    //InstantActivation
    if global.DriveFound=1{
        btn[3]=button_create(x+10,y+145,Button5,id,depth-1,15,strInstantActivation,1,0)
    }
    //AllowLighting
    btn[4]=button_create(x+165,y+145,Button5,id,depth-1,15,strAllowLighting,2,0)
    //Fullscreen
    btn[5]=button_create(x+10,y+210,Button5,id,depth-1,15,strFullscreen,3,0)
    
    if type=1{
        //In Menu
        
		//难度
        btn[6]=button_create(x+165,y+210,Button5,id,depth-1,15,strDifficulty,5,0)
		
        //Back
        btn[7]=button_create(x+165,y+260,Button5,id,depth-1,9,strBack,0,0)
        
        

		//更多选项
		btn[8]=button_create(x+10,y+260,Button5,id,depth-1,16,strMoreOptions,0,0)
    }
    
    if type=0{
		if (instance_exists(LevelMain)){
	        //In Level
		
	        //Back
	        var backMap;
	        backMap = get_last_map()
			switch (code_to_chapter(global.level)) 
			{
				case 1: backMap = roomHalloweenMap; break;
				case 2: backMap = roomDreamlandMap; break;
				case 3: backMap = roomTeruharijouMap; break;
				case 4: backMap = roomMausoleumMap; break;
			}
        
	        btn[6]=button_create(x+165,y+210,Button5,id,depth-1,4,strBackToTheMap,backMap,1)
	        if global.level<1 {
	            btn[6].txt=strBackToTheMainmenu
	            btn[6].returnRoom = roomMainMenu
	        }
	        //Resume
	        btn[7]=button_create(x+165,y+260,Button5,id,depth-1,5,strResume,1,0)
    
	        //Restart
	        if LevelMain.choosing=0 or EnemyController.total_rounds>0{
	            btn[8]=button_create(x+10,y+260,Button5,id,depth-1,7,strRestart,1,0)
	        }else{
				btn[8]=button_create(x+10,y+260,Button5,id,depth-1,15,strDifficulty,5,0)
			}
		}
		else if (room == roomRumourCrusher)
		{
			//In Level
		
	        //Back
	        var backMap;
	        backMap = get_last_map()
	        switch (global.CrusherLevel)
			{
				case 1: backMap = roomTeruharijouMap; break;
				case 2: backMap = roomMausoleumMap; break;
			}
        
	        btn[6]=button_create(x+165,y+210,Button5,id,depth-1,4,strBackToTheMap,backMap,1)

	        //Resume
	        btn[7]=button_create(x+165,y+260,Button5,id,depth-1,5,strResume,1,0)
    
	        //Restart
	        btn[8]=button_create(x+10,y+260,Button5,id,depth-1,7,strRestart,1,0)
		}
		else if (instance_exists(WeaponChess))
		{
			//In Level
		
	        //Back
	        var backMap;
	        backMap = get_last_map()
			switch (WeaponChess.level) 
			{
				case 1: backMap = roomMausoleumMap; break;
			}
        
	        btn[6]=button_create(x+165,y+210,Button5,id,depth-1,4,strBackToTheMap,backMap,1)
	        //Resume
	        btn[7]=button_create(x+165,y+260,Button5,id,depth-1,5,strResume,1,0)
    
	        //Restart
	        btn[8]=button_create(x+10,y+260,Button5,id,depth-1,7,strRestart,1,0)
		}
    }
}

if type=2{
    //SavesChoosing
    btn[1]=button_create(x+165,y+270,Button5,id,depth-1,9,strBack,0,0)
    btn[2]=button_create(x+10,y+270,Button5,id,depth-1,10,strOK,0,0)
    btn[3]=button_create(x+10,y+220,Button5,id,depth-1,11,strRename,0,0)
    btn[4]=button_create(x+165,y+220,Button5,id,depth-1,12,strDelete,0,0)
}

