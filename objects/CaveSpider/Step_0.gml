
event_inherited()
if pausing exit;

cry_timer = timer_go(cry_timer);
if (cry_timer <= 0)
{
	if !frozen 
	and !audio_is_playing(sndSpider1) 
	and !audio_is_playing(sndSpider2) 
	and !audio_is_playing(sndSpider3) 
	and !audio_is_playing(sndSpider4) and mode!=0 and  LevelMain.death!=1{
	    audio_play_sound(choose(sndSpider1,sndSpider2,sndSpider3,sndSpider4),10,0)
	}
	cry_timer=150
}

body_index = (HP<=maxHP/2)

if(dead){
    if(deathReason=1){
        image_speed=0
        if sprite_index!=sprCaveSpiderDeath{
            sprite_index=sprCaveSpiderDeath
            image_index=0
        }
        if round(image_index)<4 image_index+=0.3*speedModifier
        xspeed=0
        if inWater {
            if height>-32 height-=3
            if height<=-32 {
                var bpe;
                bpe=part_emitter_create(partSystem)
                part_emitter_region(partSystem,bpe,x-10,x+10,ground+5,ground-5,ps_shape_ellipse,ps_distr_linear)
                if LevelMain.nightmare part_emitter_burst(partSystem,bpe,global.partBubbleRed,1)
                else part_emitter_burst(partSystem,bpe,global.partBubble,1)
                part_emitter_destroy(partSystem,bpe)
            }
        }
        }
    }
if mode=2{
    xspeed=0
    image_speed=0.5*speedModifier
}

if aboveWater and !swimming{
    height-=3
    if height<=-9 {
        var wpe;
        wpe=part_emitter_create(partSystem)
        part_emitter_region(partSystem,wpe,x-10,x+10,ground+height+5,ground+height-5,ps_shape_ellipse,ps_distr_linear)
        part_type_life(global.partDotGravity,15,15)
        part_type_gravity(global.partDotGravity,0.5,270)
        part_type_speed(global.partDotGravity,1,5,0,0)
        part_type_direction(global.partDotGravity,60,120,0,5)
        if LevelMain.nightmare part_type_color1(global.partDotGravity,c_red)
        else part_type_color1(global.partDotGravity,c_aqua)
        part_emitter_burst(partSystem,wpe,global.partDotGravity,10)
        part_emitter_destroy(partSystem,wpe)
        audio_play_sound(sndWater,10,0)
        swimming=1
    }
}
if !aboveWater and height < 0{
    if swimming{
        var wpe;
        wpe=part_emitter_create(partSystem)
        part_emitter_region(partSystem,wpe,x-10,x+10,ground+height+5,ground+height-5,ps_shape_ellipse,ps_distr_linear)
        part_type_life(global.partDotGravity,15,15)
        part_type_gravity(global.partDotGravity,0.5,270)
        part_type_speed(global.partDotGravity,1,5,0,0)
        part_type_direction(global.partDotGravity,60,120,0,5)
        if LevelMain.nightmare part_type_color1(global.partDotGravity,c_red)
        else part_type_color1(global.partDotGravity,c_aqua)
        part_emitter_burst(partSystem,wpe,global.partDotGravity,10)
        part_emitter_destroy(partSystem,wpe)
        audio_play_sound(sndWater,10,0)
        swimming = false;
    }
    height+=3
}

if swimming {
    if height<= -7 and !unable and !dead
        {
        NoGravity = true;
        swimFloat += 1;
        height = sin( swimFloat/10) *2 -9
    }
    else {
        swimFloat = 0
    }
        
    

    if height <= -sprite_height {
        HP=0
        deathReason=1
    }
}else swimFloat=0

if height >= 0 NoGravity = false;

var limbSpeed;
limbSpeed=1/power(2,abs(speedModifier))

if mode!=0{
    if mode=1 and !dead{
        leg_a+=1*speedModifier
        leg_angle=45+sin(leg_a/2)*11
    }else {
        leg_a=0
        leg_angle=45-((45-leg_angle)*limbSpeed)
    }
    if mode=2 and !dead{
        head_a+=1 * damageModifier
        head_angle=(1+sin(head_a/2))*7.5
    }else {
        head_a=0;
        head_angle*=limbSpeed
    }
}