event_inherited();

if (pausing) exit;

if beltx<=1 beltx+=12
beltx-=3

provide_timer = alarm_go(provide_timer);
if (alarm_triggered(provide_timer))
{
	var card_type = 0;
	order=instance_number(Card)
	if collision_point(x+491,y+40,Card,1,1)=-4 and order<10{
		var card;
	    switch global.level{
	        case 1.11:card_type=choose(3,3,5,5,8,8,9,10,10,11,11,12);
	        break;
	        case 2.11:
	            var no_water_weapon,no_dream_silk;
	            do{
	                no_water_weapon = 0
	                no_dream_silk = 0
	                switch (irandom(17)){
	                    case 0:case 1:case 2:case 3:    card_type=13;break;
	                    case 4:case 5:case 6:case 7:    card_type=14;break;
	                    case 8:                         card_type=15;break;
	                    case 9:                         card_type=16;break;
	                    case 10:case 11:                card_type=17;break;
	                    case 12:case 13:                card_type=18;break;
	                    case 14:case 15:case 16:        card_type=19;break;
	                    case 17:                        card_type=20;break;
	                }
	                no_water_weapon = instance_number(LilyPad)+instance_number(VortexHopper)>=16 and (card_type = 13 or card_type = 16)
	                no_dream_silk = instance_number(Weapon)<8 and card_type = 20
	                if EnemyController.wave <=5 card_type = choose(14,17,18);
	                if instance_exists(Ghast) and instance_number(Pistenser)<8 card_type = 17
	            }until(!no_water_weapon and !no_dream_silk)
	        break;
			case 3.11:
	            if (instance_exists(Wither))
				{
					if (Wither.HP > Wither.maxHP/2)
					{
						switch (irandom(11)){
							case 0:case 1:case 2:			card_type=17;break;
			                case 3:case 4:                  card_type=23;break;
			                case 5:							card_type=25;break;
			                case 6:case 7:					card_type=26;break;
			                case 8:case 9:case 10:case 11:	card_type=27;break;
			            }
						if instance_number(Pistenser)<8 card_type = 17
					}
					else
					{
						switch (irandom(8)){
			                case 0:case 1:                  card_type=23;break;
			                case 2:							card_type=25;break;
			                case 3:case 4:case 5:			card_type=26;break;
			                case 6:case 7:case 8:			card_type=27;break;
			            }
					
					}
				}
				else
				{
					switch (irandom(16)){
						case 0:							card_type=17;break;
		                case 1:case 2:				    card_type=21;break;
		                case 3:case 4:				    card_type=22;break;
		                case 5:case 6:                  card_type=23;break;
		                case 7:                         card_type=24;break;
		                case 8:case 9:					card_type=25;break;
		                case 10:case 11:                card_type=26;break;
		                case 12:case 13:case 14:case 15:card_type=27;break;
		                case 16:                        card_type=28;break;
					}
				}
			
				if EnemyController.wave <=5 card_type = choose(21,23,26);
				if instance_exists(Anubisand) and instance_number(Pistenser)<8 card_type = 17
				if instance_exists(HellChariot) card_type = 22
	        break;
		
			case 4.11:
			
				var weight,weapons,length = 8,total_weight = 0;
			
				weight[0] = 3;
				weight[1] = 2;
				weight[2] = 3;
				weight[3] = 4;
				weight[4] = 2;
				weight[5] = 3;
				weight[6] = 2;
				weight[7] = 1;
			
				weapons[0] = WeaponType.NoteBlock;
				weapons[1] = WeaponType.GravitationBomb;
				weapons[2] = WeaponType.Doublenser;
				weapons[3] = WeaponType.Devourer;
				weapons[4] = WeaponType.Necrotombstone;
				weapons[5] = WeaponType.LightningOrb;
				weapons[6] = WeaponType.HellFire;
				weapons[7] = WeaponType.DesirePot;
			
				var devourer_number = instance_number(Devourer);
				with (Card)
				{
					if (type == WeaponType.Devourer)
					{
						devourer_number ++;
					}
				}
			
				if (instance_number(Spawner) <= devourer_number)
				{
					weight[3] = 0;
				}
			
				for (var i = 0; i < length; i++)
				{
					total_weight += weight[i];
				}
			
				var random_number = irandom(total_weight - 1);
			
				for (var i = 0; i < length; i++)
				{
					var smaller = 0, larger = 0;
					for (var j = 0; j <= i; j ++)
					{
						if (j > 0)
						{
							smaller += weight[j - 1];
						}
						larger += weight[j];
					}
				
					if (random_number >= smaller and random_number < larger)
					{
						card_type = weapons[i];
					}
				}
			
				//if EnemyController.wave <=5 card_type = choose(21,23,26);
				if instance_exists(WickedHermitZombie) and instance_number(Doublenser)<4 
					card_type = WeaponType.Doublenser;
				break;
	    }
		card=card_create(x+492,y+12,card_type,false);
		card.scroll_mode = true;
		card.order=order
		with (card)
		{
			depth = other.depth - 1;
		}
		provide_timer = 150;
		if (LevelMain.difficulty == game_difficulty.Easy)
			provide_timer = 75;
	}else {
		provide_timer = 150;
		if (LevelMain.difficulty == game_difficulty.Easy)
			provide_timer = 75;
	}
}

provide_timer = max(provide_timer, 1);
if (global.level == 3.11)
{
	depth = -711;
}