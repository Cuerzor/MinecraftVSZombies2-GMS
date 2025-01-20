event_inherited()


if mode == 0 horse.mode = 0

if pausing exit;

cry_timer = timer_go(cry_timer);
if (cry_timer <= 0)
{
	if !frozen
	and !audio_is_playing(sndWitherSkeleton1) 
	and !audio_is_playing(sndWitherSkeleton2) 
	and !audio_is_playing(sndWitherSkeleton3) and mode!=0 and LevelMain.death!=1{
	    audio_play_sound(choose(sndWitherSkeleton1,sndWitherSkeleton2,sndWitherSkeleton3),10,0)
	}
	cry_timer = 150;
}



body_index = (HP<=maxHP/2)



if !instance_exists(horse) or row_changing{
	riding = 0
}else{
	if horse.dead or horse.party != party or horse.row_changing riding = 0
}

if !dead{

if riding{
	var f;
	f= (2*(sign(horse.image_xscale)==sign(horse.image_yscale))-1)
	x=horse.x+rotary_x(0,-18,horse.image_angle*f,horse.image_xscale,horse.image_yscale)
	height=horse.height+rotary_y(0,18,horse.image_angle*f,horse.image_xscale,horse.image_yscale)
	z=horse.z
	NoGravity = true;
	image_angle = horse.image_angle
	if entered_house horse.entered_house = 1
	if horse.entered_house entered_house = 1
	
}else{
	NoGravity = false;
	if !dead{
		image_angle = 0
	}
	event_user(0)
}
}

var limbSpeed;
limbSpeed=1/power(2,abs(speedModifier));

if mode=0{
    hand_a+=1
    hand_angle=sin(hand_a/7)*5
}else {
	if riding == 0{
		if mode=1 and !dead {
			leg_a+=1*speedModifier
			ileg_angle=sin(leg_a/5)*25
			oleg_angle=-sin(leg_a/5)*25
		}else {
			leg_a=0
			ileg_angle*=limbSpeed
			oleg_angle*=limbSpeed
		}
	}else{
		leg_a=0
		ileg_angle=(ileg_angle+105)*limbSpeed-105
		oleg_angle=(oleg_angle+75)*limbSpeed-75
	}
    
    if mode=2 and !dead{
        hand_a+=1 * damageModifier
        hand_angle=-(sin(hand_a/2)+1)*10
    }else {
        hand_a=0
        hand_angle*=limbSpeed
    }
}

if(dead){
    if(deathReason=1){
        if(image_angle>-90)
			image_angle-=5
        xspeed=0
        image_index=0
    }
}
if mode=2{
	xspeed=0
}       