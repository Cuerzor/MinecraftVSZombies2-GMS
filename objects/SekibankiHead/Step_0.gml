event_inherited()

position_update(-12)
if pausing exit;

fly_timer = timer_go(fly_timer);
if (alarm_triggered(fly_timer))
{
	flying = true;
	image_a = image_angle;
}


HP = 7521
if z<=88 {
    z=87
    move_zspeed *=-1
}else if z>=660 {
    z=659
    move_zspeed*=-1
}
if x>=1012 {
    move_xspeed*=-1
    x=1011
}else if x<=244 {
    move_xspeed*=-1
    x=245
}

dead = Sekibanki.dead
if dead {
    HP = 0
    mask_index = sprEmpty
}

if (!dead){

if (action_mode != 3){
    laser_a += random(0.1)*speedModifier
    laser_angle = sin(laser_a)*25 +225
}else{
    laser_a += 0.1*speedModifier
    laser_angle = sin(laser_a)*45 +225
}
laser_a = laser_a mod (2*pi)

flying_angle = flying_angle mod 360


if (flying){
    yspeed = 0
    flying_frame+=1*speedModifier
    flying_frame=min(60,flying_frame)
    image_angle = lerp(image_a,0, ease_in_and_out(min(30,flying_frame) / 30))
    height = lerp(0,80, ease_in_and_out(min(30,flying_frame) / 30))
    if (action_mode == 0 and flying_frame == 30) event_user(0)
    if (action_mode == 1 and flying_frame == 59) event_user(1)
    if (action_mode == 2 and flying_frame == 59) event_user(2)
    if (action_mode == 3 and flying_frame == 59) event_user(3)
    if (spliting){
        z += (target_z-z)*1.5/2
    }
    if (action_mode != 0){
        if flying_frame < 59 {
            move_xspeed = move_xspeed *13 /18
            move_zspeed = move_zspeed *13 /18
        }
    }
    
    if flying_frame == 60 {
        
        switch (action_mode){
            case 0:
                action_mode = 1
                flying_frame = 58
            break;
            case 2:
                if x>flying_originx+40 move_xspeed-=0.3
                if x<flying_originx-40 move_xspeed+=0.3
                move_xspeed = max(-9,move_xspeed)
                move_xspeed = min(9,move_xspeed)
                if z>flying_originz+40 move_zspeed-=0.3
                if z<flying_originz-40 move_zspeed+=0.3
                move_zspeed = max(-9,move_zspeed)
                move_zspeed = min(9,move_zspeed)
            break;
            case 3:
				var spd = 1.75/power(2,abs(speedModifier));
                x += (Sekibanki.x+40-x)*spd;
                z += (target_z-z)*spd;
            break;
        }
        if (action_mode != 0){
            spliting = 0
            action_timer = alarm_go_value(action_timer,speedModifier)
            if (alarm_triggered(action_timer)){
                action_mode += 1
                if action_mode > 3 action_mode = 1
                shooting_laser = 0
                flying_frame = 30
                action_timer = 150
            }
        }
    }
}

}else{
    image_index = 1
    shooting_laser = 0
}


if (!stop or !flying or dead) {
    if !(height <= 0 and abs(yspeed) <=1) yspeed-=0.5
    else yspeed =0
}else if (!flying) height=0

if (!flying or dead){
    image_angle+=-move_xspeed
    if yspeed<=0.6{
        stop=1
    }
    if (move_xspeed< 0){
        move_xspeed+=0.1
        move_xspeed=min(0,move_xspeed)
    }else if (move_xspeed> 0){
        move_xspeed-=0.1
        move_xspeed=max(0,move_xspeed)
    }
}

if height<=0{
    height=0
    if yspeed<-0.6 yspeed=-yspeed/5*2
    else yspeed = 0
    
    if (move_zspeed< 0){
        move_zspeed+=0.1
        move_zspeed=min(0,move_zspeed)
    }else if (move_zspeed> 0){
        move_zspeed-=0.1
        move_zspeed=max(0,move_zspeed)
    }
    
    
    
    if get_eheight(x+1,z)>get_eheight(x,z){
        move_xspeed-=get_eheight(x+1,z)-get_eheight(x,z)
    }
    else if get_eheight(x-1,z)>get_eheight(x,z){
        move_xspeed+=get_eheight(x-1,z)-get_eheight(x,z)
    }
}

image_angle=image_angle mod 360
if (image_angle > 180) image_angle = image_angle-360

xspeed = move_xspeed * speedModifier
zspeed = move_zspeed * speedModifier

