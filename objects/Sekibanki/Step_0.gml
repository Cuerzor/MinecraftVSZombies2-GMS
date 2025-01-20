event_inherited()



if pausing exit;

//

if dead and !LevelMain.clear{
    if music != mscTeruharijou {
        mm_play(mscTeruharijou)
        music = mscTeruharijou
        musicVolumeModifier = 0
    }
    musicVolumeSpeed = 1/60
    mm_set_volume(mscSekibanki,mm_get_volume(mscSekibanki)-1/60)
    if mm_get_volume(mscSekibanki) <= 0 mm_stop(mscSekibanki)
    EnemyController.wave = 42
}

actPausing=0

if Lcape_angle>=LUarm_angle Lcape_speed-=1
if Rcape_angle<=RUarm_angle Rcape_speed+=1
Lcape_angle += Lcape_speed
Rcape_angle += Rcape_speed
Lcape_angle=max(Lcape_angle,LUarm_angle)
Rcape_angle=min(Rcape_angle,RUarm_angle)
if Lcape_angle==LUarm_angle Lcape_speed=0
if Rcape_angle==RUarm_angle Rcape_speed=0

var controlled;
controlled = 0
with Reverser{
    if summoner = 1 and !dead and party == other.party controlled = 1
}
if controlled =0 {
    if !dead audio_play_sound(sndMindClear,10,0)
    HP = 0
}



if height> 1 {
    yspeed -=2
    
    if height+yspeed <=0  {
        if yspeed<-10 if !dead {
            sekibanki_action_play(1)
            xspeed = 0
        }
        height = 0
        yspeed = max(0,yspeed);
    }
}
else {
    height = 0
    yspeed = max(0,yspeed);
}

if dead if action!= 2 sekibanki_action_play(2)

if death actPausing=1

right_leg_first = 0
if !actPausing {
    switch action{
        case 1:sekibanki_action_debut(speedModifier)
            if actionFrame>30 right_leg_first = 1
        break;
        case 2:sekibanki_action_faint(speedModifier)
        break;
    }
}

//ʱ
actiontimer=alarm_go(actiontimer)
if action!=0 or dead actiontimer=90
if actiontimer=0{
}

height = max(0,height)


mode=1
if action=2 or action=3 or action=4 mode=2

shadow_x=x
shadow_y=ground
shadow_xscale=max((400-height)/400,0)
shadow_yscale=max((400-height)/400,0)


