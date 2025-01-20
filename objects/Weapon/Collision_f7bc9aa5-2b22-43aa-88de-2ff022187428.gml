if pausing or spectral exit;

var vanish = false;
if (object_index == LightningOrb)
{
	vanish = true;
}

//Not Piecing
var pierce,i;
pierce=1

if !other.nonexpendable{
    for (i=1;i<=other.pierce_number;i+=1){
        if id == other.pierce_object[i] pierce=0
    }
    if pierce = 1{
        if !(other.pierce_times <= 0 and !other.infinite_pierce){
            other.pierce_times -= 1
            other.pierce_number += 1
            other.pierce_object[other.pierce_number] = id
        }
    }
}


var JC;
if object_index == Pistenser{
	JC=(((other.Theight + other.sprite_height/2 > Theight
		and other.Theight - other.sprite_height/2 <= Theight + (bbox_bottom-bbox_top) + Length) 
		or other.object_index == LargeSnowball) 
		and is_collided)
}
else
{
	JC=((other.Theight + other.sprite_height/2 > Theight
	and other.Theight - other.sprite_height/2 <= Theight + (bbox_bottom-bbox_top)) 
	or other.object_index == LargeSnowball)
}



with other{
	if place_meeting(x,y,other.protector){
		with other.protector event_perform(ev_collision,id)
	}
}
//音符盒和音符
if (object_index == NoteBlock and other.object_index == Note and other.party == party and other.owner == id and other.attacked_obj != id)
{
	other.damage = other.basic_damage
	basic_xscale = 1.1;
	basic_yscale = 1.1;
	other.xspeed = -other.xspeed
	other.zspeed = -other.zspeed
	other.yspeed = -other.yspeed
	other.attacked_obj = id;
}
//受伤
else
{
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
		case Bandage:
			collided = (!instance_exists(curse_bound));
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
	
	if (collided and other.party!=party and other.row=row and pierce and JC and !embable and other.owner!=id){
    
		if (!vanish)
		{
			switch (other.object_index){
				case Knife :
					with other event_user(0)
					if texture=3 or texture=4{
						weapon_play_sound(sound,2)
						other.rebounded=1
					}else {
						weapon_hurt()
						if texture=1{
							hurt_sound_play(texture,2,0)
							var blood;
							blood=part_emitter_create(partSystem)
							part_emitter_region(partSystem,blood,other.x,other.x,other.y,other.y,ps_shape_ellipse,ps_distr_linear)
							part_type_life(global.partDotGravity,15,15)
							part_type_gravity(global.partDotGravity,0.5,270)
							part_type_speed(global.partDotGravity,1,5,0,0)
							part_type_color1(global.partDotGravity,c_red)
							part_type_direction(global.partDotGravity,60,120,0,5)
							part_emitter_burst(partSystem,blood,global.partDotGravity,10)
							part_emitter_destroy(partSystem,blood)
						}
					}
					break;
					
				case Bandage:
					with other event_user(0)
					curse_bound=instance_create_depth(x,y,depth+1,Bound)
					curse_bound.obj=id
					curse_bound.row=row
					with curse_bound{
						position_init(other.z,other.height)
					}
					with (other) 
						instance_destroy()
					break;
				
				case GravitationSphere:
					with other event_user(0)
					break;
				
				case PsychicSphere:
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
					break;
				case Dart :
					with other event_user(0)
		            weapon_hurt()
                    
		            if texture=2 or texture=3 or texture=4{
		                other.rebounded=1
		                other.xspeed=-other.xspeed/5*2
		            }else{
		                other.sticking=1
		                other.stickObj=id
		                other.stickx=x-other.x
		                other.stickh=height-other.height
		            }
					break;

				default:
					with other event_user(0)
					if (!other.explosive)
						weapon_hurt()
				break;
			}
		}
		else
		{
			if (object_index == LightningOrb and bean)
			{
				repeat(3)
				{
					with (bullet_create(x, z, 32, ChargedBolt, 80, 5 * image_xscale, 0, 0, party))
					{
						owner = other.id;
					}
				}
			}
			with (other) 
				instance_destroy()
			audio_play_sound(choose(sndEnergyShieldHit1,sndEnergyShieldHit2,sndEnergyShieldHit3,sndEnergyShieldHit4),10,0)
		}
	}
}