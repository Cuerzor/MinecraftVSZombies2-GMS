event_inherited()

if pausing exit;

NoGravity = 1
if !unable{
    NoGravity = true;
    if !dead{
		if height<20 height+=64/15 * speedModifier
        if height>20 height-=64/15 * speedModifier
        
    }
}else{
    NoGravity = false;
}



var limbSpeed;
limbSpeed=1/power(2,abs(speedModifier));

if mode=2 and !dead{
    head_a+=1 * damageModifier
    head_angle=(sin(head_a/2)+1)*10
}else {
    head_a=0
    head_angle*=limbSpeed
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