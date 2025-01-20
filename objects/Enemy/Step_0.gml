event_inherited();

shape=enemy_get_shape(type)
row=get_row(z-40)

if (special)
{
	HP = maximum;
	maxHP = maximum;
}
HP=min(max(0,HP),maxHP)
if HP<=0 dead = 1
mask_index=-1
if spectral==1 and LevelMain.minigame!=4 and mode != 0 mask_index=sprEmpty
if dead mask_index=sprEmpty

if room == roomDancingRoom {
	if x<=-100 instance_destroy()
}else{
	if move_speed < 0 and mode != 0 x=min(1100,x)
	else x = max(240,x)
}

death_sound=enemy_get_death_sound(type)

if (mode == 0)pausable = 0
if entered_house pausable =0

armor_texture = armor_get_texture(armor_type)
stopped=pausing or unable
shadow_x=x
shadow_y=ground
depth = -z-5;


if (!instance_exists(linked_emperor_zombie))
{
	rally_focus = false;
}
else
{
	if (linked_emperor_zombie.dead)
	{
		rally_focus = false;
	}
}



if pausing {
	xspeed = 0
	exit;
}

if (x - abs(sprite_width /2) > level_right_border and (party == global.OwnParty or move_speed > 0))
{
	instance_destroy()
}




darted = false;
bladed=0


//重置攻击目标
if instance_exists(atkobj){
	if (atkobj.party == party or atkobj.row != row or atkobj.dead or atkobj.height>attack_height 
	or !place_meeting(x,y,atkobj) or atkobj.spectral) {
		atkobj = -4
	}
	if (is_child_of(atkobj,Weapon)){
		if (instance_exists(atkobj.protector)){
			if atkobj.protector.party == atkobj.party {
				if object_index == Spider{
					if treading == 0 atkobj = atkobj.protector
				}else{
					atkobj = atkobj.protector
				}
			}
		}
	}
}else atkobj = -4

if LevelMain.choosing=0 and mode>0 and !unable and object_index != MutantZombie {
	if !instance_exists(atkobj) mode=1
}


get_hurt_timer = timer_go(get_hurt_timer)
death_timer = timer_go(death_timer)

if alarm_triggered(death_timer){
    partSystem=part_system_create()
    part_system_depth(partSystem,depth)
    var pe;
    pe=part_emitter_create(partSystem)
    part_emitter_region(partSystem,pe,x,x+64,ground,ground+20,ps_shape_rectangle,ps_distr_linear)
    part_emitter_burst(partSystem,pe,global.partSmoke,10)
    part_emitter_destroy(partSystem,pe)
    instance_destroy()
}



partSystem = ps_create(partSystem ,depth-1);

if dead {
	frozen_timer = 0;
    frozen = false;
    stunned_timer = 0;
	stunned = false;
}

if cold_resistance{
    slowness_timer = 0
	slowness = false;
    frozen_timer = 0
	frozen = false;
}
unable = (stunned or frozen or spinning);



stunned_timer = alarm_go(stunned_timer);
stunned = (stunned_timer > 0);


star_angle += 6;
star_angle = star_angle mod 360
//魅惑
if charmed {
	if mind_clearable
	{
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
		enemy_drop_item()
		party=charmer_party
		
		if object_index== Dullahan{
			if riding{
				horse.charmed = charmed
				horse.mind_clearable = mind_clearable
				horse.controller = controller
				horse.party = party
			}
			if instance_exists(head){
				head.charmed = charmed
				head.mind_clearable = mind_clearable
				head.controller = controller
			}
		}
		if object_index== DullahanHead{
			if instance_exists(body){
				body.charmed = charmed
				body.mind_clearable = mind_clearable
				body.controller = controller
			}
		}
		if object_index== WickedHermitZombie{
			if instance_exists(summoned_zombie){
				summoned_zombie.charmed = charmed
				summoned_zombie.mind_clearable = mind_clearable
				summoned_zombie.controller = controller
			}
		}
	}
}
else
{
	party = original_party;
}


//水上
aboveWater = false;
with Room {
    if other.x>=x && other.x<x+80 && other.row=row 
        if type == 1
            other.aboveWater = true;
}

inWater = aboveWater and height < 0;

if spinning{
    var isWater,xnext,znext;
    xnext = spinCenterx+lengthdir_x(spinRadius,spinAngle+20);
    znext = spinCenterz+lengthdir_y(spinRadius,spinAngle+20);
    isWater = false;
    with instance_position(xnext,znext-get_eheight(xnext,0),Room) 
        if type == 1 isWater = true;
    
    x = spinCenterx+lengthdir_x(spinRadius,spinAngle);
    z = spinCenterz+lengthdir_y(spinRadius,spinAngle);    
    
    if isWater
        spinAngle += 20;
    else {
        var i,isntWater;
        for (i = 0;i < 20 ;i+=1){
            xnext = spinCenterx+lengthdir_x(spinRadius,spinAngle+1);
            znext = spinCenterz+lengthdir_y(spinRadius,spinAngle+1);
            isntWater = true;
            with instance_position(xnext,znext-get_eheight(xnext,0),Room) 
                if type == 1 isntWater = false;
            
            if isntWater == false
                spinAngle += 1;
            else break;
        }
    }
    
    spinRadius -= 3;
    
    spinAngle = spinAngle mod 360;
    spinRadius = max(spinRadius,10)
    if LevelMain.stage = 2 {
        z = min(478,z)
        z = max(160,z)
    }
    height-=5
    if height > -sprite_height deathReason = 0;
        else deathReason =1
}

