event_inherited()
if pausing exit;

cry_timer = timer_go(cry_timer);
if (alarm_triggered(cry_timer))
{
	if !frozen 
	and !audio_is_playing(sndSkeletonHorse1) 
	and !audio_is_playing(sndSkeletonHorse2) 
	and !audio_is_playing(sndSkeletonHorse3) and mode!=0 and  LevelMain.death!=1{
	    audio_play_sound(choose(sndSkeletonHorse1,sndSkeletonHorse2,sndSkeletonHorse3),10,0)
	}
	cry_timer = 150;
}

body_index = (HP<=maxHP/2)

if(dead){
    if(deathReason=1){  
        image_speed=0
        if sprite_index!=sprSkeletonHorseDeath {
            sprite_index=sprSkeletonHorseDeath
            image_index=0
        }
        if round(image_index)<2 
			image_index+=0.3*speedModifier
        xspeed=0
    }
}
	

if mode=2 or jumping{
    xspeed=0
}
running = jump_times >0
privateSpeedBoost=running

inGravity=0

with GravityBlock if x-32<other.x and x+32>other.x and row=other.row other.inGravity=1

if mode == 1 and !dead and action!=1{
	var jumpable;
	jumpable=0
	if running {
		with Object {
			if row == other.row and party != other.party and Theight<other.Theight+80 and !invisible and !dead{
				var inRange;
				if other.image_xscale < 0 inRange = x>other.x+40 and x<other.x+80
				else inRange = x<other.x-40 and x>other.x-80
				
				if is_child_of(id,Weapon){
					if embable inRange = 0
				}
			
				if inRange {
					
					other.jumping = 1
					if other.image_xscale < 0 other.jump_target = x+50
					else other.jump_target = x-50
					jumpable=1
					other.origin_x = other.x
				}
			}
		}
	}
	
	if jumpable == 1{
		jump_times-=1
		
		horse_action_play(1)
	}
}

if !actPausing and !dead{
    switch action{
        case 1:horse_action_jump(1)
        break;
    }
}

var limbSpeed;
limbSpeed=1/power(2,abs(speedModifier))

if mode!=0 and !jumping{
    if mode=1 and !dead {
		if running{
			leg_a+=0.5*speedModifier
			HOleg_angle=sin((leg_a)/4)*45
			HIleg_angle=sin((leg_a-3)/4)*45
			FOleg_angle=sin((leg_a-6)/4)*45
			FIleg_angle=sin((leg_a-9)/4)*45
			image_angle = sin((leg_a)/4)*3
			if HOleg_angle>-5 and HOleg_angle<5 and position_get_speed()!=0 and !audio_is_playing(gallop_sound){
				gallop_sound = audio_play_sound(choose(sndHorseGallop1,sndHorseGallop2,sndHorseGallop3,sndHorseGallop4),10,0)
			}
		}else{
			leg_a+=1*speedModifier
			FOleg_angle=sin(leg_a/4)*22.5
			FIleg_angle=-FOleg_angle
			HOleg_angle=FOleg_angle
			HIleg_angle=-FOleg_angle
			image_angle*=limbSpeed
		}
    }else {
        leg_a=0
		FOleg_angle*=limbSpeed
		FIleg_angle*=limbSpeed
		HOleg_angle*=limbSpeed
		HIleg_angle*=limbSpeed
		image_angle*=limbSpeed
    }
    if mode=2 and !dead{
        head_a+=1 * damageModifier
        head_angle=(1+sin(head_a/2))*7.5
    }else {
        head_a=0;
        head_angle*=limbSpeed
    }
}

