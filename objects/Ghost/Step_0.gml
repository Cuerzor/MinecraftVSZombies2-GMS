event_inherited()

if LevelMain.minigame==4 mask_index=-1
death_sound=sndGhostDeath

if pausing exit;

cry_timer = timer_go(cry_timer);
if (alarm_triggered(cry_timer))
{
	if !frozen
	and !audio_is_playing(sndGhost1) 
	and !audio_is_playing(sndGhost2) 
	and !audio_is_playing(sndGhost3) and mode!=0 and LevelMain.death!=1{
	    audio_play_sound(choose(sndGhost1,sndGhost2,sndGhost3),10,0)
	}
	cry_timer=150;
}

body_index = (HP<=maxHP/2)

if mode=0 invisible=0

if LevelMain.minigame!=4 and !dead {
    var soul;
    soul=part_emitter_create(partSystem)
    part_emitter_region(partSystem,soul,x+5*image_xscale,x+15*image_xscale,y-36*image_yscale,y-36*image_yscale,ps_shape_ellipse,ps_distr_linear)
    part_type_size(global.partSoul,0.1*image_yscale,0.1*image_yscale,0,0)
    part_type_speed(global.partSoul,-2*image_yscale,2*image_yscale,0,0)
    part_emitter_burst(partSystem,soul,global.partSoul,3)
    part_type_size(global.partSoul,0.1,0.1,0,0)
    part_type_speed(global.partSoul,-2,2,0,0)
    part_emitter_destroy(partSystem,soul)
}


if invisible=1{
    if LevelMain.minigame!=4 {
        if image_alpha>0.5 image_alpha-=1/30
    }else{
        if image_alpha>0 image_alpha-=1/30
    }
    if shadow_alpha>0 shadow_alpha-=1/15
}if invisible=0{
    if image_alpha<1 image_alpha+=1/30
    if shadow_alpha<1 shadow_alpha+=1/15
}
if(dead){
    if(deathReason=1){
        if(image_angle>-90)
			image_angle-=5
        xspeed=0
        image_index=0
    }
}else{
    if height>0 height-=64/15*speedModifier
}


if mode!=0{
if LevelMain.minigame=4 and !dead xspeed=move_speed*4*speedModifier

//Light
invisible=1
spectral=1
light=-4
var dis;
with Weapon {
    if (shining and !cursed){
		dis=point_distance(x,z,other.x,other.z)
		var light_range;
		
        if (object_index=Furnace or object_index=GoldenApple or object_index=HellFire){
			light_range = 40;
        }else {
			light_range = 120;
		}
		if (LevelMain.difficulty == game_difficulty.Easy)
		{
			light_range += 80;
		}
		
		if dis<=light_range other.light=id
    }
}

with Cart {
    dis=point_distance(x,z,other.x,other.z)
    if sprite_index==sprPumpkinWagon and dis<=120 
        other.light=id
	if sprite_index==sprSkullChariot and dis<=40 
        other.light=id
}
with (Bullet)
{
	if (shining)
	{
		dis = point_distance(x,z,other.x,other.z)
	    if (dis <= 40) 
		{
	        other.light=id
		}
	}
}

with Flame {
    dis[0]=point_distance(x,z,other.x,other.z)
    dis[1]=point_distance(x+200*image_xscale,z,other.x,other.z)
    if dis[0]<=40 or dis[1]<=40 or
    (other.x>x and other.x<x+200*image_xscale and other.z>=z-40 and other.z<=z+40)
        other.light=id
}

if light or LevelMain.time=1 {
	invisible=0
}

if mode=2 xspeed=0


}if unable invisible=0

spectral = invisible
//Actions

var limbSpeed;
limbSpeed=1/power(2,abs(speedModifier));

if mode=0{
    hand_a+=1
    hand_angle=sin(hand_a/7)*5
}if mode=2 and !dead{
    hand_a+=1 * damageModifier
    hand_angle=-(sin(hand_a/2)+1)*10
}else hand_angle*=limbSpeed

