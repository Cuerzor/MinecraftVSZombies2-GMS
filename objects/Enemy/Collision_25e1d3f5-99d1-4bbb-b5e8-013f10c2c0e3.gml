var attackable;
attackable = 1
if object_index == MutantZombie or object_index == HellChariot  or non_melee or harmless
	attackable = 0
if object_index == SkeletonHorse{
	if running == 1 or jumping == 1{
		attackable = 0
	}
}
if pausing or attackable == 0 exit;

if mode!=0 and mode!=-1 and !unable{

	var inRange;
	inRange = 0
	if object_index!=Spider and object_index != SkeletonHorse {
		inRange = 1
    }else{
		if image_xscale >0{
			if other.bbox_left<x inRange = 1
		}else{
			if other.bbox_right>x inRange = 1
		}
	}
	
    if other.row=row and other.party!=party and other.HP>0 and other.height<=attack_height and inRange{
        if !instance_exists(atkobj)  atkobj=other.id
        if instance_exists(atkobj) {
            
            if is_child_of(atkobj, Enemy){
                mode=2
                
				var taken_damage;
                taken_damage = damage*random_range(0.85,1);
                with atkobj{
                    if alarm_triggered(get_hurt_timer){
                        if (armor_type and armor_type!=3){
                            hurt_sound_play(armor_texture,0,0)
                            armor_hurted=1
                        }else{
                            hurt_sound_play(texture,0,0)
                            hurted=1
                        }
                    } 
                    if get_hurt_timer = -1 get_hurt_timer=10
                    
                    deathReason = 1
        
                    if (armor_type and armor_type!=3)
                        armor_health-=taken_damage
                    else
                        HP -= taken_damage
                }
				
				if (object_index == SpellZombie)
				{
					HP += taken_damage;
					part_particles_create(partSystem, random_range(x-sprite_width/2, x+sprite_width/2), random_range(y-sprite_height, y), global.partHealthStar, 1);
				}
            }
        }
    }
}

