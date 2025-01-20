/// @param damage
/// @param death_reason
/// @param damage_type
/// @param attack_on_body


/*
1=Flesh
2=Bone
3=Stone
4=Metal
5=Jute
6=Ice
7=Wood
8=Leather
9=Diamond
10=Sand
*/
if invincible or spectral exit;

var damage_type = argument2;

if (damage_type == DamageType.Fire)
{
	slowness_timer = 0;
	slowness = false;
	frozen_timer = 0;
	frozen = false;
}

var taken_damage,atk_on_body,atk_on_armor;
if argument3 == 0{
	atk_on_body = 0
	atk_on_armor = 1
}else{
	atk_on_body = 1
	atk_on_armor = 0
}
taken_damage = argument0;
taken_damage = taken_damage * (1 - damage_resistance);

switch (object_type){

    case ObjectType.Enemy:
        
        deathReason = argument1
		
		if argument3 == 0 and (armor_type and armor_type!=3){
			atk_on_body = 0
			atk_on_armor = 1
		}else{
			atk_on_body = 1
			atk_on_armor = 0
		}
		        
		if damage_type == DamageType.Electricity{
			if armor_texture == 1 or armor_texture == 4 or armor_texture == 8 {
				atk_on_body = 1
				atk_on_armor = 1
			}
		}	
		
        //Attack on Ornament
        if atk_on_armor=1{
            switch damage_type{
                case DamageType.Fire:
                    if armor_texture == 5 or armor_texture == 6 or armor_texture == 7 or armor_texture == 9
                        taken_damage *= 2
                    if armor_texture == 3 or armor_texture == 10
                        taken_damage /= 2
                break;
                case DamageType.Sharp:
                    if armor_texture == 3 or armor_texture == 4 or armor_texture == 6 or armor_texture == 11
                        taken_damage = 0;
                break;
                case DamageType.Impact:
                    if armor_texture == 3 or armor_texture == 6 
                        taken_damage =1800
                break;
                case DamageType.Electricity:
                    if armor_texture == 2 or armor_texture == 3 or armor_texture == 7 or armor_texture == 10
                        taken_damage /= 2
                break;
            }
            if taken_damage >0{
                armor_health-=taken_damage
                armor_hurted=1
            }
        }
        //Attack on Body
        if atk_on_body == 1{
            switch damage_type{
                case DamageType.Fire:
                    if texture == 5 or texture == 6 or texture == 7 or texture == 9
                        taken_damage *= 2
                    if texture == 3 or texture == 10
                        taken_damage /= 2
                    if fire_resistance taken_damage = 0;
                break;
                case DamageType.Sharp:
                    if texture == 1 or texture == 5
                        taken_damage *= 2
                    if texture == 3 or texture == 4 or texture == 6 or texture == 11
                        taken_damage = 0
                break;
                case DamageType.Impact:
                    if texture == 3 or texture == 6 
                        taken_damage =1800
                break;
                case DamageType.Electricity:
                    if texture == 2 or texture == 3 or texture == 7 or texture == 10
                        taken_damage /= 2
                break;
            }
            
			if (rally_focus and LevelMain.difficulty != game_difficulty.Easy)
			{
				
				if (LevelMain.difficulty == game_difficulty.Hard)
				{
					if (HP - taken_damage <= maxHP / 2 and HP > maxHP / 2)
					{
						HP = maxHP / 2;
					}
					else if (HP - taken_damage <= 0 and HP > 1)
					{
						HP = 1;
					}
					else
					{
						HP -= taken_damage;
					}
				}
				else
				{
					if (HP - taken_damage <= 0 and HP > 1)
					{
						HP = 1;
					}
					else
					{
						HP -= taken_damage;
					}
				}
			}
			else
			{
				HP -= taken_damage
			}
            if taken_damage >0{
                hurted=1
            }
			
			
        }
        
    
    
    break;
    
    case ObjectType.Obstacle: case ObjectType.Boss:

        switch damage_type{
            case DamageType.Fire:
                if texture == 5 or texture == 6 or texture == 7 or texture == 9
                    taken_damage *= 2
                if texture == 3 or pro_fire or pro_water or texture == 10
                    taken_damage /= 2
                if fire_resistance taken_damage = 0;
            break;
            
            case DamageType.Sharp:
                if texture == 1 or texture == 5
                    taken_damage *= 2
                if texture == 3 or texture == 4 or texture == 6 or texture == 11
                    taken_damage = 0
            break;
            case DamageType.Impact:
                if texture == 3 or texture == 6 
                    taken_damage =1800
                break;
            case DamageType.Electricity:
                if texture == 2 or texture == 3 or texture == 7 or texture == 10
                    taken_damage /= 2
            break;
        }
        
        if object_index = Bound{
            var hurt;
            hurt=part_emitter_create(partSystem)
            part_emitter_region(partSystem,hurt,x-20,x+20,y-20,y+20,ps_shape_ellipse,ps_distr_linear)
            part_type_color_rgb(global.partCrack,196,196,189,189,123,123)
            part_emitter_burst(partSystem,hurt,global.partCrack,ceil(taken_damage / 10))
            part_emitter_destroy(partSystem,hurt)
            if (damage_type == DamageType.Fire)
				instance_destroy()
        }
		
		if object_index = Wither{
            hurt_accumulation += 20;
        }
            
        HP -= taken_damage
        if taken_damage >0{
            hurted=1
        }
        deathReason=argument1
    break;
    
    case ObjectType.Weapon:
		

        switch damage_type{
            case DamageType.Fire:
                if texture == 5 or texture == 6 or texture == 7 or texture == 9
                    taken_damage *= 2
                if texture == 3 or pro_fire or pro_water or texture == 10
                    taken_damage /= 2
                if fire_resistance taken_damage = 0;
            break;
            case DamageType.Sharp:
                if texture == 1 or texture == 5
                    taken_damage *= 2
                if texture == 3 or texture == 4 or texture == 6 or texture == 11
                    taken_damage = 0
            break;
            case DamageType.Impact:
                    if texture == 3 or texture == 6 
                        taken_damage =maximum
            break;
            case DamageType.Electricity:
                if texture == 2 or texture == 3 or texture == 7 or texture == 10 or pro_electricity
                    taken_damage /= 2
            break;
        }
        HP -= taken_damage
        deathReason=argument1
        
        if deathReason != 2 weapon_crack(object_index,0,chance_cumulative(taken_damage / 5,1), command)
        /*var timer;
        timer = floor(argument4)
        if timer == 0 timer = 4
        if damageSoundtimer == -1 
            damageSoundtimer = timer;*/
    break;
}


if (HP <= 0)
{
	dead = 1;
}