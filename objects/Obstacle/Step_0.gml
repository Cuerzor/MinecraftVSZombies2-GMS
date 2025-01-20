event_inherited()
HP=min(max(0,HP),maxHP)

slowness_timer = 0
slowness = false;
frozen_timer = 0;
frozen = false;


partSystem = ps_create(partSystem ,depth-1);
row=get_row(z-40)
depth = -z-1;

if pausing exit;


if HP<=0 dead = 1


if party==1 xscaleModifier=1
else if party==0 xscaleModifier=-1
image_xscale = xscaleModifier

//魅惑
if charmed {
	if mind_clearable{
	    if !instance_exists(controller){
	        charmed =0
	        audio_play_sound(sndMindClear,10,0)
	    }
		else
		{
			if controller.HP <= 0{
				charmed =0
				audio_play_sound(sndMindClear,10,0)
			}else
				charmer_party = controller.party
		}
	}
	if party!=charmer_party{
		party=charmer_party
	}
}

aboveWater = false;
with Room {
    if other.x>=x && other.x<x+80 && other.row=row 
        if type == 1
            other.aboveWater = true;
}
get_hurt_timer = alarm_go(get_hurt_timer)

position_set(0,0)