//荧光守护
glow_guard = 0
with Glowstone{
    if party == other.party
    if point_distance(x,z,other.x,other.z)<=120+(LevelMain.difficulty == game_difficulty.Easy)*80 other.glow_guard = 1
}

//掉落
var in_gravity = (NoGravity == false);

if (in_gravity){
    if (height > 0)
        fallSpeed += -2;
    if (height <= 0){
        if (aboveWater == true)
            fallSpeed += -1;
        else 
            fallSpeed = max(0,fallSpeed);
    }
}
    
    height += fallSpeed;
    
if (in_gravity){
    if (aboveWater == false){
		if ((object_index == SkeletonWarrior or object_index == SkeletonMage) and buried)
		{
			if (height>=0)
			{
				buried = false;
			}
		}
		else
		{
	        if height<=0{
	            height = 0
	            var fall_hurt_speed;
	            fall_hurt_speed = -20-fall_resistance
	            if fallSpeed<fall_hurt_speed and texture != 4{
	                behurt(sqr(fallSpeed-fall_hurt_speed),1,0,1)
	                if fallSpeed >=fall_hurt_speed-10 audio_play_sound(sndFallSmall,10,0)
	                else audio_play_sound(sndFallBig,10,0)
	            }
	        }
		}
    }
    else {
        var drown;
        drown = 0
        if height < 0 and object_index != CaveSpider and object_index != Ghast and object_index != MutantZombie{
            if object_index=Zombie {
                if !boat drown = 1
            }else drown = 1
        }
        if drown{
            HP = 0
            deathReason = 2
			dead = true;
            
            var water;
            water=part_emitter_create(partSystem)
            part_emitter_region(partSystem,water,other.x,other.x,other.ground - other.height,other.ground - other.height,ps_shape_ellipse,ps_distr_linear)
            part_type_life(global.partDotOutlineGravity,15,15)
            part_type_gravity(global.partDotOutlineGravity,0.5,270)
            part_type_speed(global.partDotOutlineGravity,10,20,0,0)
            part_type_color1(global.partDotOutlineGravity,c_aqua)
            part_type_direction(global.partDotOutlineGravity,60,120,0,5)
            part_emitter_burst(partSystem,water,global.partDotOutlineGravity,50)
            part_emitter_destroy(partSystem,water)
            audio_play_sound(sndSplashBig,10,0)
        }else
            height = max(-58,height)
    }
}else fallSpeed = fallSpeed/2;

if height<= 0 row_changing = 0

//换行
if row_changing{
	
    if (row_changing_direction == -1){
        if (z > row_changing_z){
            z-=5
        }
    }else{
        if (z < row_changing_z){
            z+=5
        }
    }
}
//击退
x+=knockback_speed

var acceleration;
acceleration = 1
if (height>0 and !NoGravity)acceleration = 0.1
if (inWater) acceleration = 2

if knockback_speed!= 0 {
	if knockback_speed>0{
		if knockback_speed-acceleration<0
			knockback_speed = 0
		else knockback_speed -=acceleration
	}else{
		if knockback_speed+acceleration>0
			knockback_speed = 0
		else knockback_speed +=acceleration
	}
}

darted = false;
with Dart{
    if stickObj = other.id other.darted = true;
}

if party != global.OwnParty
{
	charmed_xscale=1
}
else
{
	charmed_xscale=-1
	if (object_index == WickedHermitZombie)
	{
		if (back_attack)
			charmed_xscale = 1;
	}
}	

xscaleModifier=charmed_xscale
yscaleModifier=1
image_xscale=xscaleModifier*basic_xscale
image_yscale=yscaleModifier*basic_yscale

speedModifier=(1+speedBoost)*(1+privateSpeedBoost)*speedDifference
if slowness speedModifier/=2
if unable speedModifier=0

damageModifier=speedModifier*(1+damageIncrease)*(1+privateDamageIncrease)
if (darted) damageModifier *= 0.5

damage=basicDamage*damageModifier
move_speed=sign(image_xscale)*basic_xspeed*speedModifier
zspeed=basic_zspeed*speedModifier
yspeed=basic_yspeed*speedModifier

if LevelMain.death and entered_house move_speed=-0.8


