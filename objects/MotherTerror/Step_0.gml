event_inherited()
if pausing exit;

cry_timer = timer_go(cry_timer);
if (alarm_triggered(cry_timer))
{
	if !frozen 
	and !audio_is_playing(sndTerror1) 
	and !audio_is_playing(sndTerror2) 
	and !audio_is_playing(sndTerror3)and mode!=0 and  LevelMain.death!=1{
	    audio_play_sound(choose(sndTerror1,sndTerror2,sndTerror3),10,0)
	}
	cry_timer=150
}


body_index = (HP<=maxHP/2)

if(dead){
    if(deathReason=1){
        image_speed=0
        if sprite_index != sprMotherTerrorDeath {
            image_index=0
            sprite_index=sprMotherTerrorDeath
        }
        if round(image_index)<4 image_index+=0.3*speedModifier
        xspeed=0
        }
    }

if mode=2{
    xspeed=0
    image_speed=0.5*speedModifier
}

if (spawntimer > -1) spawntimer -= 1 * speedModifier
if (spawntimer <= 0) {
    isSpawnable = 1;
}


var limbSpeed;
limbSpeed=1/power(2,abs(speedModifier))

if mode!=0{
    if mode=1 and !dead{
        leg_a+=1 * speedModifier
        leg_angle=45+sin(leg_a/2)*11
    }else {
        leg_a=0
        leg_angle=45-((45-leg_angle)*limbSpeed)
    }
    if mode=2 and !dead{
        head_a+=1 * damageModifier
        head_angle=(1+sin(head_a/2))*7.5
    }else {
        head_a=0;
        head_angle*=limbSpeed
    }
}

