music_set_volume(1,0)
//音乐

var lvl = global.level;

if lvl != -1{

	if !(lvl=1.02 or lvl=1.07){
		if lvl<13{
			//关卡没有被通过时
		    if !level_cleared(lvl){
		        if level_has_plot(lvl){
		            if (lvl != 3.11) 
						music_play(mscMainMenu)
		        }else if room != roomDancingRoom {
		            music_play(mscChoosing)
		        }
        
		    }
			//关卡已经被通过时
			else {

		        if minigame!=2 music_play(mscChoosing)
		        else if !(puzzle > 0 and puzzle <= 10) music_play(mscMinigame1)
        
		    }
	    }else{
			if room != roomDancingRoom and minigame!=2 {
	            music_play(mscChoosing)
	        }else if minigame==2 and !(puzzle > 0 and puzzle <= 10){
				music_play(mscMinigame1)
			}
		}
    
	}else{
    
	    if lvl=1.02 {
	        if global.StarShardFound=0 music_play(mscMainMenu)
	        else music_play(mscChoosing)
	    }
        
	    if lvl=1.07 {
	        if (global.DriveFound=0 or (global.CardSlots<=6 and global.StoreFound=0)) music_play(mscMainMenu)
	        else music_play(mscChoosing)
	    }
        
	}
}else{
	music_stop_all()
	//instance_create_depth(level_left_border,0,0,Energy)
	for(var i =1;i<=10;i++){
		var card_type = 1, card_command = false;
		switch (i){
			case 1: card_type = 1 break;
			case 2: card_type = 2 break;
			case 3: card_type = 29; card_command = true; break;
			case 4: card_type = 30; card_command = true; break;
			case 5: card_type = 31; card_command = true; break;
			case 6: card_type = 32; card_command = true; break;
			case 7: card_type = 13; card_command = true; break;
			case 8: card_type = 20; card_command = true; break;
			case 9: card_type = 27; card_command = true; break;
			case 10: card_type = 14; card_command = true; break;
		}
		card_create(level_left_border+i*48,0,card_type, card_command);
	}
	instance_create_depth(level_left_border + 11*48,0,0,PickaxeSlot)
	instance_create_depth(level_left_border + 600,0,-780,Button4)
	instance_create_depth(level_left_border + 288,560,-760,StarShardSlot)
	
	if room == roomSandbox4{
		instance_create_depth(900,358,0,Giant)
		//instance_create_depth(800,-100,0,Seija)
		//music_play(mscSeija)
		//instance_create_depth(1000,392,0,Sekibanki)
		//music_play(mscSekibanki)
	}
	
	

	
	shard_count = 10000
}

ReadySetWeapon=1

//Test Level
if lvl=-1{
    instance_create_depth(level_left_border,0,0,Energy)
    choosing=0
}else
//Prologue
if lvl==0{
    alarm[0]=1
    energy_set(50)
    time=1
}

//Special Levels
else if lvl=1.02 or lvl=1.07{

    //StarShard
    if (lvl=1.02 ){
        energy_set(50)
        alarm[0]=1
        
        if global.StarShardFound=0 {
			a=instance_create_depth(620,320,0,Dispenser)
			a.row=3
			a.type=1
			ReadySetWeapon=0
        }
        
        
    }
    
    //Drive
    if (lvl=1.07 ){
        
        energy_set(50)
        alarm[0]=1
        
        if global.DriveFound=0 {
            var a;
            a=instance_create_depth(700,320,0,TNT)
            a.row=3
            a.type=9
			ReadySetWeapon=0
		}
        
        if global.DriveFound=1 and (global.CardSlots<7 and global.StoreFound=0) branch=2
    }
    
}


else {
    //Levels that have plots
    if level_has_plot(lvl){
        if EnemyController.total_rounds<=0 energy_set(50)
        alarm[0]=1
    }else {
        if minigame = 2 or (puzzle > 0 and puzzle <= 10) {
            alarm[2]=1
        }else{
            alarm[0]=1
        }
    }
}

if minigame = 2 or (puzzle > 0 and puzzle <= 10) {
	ReadySetWeapon=0
}

if minigame = 2{
    with Mine open=0
    instance_create_depth(level_left_border + level_border_width,300,-700,BoundBoard)
}

