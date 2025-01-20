event_inherited()

if HP<=0 dead = 1

if(dead) {
    if (object_index == TNT or object_index == GravitationBomb) 
	{
		if ready = false
            instance_destroy()
        else 
            CountDown=1
	}
    else 
	{
        instance_destroy()
    }
}
//保护者
protector = -4
with Weapon {
	if object_index == StoneFence and other.id!=id{
		if row== other.row and roomPlace == other.roomPlace {
			other.protector = id
		}
	}
}
depth = -z
unable=shorted or watered or sleeping or invalid or frozen or cursed

invisible=0
spectral = 0
if cursed{
	invisible=1
	spectral = 1
}

stopped=pausing or unable 

shadow_x=x
shadow_y=ground-8

position_update(-32*image_yscale)

if (pausing) exit;



aboveWater = false;
with Room {
    if other.x>=x && other.x<x+80 && other.row=row 
        if type == 1
            other.aboveWater = true;
}

partSystem = ps_create(partSystem,depth-1);

HP = min(maxHP,HP)

//debuffs
if !Mech or pro_electricity 
	short_timer = 0;
if !Mech and !pro_fire or pro_water 
	watered_timer = 0;
if !sleepable 
	sleeping_timer = 0
if pro_fire 
	frozen_timer = 0;
if !nightUse 
	invalid = false;


short_timer=alarm_go(short_timer)
watered_timer=alarm_go(watered_timer)
sleeping_timer=alarm_go(sleeping_timer)
curtain_timer=alarm_go(curtain_timer)

shorted= (short_timer > 0)
watered= (watered_timer > 0)
sleeping= (sleeping_timer > 0)
curtained = (curtain_timer > 0)

invincible=0
image_blend = c_white
if curtained{
	curtain_a += pi/10
	curtain_a = curtain_a mod (2*pi)
	curtain_alpha=(sin(curtain_a)+1)/2.5
	image_blend = c_red
	invincible=1
}else{
	curtain_alpha=0
	curtain_a = 0
}

if short_timer=0 {
    if !audio_is_playing(sndPowerOn) audio_play_sound(sndPowerOn,10,0)
}
if sleeping_timer == 0{
    instance_create_depth(x,y,-720,StarShard)
}

if sleeping and sleeping_z_timer= -1 sleeping_z_timer= 7
sleeping_z_timer=timer_go(sleeping_z_timer)
if alarm_triggered(sleeping_z_timer){
    part_particles_create(partSystem,x,y,global.partZ,1)
}


if (damageSoundtimer > -1) damageSoundtimer -= 1;
if (damageSoundtimer == 0) {
    weapon_play_sound(2,0)
}
//Glow Guard
glow_guard = 0
with Glowstone{
    if party == other.party
    if point_distance(x,z,other.x,other.z)<=120+(LevelMain.difficulty == game_difficulty.Easy)*80 other.glow_guard = 1
}

//魅惑
if (loyal) charmed = false;
if (charmed){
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
    party = charmer_party;
    magenta_alpha=0.5
}else {
    party = original_party;
    magenta_alpha=0
}
if (original_party == 0)
{
	if (party != original_party)
	{
		xscale_reverse_modifier = -1;
	}
	else
	{
		xscale_reverse_modifier = 1;
	}
}
else
{	
	if (party != original_party)
	{
		xscale_reverse_modifier = 1;
	}
	else
	{
		xscale_reverse_modifier = -1;
	}
}

//比例
xscale_modifier = xscale_reverse_modifier;
image_xscale = basic_xscale * xscale_modifier;
image_yscale = basic_yscale * yscale_modifier;


//失重
if levitated{
	yspeed += 1
	if height>=800{
		HP = 0
		deathReason = 1
	}
}



if unable exit;

position_set(0,-32*image_yscale)

row=get_row(z-32)

shadow_x=x
shadow_y=ground-8

//Pointing



with Card{
    if LevelMain.choosing=0 if type=other.type{
        other.card=id
    }
}

shadow_alpha=height/64+1
shadow_xscale=(800-height)/800
shadow_yscale=(800-height)/800

