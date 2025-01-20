event_inherited()

if pausing exit;

cry_timer = timer_go(cry_timer);
if(cry_timer <= 0)
{
	if !frozen
	and !audio_is_playing(sndSkeleton1) 
	and !audio_is_playing(sndSkeleton2) 
	and !audio_is_playing(sndSkeleton3) and mode!=0 and LevelMain.death!=1{
	    audio_play_sound(choose(sndSkeleton1,sndSkeleton2,sndSkeleton3),10,0)
	}
	cry_timer = 150;
}

body_index = (HP<=maxHP/2)

if(dead){
    if(deathReason=1)
	{
        if(image_angle>-90)
			image_angle-=5
        xspeed=0
        image_index=0
    }
}
	

if mode!=0 and !unable and !dead{

	with Object{
	    if row=other.row and !invisible and party!=other.party and Theight<=other.Theight+66 and Theight+bbox_bottom-bbox_top>=53 and !dead{
	        if other.image_xscale < 0 {
	            if x>other.x other.atkobj=id
	        }else{
	            if x<other.x other.atkobj=id
	        }
	    }
	}

	if (!instance_exists(atkobj) or x>940)
	{
		atkobj=-4;
	}
	else
	{
		if !(x<=940 and row=atkobj.row and !atkobj.invisible and !unable and atkobj.Theight<=Theight+66 and !dead)
		{
	        atkobj=-4
	    }
	}


	if( atkobj==-4)
	{
		mode = 1;
	}
	else if (instance_exists(atkobj))
	{
		mode=2
	}

    
	if (mode==2) {
	    position_set_speed(0,0,0)
	    if !shooting 
			bow_warp+=(10-bow_warp)/15 * damageModifier
	    if bow_warp>=9.99{
			var arw;
	        arw=instance_create_depth(x,y-53*image_yscale,depth,Arrow)
	        arw.party=party;
	        arw.height=53*image_yscale+height;
	        arw.z=z;
	        arw.damage=100;
	        arw.row=row;
	        arw.image_xscale=-1*image_xscale;
	        arw.image_yscale=image_yscale
	        arw.xspeed=-14*image_xscale;
	        arw.owner=id
	        shooting=1;
	    }
	}else bow_warp-=(bow_warp-0)/2*speedModifier;
    
    
	if shooting{
	    bow_warp-=1*speedModifier;
	    bow_warp = max(0,bow_warp);
	    if (bow_warp <= 0) 
			shooting=0;
	}
}
else 
{
	position_set_speed(0,0,0)
}

var limbSpeed;
	limbSpeed=1/power(2,abs(speedModifier));

if mode=1 and !dead{
	leg_a+=1*speedModifier
	leg_angle=sin(leg_a/5)*25
}else {
	leg_a=0
	leg_angle*=limbSpeed;
}