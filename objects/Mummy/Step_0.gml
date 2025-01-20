event_inherited()

if pausing exit;

cry_timer = timer_go(cry_timer);
if (cry_timer <= 0)
{
	if !frozen 
	and !audio_is_playing(sndMummy1) 
	and !audio_is_playing(sndMummy2) 
	and !audio_is_playing(sndMummy3) and mode!=0 and LevelMain.death!=1{
	    audio_play_sound(choose(sndMummy1,sndMummy2,sndMummy3),10,0)
	}
	cry_timer=150
}

body_index = (HP<=maxHP/2)

var limbSpeed;
limbSpeed=1/power(2,abs(speedModifier));

if mode=0{
    hand_a+=1
    hand_angle=sin(hand_a/7)*5
}else {
    if mode=1 and !dead {
        leg_a+=1*speedModifier
        leg_angle=sin(leg_a/5)*25
    }else {
        leg_a=0
        leg_angle*=limbSpeed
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

if mode=1 and !unable bandage=alarm_go_value(bandage,speedModifier)

if ceil(bandage)=0{
    bandage=abs(round(160/basic_xspeed))
    arw=instance_create_depth(x,y-53*image_yscale,depth,Bandage)
    arw.height=53*image_yscale+height
    arw.z=z
    arw.party=party
    arw.xspeed=-7*image_xscale
    arw.image_xscale=image_xscale
    arw.image_yscale=image_yscale
    arw.owner=id
}



