/// @description 游戏开始
var lvl = global.level;

if ReadySetWeapon=0{//After ReadySetWeapon

//删除关卡存档
if file_exists(get_save_path(lvl)){
	file_delete(get_save_path(lvl))
}
delete_save=1

//shows the level name
showLevelName=1
if lvl=1.02 if global.StarShardFound=0 showLevelName=0

choosing=0

var create,i;
//GUI Creates
{
    //Create Wallet
    if !instance_exists(Wallet){
        instance_create_depth(336,560,-760,Wallet)
    }
    
    //MenuButton
    if !instance_exists(Button4){
        instance_create_depth(920,0,-780,Button4)
    }

    //Create MechanicalEnergy Slot
    if !instance_exists(Energy) {
        create = false;
        if minigame!=4 and code_to_level(lvl)!=11 and !(puzzle>0 and puzzle <=10){
            if lvl=1.02 {
                if global.StarShardFound=1  create = true;
            }else create = true;
        }
        if create == true instance_create_depth(level_left_border,0,0,Energy)
    }

    //Create PickaxeSlot
    if !instance_exists(PickaxeSlot) {
        
        create = false;
        if code_to_level(lvl) == 11{
            create = true;
            instance_create_depth(level_left_border + 16,16,0,Gear)
        }else {
            if lvl!=1.02 and lvl!=1.07 and minigame!=4 and minigame!=2 and !(puzzle>0 and puzzle <=10){
                 create = true
            }else{
                if lvl=1.02 and global.StarShardFound=1 create = true
                if lvl=1.07 and global.DriveFound=1 create = true
            }
        }
        
        if create {
            if code_to_level(lvl) !=11{
                instance_create_depth(level_left_border + 48+global.CardSlots*48,0,0,PickaxeSlot)
            }else instance_create_depth(level_left_border + 528,0,0,PickaxeSlot)
        }
    }

    if lvl>0{

        //Create StarShardSlots
        var StarShardSlotsCreate;
        StarShardSlotsCreate=0
        if lvl=1.02 StarShardSlotsCreate=1
        if global.StarShardFound=1 {
            if lvl=1.07 {
                if global.DriveFound=1 StarShardSlotsCreate=1
            }else if minigame!=4 and minigame!=2 and !(puzzle>0 and puzzle <=10){
                StarShardSlotsCreate=1
            }
        }if StarShardSlotsCreate=1 {
            instance_create_depth(level_left_border + 288,560,-760,StarShardSlot)
            if global.StarShardFound=0 and lvl=1.02 LevelMain.shard_count=1
        }
    }//Create Cards
	
	if lvl == 0{
		for (i=4;i>0;i-=1){
			card_create(level_left_border+i*48, 0, i, false);
        }
	}else{
    if global.Cards<=global.CardSlots and code_to_level(lvl)!=11 and minigame!=2{
		var create_cards = false;
        if lvl=1.02 {
            if global.StarShardFound{
                create_cards = true;
            }
        }else {
            create_cards = true;
        }
		if (create_cards)
		{
			for (i=global.Cards;i>0;i-=1){
	            card_create(level_left_border+i*48, 0, i, false);
	        }
		}
    }if code_to_level(lvl) == 11 instance_create_depth(level_left_border+24,0,0,Belt)
	
	}

    //Block Breaker Cards
    if minigame=2{
		for (i = -1; i >= -3;i-=1){
	        card_create(level_left_border+(-i)*48, 0, i, false);
	    }
        summon_cart()
    }
}
//Cards' cold down time
with Card {
	event_user(0)
	pausable = 1
}

//Level Start

//Stops music
/*if (lvl=1.02){
    if global.StarShardFound=1 mm_stop(msc)
}else if lvl=1.07{
    if global.DriveFound=1 mm_stop(msc)
}else mm_stop(msc)*/

if (!endless or EnemyController.total_rounds == 0)
{
	energy = 50
}

if(stage == 0){
//Prologue
	with Mine open=1
    music_play(mscDay)
    if branch=0{
        show_text_box(0,1,-1)
		energy = 150
    }if branch=1{
        Card.Sable=1
        EnemyController.open=1
    }
}
if stage == 1{
//Halloween
    if lvl!=1.02 && lvl!=1.07{
        if minigame!=4 and lvl!=1.11 {
            music_play(mscHalloween)
        }else if minigame=4{
            music_play(mscMinigame1)
        }if lvl=1.11{
            music_play(mscMinigame2_)
        }
        with Card Sable=1
        with EnemyController open=1
    }
        
    
    //Special Level
    if lvl=1.02 {
        if global.StarShardFound=0{
            instance_create_depth(Camera.x-400,Camera.y+192,-820,TxtBox)
        }else {
            music_play(mscHalloween)
            with Card Sable=1
			with EnemyController open=1
        }
    }
    if lvl=1.07 {
        if global.DriveFound=0{
            instance_create_depth(Camera.x-400,Camera.y+192,-820,TxtBox)
        }else {
            music_play(mscHalloween)
            with Card Sable=1
			with EnemyController open=1
        }
    }
}if stage == 2{
//roomDreamland
        if lvl!=2.06 and lvl!= 2.11 with Mine open=1
        
        with Card Sable=1
        with EnemyController open=1
        if minigame!=2 and lvl!=2.11{
            if !nightmare
                music_play(mscDreamland)
            else 
                music_play(mscRepentant)
        }else if minigame=2{
            music_play(mscMinigame1)
            with Mine open=0
        }if lvl=2.11{
            if get_next_level(2)<12 music_play(mscSacrificial)
            else music_play(mscMinigame2_)
        }
    
}if stage == 3 or stage == 13{
//Teruharijou
        
        with Card Sable=1
        with EnemyController open=1
        if puzzle!=1 and lvl!=3.11{
            music_play(mscTeruharijou)
        }else if puzzle=1{
            dancing_started = 1
            music_stop(music)
            music = -4
            instance_create_depth(624,camera_get_view_y(view_camera[0])+560,-760,FlagMeter)
            dancing_music_timer = 217
            EnemyController.open=0
            EnemyController.timeline_index = tl_graze_the_roof
            EnemyController.timeline_running = 1
        }if lvl=3.11{
            music_play(mscTeruharijouFinal)
        }
		
    
}
if stage == 4{
//Teruharijou
        
        with Card Sable=1
        with EnemyController open=1
        if (lvl != 4.11)
		{
            music_play(mscMausoleum)
        }
		else
		if (lvl == 4.11)
		{
            music_play(mscMausoleumFinal);
        }
    
}
EnemyController.opened =0

//display_energy=energy

}else {
    instance_create_depth(Camera.x,Camera.y,-810,ReadyImage)
}