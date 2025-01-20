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
if (alarm_triggered(cry_timer))
{
	if !frozen
	and !audio_is_playing(sndSkeleton1) 
	and !audio_is_playing(sndSkeleton2) 
	and !audio_is_playing(sndSkeleton3) and mode!=0 and LevelMain.death!=1
	{
	    audio_play_sound(choose(sndSkeleton1,sndSkeleton2,sndSkeleton3),10,0)
	}
	cry_timer = 150;

}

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

body_index = (HP<=maxHP/2)

if(dead)
{
    if(deathReason=1)
	{
        if(image_angle>-90)image_angle-=5
        xspeed=0
        image_index=0
    }
}

var limbSpeed;
	limbSpeed=1/power(2,abs(speedModifier));

if mode=0{
    arm_a+=1
    arm_angle=sin(arm_a/7)*5
}else {
    if mode=1 and !dead {
        leg_a+=1*speedModifier
        leg_angle=sin(leg_a/5)*25
    }else {
        leg_a=0
        leg_angle*=limbSpeed
    }
    
    if mode=2 and !dead{
        arm_a+=1 * damageModifier
        arm_angle=-(sin(arm_a/2)+1)*10
    }else {
        arm_a=0
        arm_angle*=limbSpeed
    }
}