//寄生
if (isParasitized == true ){
    if (HP>0 and ParasiteHealth < 50 ){
        ParasiteHealth += 1/6;
        HP -= 1/6;
        deathReason = 1;
    }else{
        isParasitized = false;
        HP -= 100;
        
        if (ParasiteHealth > 0 and deathReason == 1){
            deathReason = 1;
            var ycenter,parasite_number;
            ycenter = y-sprite_height/2*image_yscale;
			if (LevelMain.difficulty == game_difficulty.Easy){
				parasite_number = 1
			}else if (LevelMain.difficulty == game_difficulty.Normal){
				parasite_number = 3
			}else if (LevelMain.difficulty == game_difficulty.Hard){
				parasite_number = 5
			}
			

            repeat (parasite_number){
                with (instance_create_depth(x,ycenter,0,ParasiteTerror)){
                    HP = other.ParasiteHealth;
                    mode = 1;
                    type = 14;
                    position_init(other.z,other.z-ycenter)
                    row = other.row
                }
            }
            var peBlood;
            peBlood = part_emitter_create(partSystem)
            part_emitter_region(partSystem,peBlood,x,x,ycenter+10*image_yscale,ycenter-10*image_yscale,ps_shape_ellipse,ps_distr_linear)
            part_type_life(global.partDotGravity,3,15)
            part_type_gravity(global.partDotGravity,0.5,270)
            part_type_speed(global.partDotGravity,2*image_xscale,10*image_xscale,0,0)
            if object_index == Spider or object_index == CaveSpider part_type_color1(global.partDotGravity,c_green)
            else part_type_color1(global.partDotGravity,c_red)
            part_type_direction(global.partDotGravity,180,180,0,5)
            part_emitter_burst(partSystem,peBlood,global.partDotGravity,50)
            part_emitter_destroy(partSystem,peBlood)
            audio_play_sound(sndBloody,10,0)
        }
    }
}

if charmed=1 and BEAN=1{
    BEAN=0
    instance_create_layer(x,y,-720,StarShard)
}



//if LevelMain.choosing=1 mode=0


//

if dead == 1{
	frozen_timer = 0;
    frozen = false;
	stunned_timer = 0;
	stunned = false;
    mode=-1
    mask_index=sprEmpty
    enemy_drop_item()
    if(deathReason=1){
        if (death_timer==-1){
            if type != 63 {
                death_timer=30
                if !Dsounded audio_play_sound(death_sound,10,0)
                with object_index Dsounded=1
            }
        }
    }
    if(deathReason=2) {
        if instance_exists(TxtBox){
            if global.level=0 and TxtBox.order=14 TxtBox.order=15
        }
        instance_destroy()
    }
	if armor_type {
        armor_health=0 
		/*
        if armor_type=1 {
            var cap;
            cap=instance_create_depth(x-7*image_xscale,y-95*image_yscale,depth,ZombieCap)
            cap.sprite_index=sprCap
            cap.image_xscale=image_xscale
            cap.image_yscale=image_yscale
            cap.image_index=2
        }if armor_type=2 {
            var cap;
            cap=instance_create_depth(x-7*image_xscale,y-95*image_yscale,depth,ZombieCap)
            cap.sprite_index=sprHelmet
            cap.image_xscale=image_xscale
            cap.image_yscale=image_yscale
            cap.image_index=2
        }if armor_type=3 {
            var cap;
            cap=instance_create_depth(x-24*image_xscale,y-66*image_yscale,depth,Flag)
            cap.sprite_index=sprFlag
            cap.image_xscale=image_xscale
            cap.image_yscale=image_yscale
            cap.image_index=1
        }
        
        armor_type=0*/
    }
}
#region 饰品掉落
if armor_health<=0 and armor_type>0{
        var cap = enemy_armor_drop(x, y, depth -1, image_xscale, image_yscale, armor_type);
        if armor_type=1 
		{
            cap.image_index=2-(armor_health*3-1) div 370
        }
        if armor_type=2 
		{
            cap.image_index=2-(armor_health*3-1) div 1110
        }
		if armor_type=3 
		{
            cap.image_index=1
        }
		if (armor_type == 7) 
		{
            cap.image_index=2-(armor_health*3-1) div 300
        }
        armor_type=0
}
#endregion
//Moving
if LevelMain.puzzle > 0 and LevelMain.puzzle <= 10 move_speed = 0

if mode=1 and !dead xspeed=move_speed
else xspeed = 0;



if unable{
    image_speed=0
    position_set_speed(0,0,0)
}

if frozen=1 and !inWater{
    var IcePe;
    IcePe=part_emitter_create(partSystem)
    part_emitter_region(partSystem,IcePe,x-16,x+16,y-8,y+8,ps_shape_ellipse,ps_distr_linear)
    part_type_life(global.partIceShard,15,15)
    part_type_speed(global.partIceShard,2.5,2.5,0,0)
    part_emitter_burst(partSystem,IcePe,global.partIceShard,5)
    part_emitter_destroy(partSystem,IcePe)
}

//Goes into house
if LevelMain.puzzle = 0{
	if bbox_right<=level_left_border and party != global.OwnParty and HP>0 and !harmless and !LevelMain.clear{
	    LevelMain.death=1
	    entered_house = 1
	    pausable=0
	    z=340
		if LevelMain.stage == 4
		{
			z=300
		}
	
	    if LevelMain.stage == 1{
	        x=min(x,90)
	    }else
		{
			x=min(x,180)
		}
	}
}else{
    
    if bbox_right<=0{
        instance_destroy()
    }
}

//position_set(0,0)

