if pausing exit;
var JC,pierce;

#region 穿刺判断
pierce=1
var i;

if !other.nonexpendable{
    for (i=1;i<=other.pierce_number;i+=1){
        if (id == other.pierce_object[i]) pierce=0
    }
    if pierce = 1{
        if !(other.pierce_times <= 0 and !other.infinite_pierce){
            other.pierce_times -= 1
            other.pierce_number += 1
            other.pierce_object[other.pierce_number] = id
        }
    }
}
#endregion

//if other.object_index!=LargeSnowball 
var bullet_center=other.Theight-other.hoffset,
bullet_height=(other.bbox_bottom-other.bbox_top)/2,
;

    JC=(bullet_center + (bullet_height)/2 > Theight 
        and bullet_center - (bullet_height)/2 <= Theight + (bbox_bottom-bbox_top));
//else 
//    JC=1
#region 判断
if other.party!=party and mode!=0 and JC && HP>0 and other.owner!=id and pierce{
	
	var collided = true;
	switch (other.object_index)
	{
		case FireBall: 
			collided = (row != other.atkrow); 
			break;
		case Knife: 
			collided = (other.able and !other.rebounded);
			break;
		case PsychicSphere:
			collided = (!charmed);
			break;
		case Dart:
			collided = (!other.rebounded and !other.sticking);
			break;
		case GoldenBall:
			collided = (row != other.attacked_row);
			break;
		case Note:
			collided = (id != other.attacked_obj);
			break;
	}
	
    if(row=other.row and collided){

		switch (other.object_index){
			case Knife :
				#region 飞刀
				if other.able=1 {
					with other event_user(0)
                    if armor_type and armor_type!=3 {
                        if armor_texture=4{
                            other.rebounded=1
                            hurt_sound_play(armor_texture,2,0)
                        }else zombie_hurt()
                    }else {
                        if texture!=3 and texture!=4 zombie_hurt()
                        else {
                            other.rebounded=1
                            hurt_sound_play(texture,2,0)
                        }
                    }
                }
				#endregion
				break;
				
			case Bandage:
				#region 绷带
				if object_index!=Mummy and object_index!=Anubisand{
					with other event_user(0)
					if shape=0 {
						var zombie;
						zombie=instance_create_depth(x,y,0,Mummy)
						with zombie{
							position_init(other.z,other.height)
						}
						zombie.mode=1
						zombie.row=row
						zombie.type=8
						zombie.original_party = other.party;
						audio_play_sound(sndPulse,10,0)
						var Jute;
						Jute=part_system_create()
						part_system_depth(Jute,depth-1)
						var hurt;
						hurt=part_emitter_create(Jute)
						part_emitter_region(Jute,hurt,x-sprite_width/2*image_xscale,x+sprite_width/2*image_xscale,y-sprite_height*image_yscale,y,ps_shape_ellipse,ps_distr_linear)
    
						part_type_color_rgb(global.partCrack,196,196,189,189,123,123)
						part_emitter_burst(Jute,hurt,global.partCrack,64)
    
						part_emitter_destroy(Jute,hurt)
						ps_destroy(Jute)
						instance_destroy()
					}else if shape=1 {
						behurt(1800,1,1,0)
					}with other instance_destroy()
				}
				#endregion
				break;
				
			case PsychicSphere:
				#region 精神球体
				if !charmed{
					with other event_user(0)
					if !glow_guard and !loyal{
						charmed = 1
						charmer_party = other.party
						audio_play_sound(sndMindControl,10,0)
						controller = other.owner
					}else{
						audio_play_sound(sndMindClear,10,0)
					}
					with other instance_destroy()
				}
				#endregion
				break;
				
			case GravitationSphere:
				#region 无直接伤害
				with other event_user(0)
				#endregion
				break;
				
			case Dart :
				#region 飞镖
				with other event_user(0)
                zombie_hurt()
                    
                if armor_texture=4 or texture=2 or texture=3 or texture=4{
                    other.rebounded=1
                    other.xspeed=-other.xspeed/5*2
                }else{
                    other.sticking=1
                    other.stickObj=id
                    other.stickx=x-other.x
                    other.stickh=height-other.height
					with(other)
					{
						position_set_speed(0,0,0);
					}
                }
				#endregion
				break;
				
			case Boulder:
				#region 巨石
				with other event_user(0)
                knockback_speed+=6.32*sign(other.xspeed)
                zombie_hurt()
				#endregion
				break;
				
			case GoldenBall:
				#region 金球
					with other event_user(0)
					zombie_hurt()
					
					if other.party == global.OwnParty{
						item_create(x,z,1,Emerald)
					}
				#endregion
				break;
				
			default:
				#region 默认
				with other event_user(0)
				if (!other.explosive)
					zombie_hurt()
				#endregion
				break;
		}
    }
}
#endregion