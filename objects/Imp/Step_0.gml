event_inherited()

if pausing exit;

cry_timer = alarm_go(cry_timer)

if alarm_triggered(cry_timer) and ! dead{
    if !frozen
    and !audio_is_playing(sndImp1) 
    and !audio_is_playing(sndImp2) 
    and !audio_is_playing(sndImp3) 
    and mode!=0 and LevelMain.death!=1{
        audio_play_sound(choose(sndImp1,sndImp2,sndImp3),10,0)
    }cry_timer=150
}

if being_thrown == 1{
    x-=21*image_xscale
    if height<=0 being_thrown = 0
}

if mode!=0{
    if mode=2 and !dead{
        xspeed=0
    }

body_index = (HP<=maxHP/2)


if(dead){
    if(deathReason=1){
        if inWater {
            if height>-96 height-=3
            if height<=-96 {
                var bpe;
                bpe=part_emitter_create(partSystem)
                part_emitter_region(partSystem,bpe,x-10,x+10,ground+5,ground-5,ps_shape_ellipse,ps_distr_linear)
                if LevelMain.nightmare part_emitter_burst(partSystem,bpe,global.partBubbleRed,1)
                else part_emitter_burst(partSystem,bpe,global.partBubble,1)
                part_emitter_destroy(partSystem,bpe)
            }
        }
        if !inWater if(image_angle>-90)image_angle-=5
        xspeed=0
        image_index=0
    }
}

}


var limbSpeed;
limbSpeed=1/power(2,abs(speedModifier));

if mode=0{
    hand_a+=1
    hand_angle=sin(hand_a/7)*5
}else {
    if mode=1 and !dead {
        leg_a+=2*speedModifier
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

