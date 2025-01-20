event_inherited();

if pausing exit;

next_timer = timer_go(next_timer);
destroy_timer = timer_go(destroy_timer);

if (alarm_triggered(next_timer))
{
	event_user(0);
}
if (destroy_timer <= 0)
{
	event_user(1);
}


#region 教程
if type=0{
    if(global.level=0){
		if debug_mode and keyboard_check_pressed(ord("A")) order = 17
	    switch order{
		    case 1:{
		        txt=AdviceTutorial[1]
		        with (Card){
		            if type=1 {
		                Sable=1
		                other.arw=1
		                other.arwx=x+24
		                other.arwy=y+90
		                }
		        Mine.produce_timer=120
		            }
		            if Picking.type == 1 order=2
		        }break;
		    case 2:{
		        Mine.produce_timer=120
		        txt=AdviceTutorial[2]
		        arw=0
		        if instance_exists(Dispenser) order=3
		    }break;
		    case 3:{
		        txt=AdviceTutorial[3]
		        if Mine.produce_timer<=1{
		            order=4
		        }
		    }break;
		    case 4:{
		        txt=AdviceTutorial[4]
        
		        }
		        break;
		    case 5:{
		        txt=AdviceTutorial[5]
		        if LevelMain.energy>=100 order=6
		        }break;
		    case 6:{
		        txt=AdviceTutorial[6]
		        if once1=1{
		        if instance_exists(Dispenser) summon_zombie(1,-Dispenser.row,1)
		        if !instance_exists(Dispenser) summon_zombie(1,0,1)
		        once1=0
		        }
		        if !instance_exists(Zombie) order=7
		    }break;
		    case 7:{
		        txt=AdviceTutorial[7]
		        if once2=1{
		        next_timer = 120;
		        once2=0
		        }
		        once1=1
		    }break;
		    case 8:{
		        txt=AdviceTutorial[8]
		        if once1=1 {
		            arw=1
		            once1=0
		            arwx+=48
		            }
		        with (Card){
		            if type=2 {
		                Sable=1
		                }
		                }
		        once2=1
		        if instance_exists(Furnace) order=9
		        if Picking.type == 2 arw=0
		    }break;
		    case 9:{
		        txt=AdviceTutorial[9]
		        if once2=1{
		        next_timer = 150;
		        once2=0
		        }
		        once1=1
		        }break;
		    case 9.5:{
		        txt=AdviceTutorial[10]
		        if once1
				{
			        next_timer = 150;
			        once1=0
		        }
		        once2=1
		        }break;
		    case 10:{
		        txt=AdviceTutorial[11]
		        if once2=1{
		            next_timer = 150;
		            once1=0
		        }once1=1
		        if global.level=0 and LevelMain.energy>=50 and instance_number(Furnace)>=3 {
		            order=11
		        }
		        }break;
		    case 11:{
		        once2=1
		        txt=AdviceTutorial[12]
		        visible=1
		        if once1=1 {
		            arw=1
		            once1=0
		            arwx+=48
		            next_timer = 120;
            
		            if instance_exists(Dispenser) summon_zombie(3,Dispenser.row,1)
		            else summon_zombie(3,0,1)
		            }
		        with (Card){
		            if type=3 {
		                Sable=1
		            }
		        }
		        if !instance_exists(Zombie) order=12
		        if Picking.type == 3 arw=0
		        }break;
		    case 12:{
		        txt=AdviceTutorial[13]
		        if once2=1 {
		            next_timer = 120;
		            once2=0
		        }
		        once1=1
		        }break;
		    case 13:{
		        txt=AdviceTutorial[14]
		        if once1=1 {
		            arw=1
		            once1=0
		            arwx+=48
		            }
		        if Picking.type == 4 arw=0
		        once2=1
		        with (Card){
		            if type=4 {
		                Sable=1
		                }
		            }
		        if Picking.type == 4{
		            arw=0
		            order=14
		            }
		        }break;
		    case 14:{
		        once1=1
		        txt=AdviceTutorial[15]
		        if once2{
		        if instance_exists(Obsidian) z=summon_zombie(3,-Obsidian.row,1)
		        if !instance_exists(Obsidian) z=summon_zombie(3,0,1)
		        once2=0
		        }
		        if instance_exists(z){
		            if z.HP=0 and z.deathReason!=2{
		                once2=1
		            }
		        }
		        }break;
		    case 15:{
		        txt=AdviceTutorial[16]
		        if once1{
		            next_timer = 150;
		            once1=0
		        }
		        once2=1
		        }break;
		    case 16:
		        txt=AdviceTutorial[17]
		        if once2{
		            arw=1
		            once2=0
		            arwx=PickaxeSlot.x+32
		        }
		        if Picking.type == 0 {
		            order=17
		            arw=0
		            }

		        once1=1
		        with Mine 
					produce_timer = 120;
		        with Redstone 
					disappear_timer = 0;
		        break;
		    case 17:{
		        txt=AdviceTutorial[18]
		        with Furnace 
					produce_timer = 999;
				with Mine 
					produce_timer = 120;
		        with Redstone 
					disappear_timer = 0;
		        if !instance_exists(Weapon){
		            LevelMain.lna=0
					LevelMain.branch=1
		            LevelMain.alarm[1]=30
		            with Character {
				
						villager = 1
					}
		            mm_stop(music)
		            music_play(mscMainMenu)
		            with GUI instance_destroy()
		            hide_gui()
		            picking_reset();
		            instance_destroy()
		            LevelMain.showLevelName = 0
					LevelMain.choosing = 1
		        }break;
		    }
		}
	}if(global.level=1.02){
	    switch order{
	        case 1:{
	            if !instance_exists(Enemy) summon_zombie(1,3,5)
	            txt=AdviceStarShard[1]
	            arw=1
	            arwx=StarShardSlot.x+16
	            arwy=StarShardSlot.y-16
	            arwysc=-1
	            if Picking.type == -3{
	                order=2
	                arw=0
	            }
	        }break;
	        case 2:{
	            txt=AdviceStarShard[2]
	            next_timer = 180;
	            with Dispenser if bean=1 other.order=3
	        }break;
	        case 3:txt=AdviceStarShard[3]break;
	        case 4:{
	            txt=AdviceStarShard[4]
	            if !instance_exists(Enemy){
	                zombie=summon_zombie(1,3,1)
	                zombie.BEAN=1
	            }if instance_exists(StarShard){
	                order=5
	            }
	        }break;
	        case 5:{
	            txt=AdviceStarShard[5]
	            if !instance_exists(StarShard){
	                order=4
	            }
	        }break;
	        case 6:{
	            txt=AdviceStarShard[6]
	            if once1=1{
	                summon_zombie(3,3,1)
	                once1=0
	            }
	            if !instance_exists(Enemy){
	                LevelMain.alarm[1]=60
					LevelMain.choosing=1
					character_init()
					with Character villager=1
	                LevelMain.branch=1
	                LevelMain.ReadySetWeapon=1
	                LevelMain.showLevelName=0

                
	                global.StarShardFound=1
	                save_write_user(userPath, UserSave.StarShardFound,1)
	                instance_destroy()
					hide_gui()
	            }
	        }break;
	    }
	}
	if global.level=1.07 switch order{
	    case 1:{
	        txt=AdviceDrive
	        if !instance_exists(TNT) {
	            with Enemy{
					HP=0
					deathReason=1
				}
	        }
	        if once1=1 {
	            zombie=summon_zombie(1,3,1)
	            once1=0
	        }
	        with Enemy BEAN=0
	        if !instance_exists(Enemy) {
	                LevelMain.ReadySetWeapon=1
					LevelMain.choosing=1
	                LevelMain.alarm[1]=60
					character_init()
					with Character villager=1
	                LevelMain.showLevelName=0
	                global.DriveFound=1
	                save_write_user(userPath, UserSave.DriveFound,1)
	                LevelMain.branch=1
	                hide_gui()
	                instance_destroy()
	        }
	    }
	}
}
#endregion
//Special
else{

	if type=1 or type=2 {
		if Picking.type!=-1 
			destroy_timer = 1;
	}else
    //Found a coin
    if type=3 {
        if order=1{
			txt=AdviceMoney[1]
			with (ItemMoney)
			{
				destroy_timer = 300;
			}
			arw=1
			arwysc=-1
			arwx=ItemMoney.x
			arwy=ItemMoney.y-ItemMoney.sprite_height
			destroy_timer = 150;
        }
        if order=2{
            arw=0
            txt=AdviceMoney[2]
        }
    }
    switch (type){
        case 1:txt= AdviceWeaponRefresh;break;
        case 2:txt= AdviceCantAffordWeapon;break;
        case 4:txt= AdvicePutLilyPad;break;
        case 5:txt= string_replace(AdviceCantPutOnWater,"{WEAPON_NAME}",weaponName)break;
        case 6:txt= string_replace(AdviceCantPutOnLand,"{WEAPON_NAME}",weaponName);break;
        case 7:txt= string_replace(string_replace(AdviceOnlyOnBase,"{WEAPON_NAME}",weaponName),"{BASE_NAME}",baseName);;break;
        case 8:txt= AdviceUnlockMiniGame;break;
        case 9:txt= string_replace(AdvicePutOnSleepableWeapon,"{WEAPON_NAME}",weaponName);break;
		case 10:txt= string_replace(AdviceCantPutOnSpawner,"{WEAPON_NAME}",weaponName);break;
		case 11:txt= string_replace(AdviceOnlyOnSpawner,"{WEAPON_NAME}",weaponName);break;
		
		case 100:txt= AdviceMoreEnemies;break;
    }
    
}


if arwmov=0 arwdy+=0.5
if arwmov=1 arwdy-=0.5
if arwdy>=5 {
    arwmov=1
    arwdy=5
}if arwdy<=-5 {
    arwmov=0
    arwdy=-5
}



