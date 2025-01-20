event_inherited()

if pausing exit;

cry_timer = timer_go(cry_timer);
if (cry_timer <= 0)
{
	if !audio_is_playing(sndWitherSkeleton1) 
	and !audio_is_playing(sndWitherSkeleton2) 
	and !audio_is_playing(sndWitherSkeleton3) and mode!=0 and LevelMain.death!=1
	{
	    audio_play_sound(choose(sndWitherSkeleton1,sndWitherSkeleton2,sndWitherSkeleton3),10,0)
	}
	cry_timer = 150;
}

body_index = (HP<=maxHP/2)

var limbSpeed;
limbSpeed=1/power(2,abs(speedModifier));

if mode=0{
    hand_a+=1
    hand_angle=sin(hand_a/7)*5
}else {
    if mode=1 and !dead {
        leg_a+=2*speedModifier
        leg_angle=sin(leg_a/5)*50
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

if(dead){
	if deathReason == 1{
		instance_destroy()
		var range;
		range = 80
		explode(x,y-sprite_height/2,z,party,range,300,0,1)
		
		audio_play_sound(choose(sndExplosion1,sndExplosion2,sndExplosion3,sndExplosion4),10,0)
		var pe;
		pe=part_emitter_create(global.ps_above)
		part_emitter_region(global.ps_above,pe,x-range,x+range,y-sprite_height/2-range,y-sprite_height/2+range,ps_shape_ellipse,ps_distr_gaussian)
		part_emitter_burst(global.ps_above,pe,global.partExplosion,64)
		part_emitter_region(global.ps_above,pe,x-range,x+range,y-sprite_height/2-range,y-sprite_height/2+range,ps_shape_ellipse,ps_distr_invgaussian)
		part_emitter_burst(global.ps_above,pe,global.partSmoke,64)
	}
}
if mode=2{
xspeed=0
}

