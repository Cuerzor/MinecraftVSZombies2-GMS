
event_inherited()

if pausing exit;

cry_timer =timer_go(cry_timer);
if (cry_timer <= 0)
{
	if !frozen 
	and !audio_is_playing(sndWolf1) 
	and !audio_is_playing(sndWolf2) 
	and !audio_is_playing(sndWolf3) and mode!=0 and  LevelMain.death!=1{
	    audio_play_sound(choose(sndWolf1,sndWolf2,sndWolf3),10,0)
	}
	cry_timer = 150;
}


var legUsing,handUsing,rhandUsing,headUsing;
legUsing=0
handUsing=0
rhandUsing=0
headUsing=0

if mode=0{
    handUsing=1
    rhandUsing=1
    hand_a+=1*speedModifier
    rhand_a+=1*speedModifier
}else {
    if !dead{
        if mode=1{
            leg_a+=1*speedModifier
            hand_a+=1*speedModifier
            rhand_a+=1*speedModifier
            legUsing=1
            handUsing=1
            rhandUsing=1
        }
        if mode=2{
            xspeed=0
            if wolf{
                head_a+=0.75 * damageModifier
                headUsing=1
            }else {
                rhand_a+=1 * damageModifier
                rhandUsing=2
            }
        }
    }
}

var limbSpeed;
limbSpeed=1/power(2,abs(speedModifier))

if handUsing {
    if handUsing=1 hand_angle=sin(hand_a/5)*(5+20*mode)
}else {
    hand_a=0
    hand_angle*=limbSpeed
}

if rhandUsing {
    if rhandUsing=1 rhand_angle=-sin(hand_a/5)*(5+20*mode)
    if rhandUsing=2 rhand_angle=-(sin(rhand_a/2)+1)*12.5
}else {
    rhand_a=0;
    rhand_angle*=limbSpeed
}

if legUsing{
    if legUsing=1 leg_angle=sin(leg_a/5)*25 
}else {
    leg_a=0;
    leg_angle*=limbSpeed
}

if headUsing {
    if headUsing=1 head_angle=(1+sin(head_a/2))*12.5 
}else {
    head_a=0;
    head_angle*=limbSpeed
}

if(dead){
    if(deathReason=1){
        if wolf=1 or changing=1 {
            image_speed=0
            if sprite_index!=sprWolfDeath{
                image_index = 0
                sprite_index=sprWolfDeath
            }
            if round(image_index)<2 image_index+=0.3
        }
		else
		{
			if(image_angle>-90) image_angle-=5
		}
        xspeed=0
    }
}

if HP<=300 and !dead{
    if privateSpeedBoost<3 {
        privateSpeedBoost+=(privateSpeedBoost+1)/5
        privateSpeedBoost=min(privateSpeedBoost,3)
    }
}

//attack_height
if (changing == 1 or wolf == 1) attack_height = 45
else attack_height = 75

if HP<=300 and !dead{
    if wolf=0 {
        image_index=0
        changing=1
    }
    if changing=1 and body_angle>=90 {
        wolf=1
        changing=0
        sprite_index=sprWolf
    }
if changing{
    body_angle+=15
}
}
if mode=2 xspeed=0

