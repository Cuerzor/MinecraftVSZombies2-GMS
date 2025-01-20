if type=8 {
    button[1] = button_create(x+78,y+96,Button2,id,depth-1,2,strConfirm,0,0)
}else{
    button[1] = button_create(x+16,y+96,Button2,id,depth-1,0,strYes,0,0)
    button[2] = button_create(x+142,y+96,Button2,id,depth-1,1,strNo,0,0)
}
if type=1 {
    button[1].txt=strRetry
    button[1].type = 3
    button[2].type = 4
	
	if (room == roomRumourCrusher or instance_exists(WeaponChess))
	{
		button[2].txt=strBackToTheMap
        button[2].returnRoom = get_last_map()
	}
	else
	{
    
	    if global.level=-1 {
	        button[2].txt="没有选择"
	        button[2].returnRoom = room
	    }else if global.level=0 {
	        button[2].txt=strBackToTheMainmenu
	        button[2].returnRoom = roomMainMenu
	    }else{
	        button[2].txt=strBackToTheMap
	        button[2].returnRoom = get_last_map()
	    }
	}
}
switch (type){
    case 0:txt=strTutorialQuery
    break;
    case 1:
		if (room == roomRumourCrusher)
		{
			txt = death_message_get(DeathMessageType.Crusher);
		}
		else
		if (instance_exists(WeaponChess))
		{
			var opponent_type = ChessHeroType.Villager;
			with (Hero)
			{
				if (side != WeaponChess.own_side)
				{
					opponent_type = type;
				}
			}
			switch (opponent_type)
			{
				case ChessHeroType.Villager:
					txt = death_message_get(DeathMessageType.ChessVillager);
					break;
			}
		}
		else
		{
	        if LevelMain.stage != 13{
	            if LevelMain.death = 1{
					var death_enemy;
					death_enemy = -4
					with Enemy if entered_house{
						death_enemy = object_index
					}
	            switch death_enemy{
	                case Zombie:txt=death_message_get(DeathMessageType.Zombie);
						break;
	                case Skeleton:txt=death_message_get(DeathMessageType.Skeleton);
						break;
	                case Ghost:txt=death_message_get(DeathMessageType.Ghost);
						break;
	                case Gargoyle:txt=death_message_get(DeathMessageType.Gargoyle);
						break;
	                case Mummy:txt=death_message_get(DeathMessageType.Mummy);
						break;
	                case Werewolf:txt=death_message_get(DeathMessageType.Werewolf);
						break;
	                case Spider:txt=death_message_get(DeathMessageType.Spider);
						break;
	                case CaveSpider:txt=death_message_get(DeathMessageType.CaveSpider);
						break;
	                case Ghast:txt=death_message_get(DeathMessageType.Ghast);
						break;
	                case MotherTerror:txt=death_message_get(DeathMessageType.MotherTerror);
						break;
	                case ParasiteTerror:txt=death_message_get(DeathMessageType.ParasiteTerror);
						break;
	                case Reverser:txt=death_message_get(DeathMessageType.Reverser);
						break;
	                case Berserker:txt=death_message_get(DeathMessageType.Berserker);
						break;
					case SkeletonHorse: case Dullahan: case DullahanHead:
						txt=death_message_get(DeathMessageType.Dullahan);
						break;
					case HellChariot:txt=death_message_get(DeathMessageType.HellChariot);
						break;
	                case Anubisand:txt=death_message_get(DeathMessageType.Anubisand);
						break;
					case SpellZombie:txt=death_message_get(DeathMessageType.SpellZombie);
						break;
	                case WickedHermitZombie:txt=death_message_get(DeathMessageType.WickedHermitZombie);
						break;
					case ShikaisenZombie: txt=death_message_get(DeathMessageType.ShikaisenZombie);
						break;
	                case EmperorZombie: txt=death_message_get(DeathMessageType.EmperorZombie);
						break;
	                case MutantZombie:txt=death_message_get(DeathMessageType.MutantZombie);
						break;
	                case Imp:txt=death_message_get(DeathMessageType.Imp);
						break;
					case SkeletonWarrior: case SkeletonMage:txt=death_message_get(DeathMessageType.SkeletonWarrior);
						break;
	                default:txt = death_message_get(DeathMessageType.None);
						break;
	            }
    
	            }if LevelMain.death = 2{
	                txt=death_message_get(DeathMessageType.Nightmare);
	            }
	        }else{
	            txt=death_message_get(DeathMessageType.Dancing);
	        }
		}
    
    break;
    case 2:case 3:
		if (room == roomRumourCrusher){
			txt=strBackToTheMapWithoutSaveQuery;
		}
		else
		{
			var no_save = false;
			if (instance_exists(WeaponChess))
			{
				no_save = true;
			}
			else if (instance_exists(LevelMain))
			{
				if (LevelMain.stage == 13 or global.level == -1 )
					no_save = true;
			}
			if (no_save)
				txt=strBackToTheMapWithoutSaveQuery; 
			else 
				txt=strBackToTheMapQuery;
		}
    break;
    case 4:txt=strCardSlotPurchaseQuery
    break;
    case 5:txt=strRestartQuery
    break;
    case 6:txt=strSaveDeleteQuery
    break;
    case 8:txt=strNotEnoughMoney
    break;
    case 10:txt=strQuitQuery
    break;
}

