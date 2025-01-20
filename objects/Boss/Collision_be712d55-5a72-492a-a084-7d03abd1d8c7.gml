if (pausing) exit;

var JC;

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

JC=(other.Theight + other.sprite_height/2 > Theight 
        and other.Theight - other.sprite_height/2 <= Theight + sprite_height);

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
	
    if((other.row == row or row == -4) and collided){
		
		switch (other.object_index){
			case Knife :
				if other.able=1 and other.rebounded=0{
					with other event_user(0)
					if armor_type {
						if armor_type!=3 {
							if armor_type=2{
								other.rebounded=1
								hurt_sound_play(armor_texture,2,0)
							}else zombie_hurt()
						}else zombie_hurt()
					}else {
						if texture!=3 and texture!=4 zombie_hurt()
						else {
							other.rebounded=1
							hurt_sound_play(texture,2,0)
						}
					}
				}
            break;
			case Bandage: case PsychicSphere: case GravitationSphere:
				with other event_user(0)
			break;
			
			case Dart :
				if !other.rebounded and !other.sticking{
					with other event_user(0)
					zombie_hurt()
                    
					if armor_type=2 or texture=2 or texture=3 or texture=4{
						other.rebounded=1
						other.xspeed=-other.xspeed/5*2
					}else{
						other.sticking=1
						other.stickObj=id
						other.stickx=x-other.x
						other.stickh=height-other.height
					}
				}
			break;

			case GoldenBall:
				with other event_user(0)
                zombie_hurt()
				if other.party == global.OwnParty
				{
					item_create(x,z,1,Emerald)
				}
			break;
			
			default:
				with other event_user(0)
				if (!other.explosive)
					zombie_hurt()
			break;
		}
    }
}