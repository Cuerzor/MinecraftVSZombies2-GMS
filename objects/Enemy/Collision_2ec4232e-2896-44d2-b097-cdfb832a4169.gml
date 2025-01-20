var attackable;
attackable = 1
if object_index == MutantZombie or object_index == HellChariot  or non_melee or harmless
	attackable = 0
if object_index == SkeletonHorse{
	if running == 1 or jumping == 1{
		attackable = 0
	}
}
if pausing or attackable == 0 or other.spectral exit;

if mode>0 and !unable{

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
	//是否攻击护罩
	var has_protector = 0;
	if (instance_exists(other.protector)){
		if other.protector.party == other.party {
			if object_index == Spider{
				if treading == 0 has_protector = 1 
			}else{
				has_protector=1
			}
		}
	}
	//攻击对象判断
    if(other.row=row) and other.party!=party and inRange and !has_protector{
        
        //一般器械
        if other.object_index!=LilyPad 
        and other.shield!=1
        and other.object_index!=GravityBlock and other.object_index!=AntiGravityBlock and other.object_index!=SpikeBlock and other.object_index!=DiamondSpikes
        and other.object_index!=Anvil 
        and other.object_index!=VortexHopper
        and other.object_index!=GoldenApple{
			if !instance_exists(atkobj) 
				atkobj=other.id
        }
        
        //特例
        else {
            if other.object_index=LilyPad {
                if other.passenger exit; else if !instance_exists(atkobj) atkobj=other.id
            }
            
            
            if other.shield == 1 {
                if object_index=Spider {
                    if inGravity=0 {
						if image_xscale > 0{
							if other.bbox_left<x clmobj=other.id
						}else{
							if other.bbox_right>x clmobj=other.id
						}
                        exit;
                    }else if !instance_exists(atkobj) and other.bbox_left<x atkobj=other.id
                }else if !instance_exists(atkobj) atkobj=other.id
            }
            
            
            if other.object_index=GravityBlock or other.object_index=AntiGravityBlock or other.object_index=SpikeBlock or other.object_index=DiamondSpikes{
                exit;
            }
            
            if other.object_index=VortexHopper{
                if other.unable{
                    if !instance_exists(atkobj) atkobj=other.id
                }else exit;
            }
            
            if other.object_index=GoldenApple{
                if !other.unable{
                other.HP = 0
                other.deathReason = 2
                with other instance_destroy()
                
                audio_play_sound(sndMindControlled,10,0)
                var i;
                for (i = 0;i<18;i+=1){
                    with instance_create_depth(x+lengthdir_x(20,i*20),y-sprite_height/2+lengthdir_y(20,i*20),depth-1,MindControlLine){
                        direction = i*20
                        image_angle = i*20
                    }
                }
                if !other.bean or shape != 0 {
                    audio_play_sound(sndFloop,10,0)
                    charmed= 1
					charmer_party = other.party
                    mind_clearable = 0
                }else{
                    audio_play_sound(sndOdd,10,0)
                    HP =0 
                    deathReason = 2
					var giant;
					giant = enemy_create(x,y,63)
                    with (giant){
						position_init(other.z,other.height)
                    }
					giant.charmed = !charmed
					giant.charmer_party = other.party
                    giant.mind_clearable = 0
                }
                }else{
                    atkobj=other.id
                }
            }
            
            if other.object_index=Anvil{
                if other.falling=0 atkobj=other.id else exit;
            }
        }
        //开始攻击
        if instance_exists(atkobj) {
			mode=2
            if is_child_of(atkobj,Weapon) {
                with atkobj 
				{
					behurt(other.damage, 1, 0, 0)
				}
				
				if (object_index == SpellZombie)
				{
					HP += damage;
					part_particles_create(partSystem, random_range(x-sprite_width/2, x+sprite_width/2), random_range(y-sprite_height, y), global.partHealthStar, 1);
				}
            }
		}
    }
}

