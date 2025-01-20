event_inherited()

if pausing exit;

body_index = (HP<=maxHP/2)



if mode!=0{
    if mode=2 and !dead{
        xspeed=0
    }
	
	laser_x += 0.03;
	laser_x = laser_x  mod 1.2;
	
	polygon_angle += 1;
	polygon_angle = polygon_angle mod 360;

	
}

if(dead){
    if(deathReason=1){
		if(image_angle>-90)
			image_angle-=5
        xspeed=0
        image_index=0
    }
}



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