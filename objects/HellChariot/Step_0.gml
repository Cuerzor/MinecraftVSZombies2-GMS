event_inherited()
stunned_timer = 0;
stunned = false;
frozen_timer = 0;
frozen = false;
slowness_timer = 0;
slowness = false;
shadow_xscale = 2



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

if (HP> maxHP*2/3) damage_index = 0
if (HP<=maxHP*2/3 and HP>maxHP/3) damage_index = 1
if (HP<=maxHP/3) damage_index = 2

var ax,ay,f,imga,xsc,ysc;

ax = x+shake_x
ay = y+shake_y+float_y
xsc=image_xscale
ysc=image_yscale
f = sign(xsc)*sign(ysc);
imga= image_angle*f

if mode == 1{

wheel_angle += 10*speedModifier
wheel_angle = wheel_angle mod 360

float_a += 0.5*speedModifier
float_a = float_a mod (2*pi)
float_y = sin(float_a)*0.5

if involved {
	if destroy_timer = -4{
		destroy_timer = 40
	}
	destroy_timer = timer_go(destroy_timer)
	HP = min(destroy_timer/40*original_HP,original_HP)
	if HP <= 0 deathReason = 1
	audio_play_sound(choose(sndShieldHit1,sndShieldHit2),10,0)
	var stone;
    stone=part_emitter_create(partSystem)
    part_emitter_region(partSystem,stone,x-80,x+80,y,y-sprite_height/2,ps_shape_rectangle,ps_distr_linear)
	part_type_color1(global.partCrack,make_color_rgb(48,24,28))
    part_emitter_burst(partSystem,stone,global.partCrack,3)
    part_emitter_destroy(partSystem,stone)
}

if HP <= 200 or involved{
	shake_x = random_range(-2,2)
	shake_y = random_range(-2,2)
}else{
	shake_x = 0
	shake_y = 0
}

if HP<=200 {
	HP-=2
}
//烟雾
ax = x+shake_x
ay = y+shake_y+float_y

if chance(1,5) part_particles_create(partSystem,ax+rotary_x(-50,-95,imga,xsc,ysc),ay+rotary_y(-50,-95,imga,xsc,ysc),global.partSmoke,1)

if (HP<=maxHP*2/3) and chance(1,5){
	part_type_color1(global.partSmoke,c_black)
	part_particles_create(partSystem,ax+rotary_x(-43,-19,imga,xsc,ysc),ay+rotary_y(-43,-19,imga,xsc,ysc),global.partSmoke,1)
	part_type_color1(global.partSmoke,c_white)
}

//碾压
with Object{
	if place_meeting(x,y,other.id) and other.row == row and party!=other.party and id !=other.id{
		if object_index!=MutantZombie and object_index!=MutantZombie 
		and object_index!=SpikeBlock and object_index!=DiamondSpikes{
			if !other.involved behurt(1800,1,0,1)
		}else if object_index==MutantZombie {
			other.xspeed = 0
		}else if object_index==HellChariot {
			other.xspeed = 0
			if !other.involved behurt(10*random_range(0.85,1),1,0,1)
		}else if object_index==SpikeBlock or object_index==DiamondSpikes{
			if !other.involved{
				behurt(300,2,0,1);
				other.involved = 1;
				other.original_HP = other.HP;
			}
		}
	}
}

}

if(dead){
    if(deathReason=1){
        stone=part_emitter_create(partSystem)
        part_emitter_region(partSystem,stone,x-sprite_width/2,x+sprite_width/2,y,y-sprite_height,ps_shape_rectangle,ps_distr_linear)
        part_type_color1(global.partCrack,make_color_rgb(48,24,28))
        part_emitter_burst(partSystem,stone,global.partCrack,100)
        part_emitter_destroy(partSystem,stone)
        instance_destroy()
		
		audio_play_sound(sndLargeExplosion,10,0)
		var pe;
		pe=part_emitter_create(global.ps_above)
		part_emitter_region(global.ps_above,pe,x-120,x+120,y-sprite_height/2-120,y-sprite_height/2+120,ps_shape_ellipse,ps_distr_gaussian)
		part_emitter_burst(global.ps_above,pe,global.partExplosion,64)
		part_emitter_region(global.ps_above,pe,x-120,x+120,y-sprite_height/2-120,y-sprite_height/2+120,ps_shape_ellipse,ps_distr_invgaussian)
		part_emitter_burst(global.ps_above,pe,global.partSmoke,64)
		
		
		with (enemy_create(ax+rotary_x(42,-26,imga,xsc,ysc),ay+rotary_y(42,-26,imga,xsc,ysc),19,party)){
			position_init(other.z,other.height+rotary_y(42,-26,imga,xsc,ysc))
		}
	}
}

