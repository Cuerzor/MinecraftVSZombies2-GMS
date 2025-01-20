event_inherited()

if (pausing) 
{
	if (audio_exists(rise_sound))
	{
		audio_stop_sound(rise_sound)
	}
	exit;
}

cry_timer = timer_go(cry_timer);
if (cry_timer <=0)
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

if (height < 0 and buried)
{	
	part_type_life(global.partDirt,15,15)
    part_type_speed(global.partDirt,2.5,2.5,0,0)
	part_particles_create(partSystem, random_range(x-30,x+30) ,z, global.partDirt, 2*global.ParticleModifier )
	part_type_life(global.partDirt,30,30)
    part_type_speed(global.partDirt,1,1,0,0)
	if (!audio_exists(rise_sound))
	{
		rise_sound = audio_play_sound(sndDirtRise,10,1)
	}
	height += 5;
}
else
{
	if (audio_exists(rise_sound))
	{
		audio_stop_sound(rise_sound)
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

}
else 
{
	position_set_speed(0,0,0)
}

var limbSpeed;
	limbSpeed=1/power(2,abs(speedModifier));

if (mode==2 and !unable and !dead) {
	position_set_speed(0,0,0)
	
	var cast_speed = 1*speedModifier;
	if (is_skip_over(arm_a,cast_speed, 4*pi)){
		switch (kind)
		{
			case 0:
				audio_play_sound(sndFire,10,0)
				var bolt;
			    bolt=instance_create_depth(x,y-53*image_yscale,depth,FireBolt)
			    bolt.party=party;
			    bolt.height=53*image_yscale+height;
			    bolt.z=z;
			    bolt.damage=40;
			    bolt.row=row;
			    bolt.image_xscale=-1*image_xscale;
			    bolt.image_yscale=image_yscale
			    bolt.xspeed=-14*image_xscale;
			    bolt.owner=id
				break;
		
			case 1:
				audio_play_sound(sndSnow,10,0)
				var bolt;
			    bolt=instance_create_depth(x,y-53*image_yscale,depth,IceBolt)
			    bolt.party=party;
			    bolt.height=53*image_yscale+height;
			    bolt.z=z;
			    bolt.damage=20;
			    bolt.row=row;
			    bolt.image_xscale=-1*image_xscale;
			    bolt.image_yscale=image_yscale
			    bolt.xspeed=-14*image_xscale;
			    bolt.owner=id
				break;
				
			case 2:
				repeat(3)
				{
					audio_play_sound(sndSnow,10,0)
					var bolt;
				    bolt=instance_create_depth(x,y-53*image_yscale,depth,ChargedBolt)
				    bolt.party=party;
				    bolt.height=53*image_yscale+height;
				    bolt.z=z;
				    bolt.damage=20;
				    bolt.row=row;
				    bolt.image_xscale=-1*image_xscale;
				    bolt.image_yscale=image_yscale
				    bolt.xspeed=-3*image_xscale;
				    bolt.owner=id
				}
				break;
		}
	}
	arm_a+=cast_speed
	arm_a = arm_a mod (8*pi);
	arm_angle=min(0, -sin(arm_a/5)*45)
}
else 
{
	arm_a = 0;
	arm_angle *= limbSpeed;
}

if mode=1 and !dead{
	leg_a+=1*speedModifier
	leg_angle=sin(leg_a/5)*25
}else {
	leg_a=0
	leg_angle*=limbSpeed;
}