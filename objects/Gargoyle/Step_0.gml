event_inherited()


if pausing exit;

cry_timer = timer_go(cry_timer);
if (cry_timer <= 0)
{
	if !frozen and 
	!audio_is_playing(sndGargoyle1) and 
	!audio_is_playing(sndGargoyle2) and 
	!audio_is_playing(sndGargoyle3) and 
	!audio_is_playing(sndGargoyle4) and mode!=0 and  LevelMain.death!=1{
	    audio_play_sound(choose(sndGargoyle1,sndGargoyle2,sndGargoyle3,sndGargoyle4),10,0)
	}
	cry_timer = 150;
}

if (HP> maxHP*2/3) body_index = 0
if (HP<=maxHP*2/3 and HP>maxHP/3) body_index = 1
if (HP<=maxHP/3) body_index = 2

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

if(dead){
    if(deathReason=1){
		var stone;
        stone=part_emitter_create(partSystem)
        part_emitter_region(partSystem,stone,x-sprite_width/2,x+sprite_width/2,y,y-sprite_height,ps_shape_rectangle,ps_distr_linear)
        part_type_color1(global.partCrack,c_dkgray)
        part_emitter_burst(partSystem,stone,global.partCrack,100)
        part_emitter_destroy(partSystem,stone)
        audio_play_sound(death_sound,10,0)
        weapon_play_sound(1,1)
        instance_destroy()
        }
    }
	
if mode=2
{
	xspeed=0
}
