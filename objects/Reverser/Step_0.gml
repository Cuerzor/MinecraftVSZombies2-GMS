event_inherited()

if pausing exit;

cry_timer = timer_go(cry_timer);
if (cry_timer <= 0)
{
	if !audio_is_playing(sndWitherSkeleton1) 
	and !audio_is_playing(sndWitherSkeleton2) 
	and !audio_is_playing(sndWitherSkeleton3) and mode!=0 and LevelMain.death!=1
	{
	    audio_play_sound(choose(sndWitherSkeleton1,sndWitherSkeleton2,sndWitherSkeleton3),10,0)
	}
	cry_timer = 150;
}

body_index = (HP<=maxHP/2)

var standing,boss;
standing = summoner and x < level_right_border - 100
boss= -4

if standing = 1 xspeed = 0

with Boss{
    if (object_index != SekibankiHead) boss = id
}
if boss{
    if boss.dead summoner = 0
    if summoner == 1 and abs(boss.z-z)>10 and !castering and mode == 1{
        z += sign(boss.z-z)*abs(move_speed)
        standing = 0
    }
 
}else summoner = 0

var limbSpeed;
limbSpeed=1/power(2,abs(speedModifier));

if mode=1 and castering = 0 and !dead and !standing{
    leg_a+=1*speedModifier
    leg_angle=sin(leg_a/5)*25
}else{
    leg_a=0
    leg_angle*=limbSpeed
}
            
if mode=2 and !dead{
    hand_a+=1 * damageModifier
    hand_angle=-(sin(hand_a/2)+1)*10
}else {
    if castering = 1 and !dead{
        if hand_angle>-10 hand_angle-=1
    }else{
        if mode=0 or standing and !castering{
            hand_a+=1*speedModifier
            hand_angle=sin(hand_a/7)*5
        }else{
            hand_a=0
            hand_angle*=limbSpeed
        }
    }
}
        


if(dead){
    if(deathReason=1){
        if(image_angle>-90)image_angle-=5
        xspeed=0
        image_index=0
    }
}
with Object{
    if object_get_parent(object_index) != Boss and object_get_parent(object_index) != Obstacle{
    if row>=other.row-1 and row<=other.row+1 and !invisible and !dead and ((x>other.x) xor sign(other.image_xscale)) and party!=other.party and !charmed and Theight<=other.Theight+100
        other.aimobj=id
    }
}
if !instance_exists(aimobj) 
    aimobj=-4
else 
if !(aimobj.row>=row-1 and aimobj.row<=row+1 and !aimobj.invisible and !dead and ((aimobj.x>x) xor sign(image_xscale)) and aimobj.party!=party and !aimobj.charmed and aimobj.Theight<=Theight+100) 
    aimobj=-4


//ж
if !unable and !dead{
	var enemy_found;
    if aimobj{
        enemy_found = 1
    }else{
        enemy_found = 0
    }
    if mode == 1 attack_timer=alarm_go_value(attack_timer,speedModifier)
    if alarm_triggered(attack_timer) {
        attack_timer = 300
        if enemy_found {
            castering = 1
			aim_x = aimobj.x
            aim_y = aimobj.Theight
            aim_z = aimobj.z
        }
    }
}else position_set_speed(0,0,0)

if castering = 1 {
    position_set_speed(0,0,0)
    if hand_angle<=-10{
        if !sphere{
            sphere = instance_create_depth(x-20*image_xscale,y-75*image_yscale,depth-1,PsychicSphere)
            sphere.aim_x = aim_x
            sphere.aim_y = aim_y
            sphere.aim_z = aim_z
            sphere.image_xscale = image_xscale
            sphere.image_yscale = image_yscale
            sphere.owner = id
            with sphere position_init(other.z,other.height+75)
            sphere.party = party
        }
        if !instance_exists(sphere){
            castering = 0
            sphere = -4
        }
    }
}

shadow_alpha=height/64+1
shadow_xscale=(800-height)/800
shadow_yscale=(800-height)/800
