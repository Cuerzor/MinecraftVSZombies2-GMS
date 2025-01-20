var taken_damage, parts, damage_taken;

damage_taken = true;
if (invincible) damage_taken = false;
if (object_index == Wither)
{
	if (armored)
		damage_taken = false;
}
taken_damage = other.damage;
parts = 0

#region 反射壁
if (object_index == ReflectionBarrier)
{
	if (other.damage > 0 and !(other.nonexpendable or other.infinite_pierce or other.pierce_times > 0) and other.object_index != Note)
	{
		if (!damage_taken) 
		{
			var sound = audio_play_sound(sndReflection,10,0);
			audio_sound_pitch(sound,random_range(0.75,1.5))
		}
		bullet_create(other.x, other.z, other.height, Danmaku, other.damage, -10 * image_xscale, 0, 0, party)
	}
}
#endregion

#region 是否受到伤害
if (damage_taken)
{
	#region 减速
	if (other.object_index == IceBolt)
	{
		if (!slowness)
		{
			audio_play_sound(sndFreeze,10,0)
		}
		slowness_timer = 300;
	}
	#endregion

	#region 粒子
	if (armor_type == 0 or armor_type == 3)
	{

		if other.damage_type = 0{
		    switch texture{
		        case 3:case 6:case 10:
					parts = 1
            
		        break;
		    }
		}else if other.damage_type = 1 {
		    if texture == 3{
		        parts = 1
		    }
		}else if other.damage_type = 2 {
		    if texture == 1{
		        parts = 2
		    }
		}
	
		//碎砾
		if (parts == 1){
			var stone;
		    stone=part_emitter_create(partSystem)
		    part_emitter_region(partSystem,stone,x-sprite_width/2,x+sprite_width/2,y,y-sprite_height,ps_shape_rectangle,ps_distr_linear)
		    if texture=3 {
		        part_type_color1(global.partCrack,c_dkgray)
				if object_index == HellChariot part_type_color1(global.partCrack,make_color_rgb(48,24,28))
				if object_index == Wither part_type_color1(global.partCrack,c_black)
			}else if texture=6 {
		        part_type_color1(global.partCrack,c_aqua)
			}else if texture == 10{
				part_type_color1(global.partCrack,make_color_rgb(226,220,165))
				if object_index == SoulSand part_type_color1(global.partCrack,make_color_rgb(70,53,41))
			}
		    part_emitter_burst(partSystem,stone,global.partCrack,3)
		    part_emitter_destroy(partSystem,stone)
		}
		//血肉
		else if (parts == 2){
			var blood;
		    blood=part_emitter_create(partSystem)
		    part_emitter_region(partSystem,blood,other.x,other.x,other.y,other.y,ps_shape_ellipse,ps_distr_linear)
		    part_type_life(global.partDotGravity,15,15)
		    part_type_gravity(global.partDotGravity,0.5,270)
		    part_type_speed(global.partDotGravity,1,5,0,0)
		    if object_index == Spider or object_index == CaveSpider part_type_color1(global.partDotGravity,c_green)
		    else part_type_color1(global.partDotGravity,c_red)
		    part_type_direction(global.partDotGravity,60,120,0,5)
		    part_emitter_burst(partSystem,blood,global.partDotGravity,10)
		    part_emitter_destroy(partSystem,blood)
		}
	}
	#endregion
	
	//伤害加成
	if other.object_index == Knife and object_index=Werewolf taken_damage *= 2
	if other.object_index == GoldenBall and (object_index==Dullahan or object_index==DullahanHead) taken_damage *= 2

	//受伤
	behurt(taken_damage,1,other.damage_type,0)
	
	#region 受伤音效
		if armor_type and armor_type!=3 
		    hurt_sound_play(armor_texture,other.damage_type,other.object_index==Cobble)
		else 
		    hurt_sound_play(texture,other.damage_type,other.object_index==Cobble)
	#endregion

}
#endregion

#region 让子弹消失
with other{
    if !infinite_pierce and !nonexpendable and pierce_times >= 0{
        if object_index == Knife{
            if able=1 
                if other.texture!=3 and other.texture!=4 and other.armor_texture!=3 and other.armor_texture!=4
                    instance_destroy()
        }
        else if object_index == Dart {
        }
        else instance_destroy()
    }
}
#endregion