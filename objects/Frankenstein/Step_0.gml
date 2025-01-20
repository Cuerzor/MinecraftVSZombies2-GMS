event_inherited()

if pausing exit;

debut_timer = timer_go(debut_timer);
if (alarm_triggered(debut_timer))
{
	frank_action_play(1);
}

lightning_seed = irandom_range(-65535,65535)
//
actPausing=0
if action=2 and discharging actPausing=1
if action=3 and jumping actPausing=1
//if death actPausing=1

if !actPausing {
    switch action{
        case 0:
            frank_action_stand(speedModifier)
        break;
        case 1:
            frank_action_awake(speedModifier)
        break;
        case 2:
            frank_action_charge(speedModifier)
            if actionFrame<=23{
                var hndx,hndy,hdx,hdy,rng,LLarma,heada;
                LLarma=image_angle+body_angle+LUarm_angle+LLarm_angle
                hndx=LLarm_x+image_xscale*lengthdir_x(-48,LLarma)
                hndy=LLarm_y+image_xscale*lengthdir_y(-48,LLarma)
                
                heada=image_angle+body_angle+head_angle
                hdx=head_x-image_yscale*lengthdir_y(-32,heada)
                hdy=head_y+image_yscale*lengthdir_x(-32,heada)
                rng=40
                
                var pe;
                pe=part_emitter_create(partSystem)
                part_emitter_region(partSystem,pe,hndx-rng,hndx+rng,hndy-rng,hndy+rng,ps_shape_ellipse,ps_distr_invgaussian)
                part_emitter_burst(partSystem,pe,global.partStatic,5)
                part_emitter_region(partSystem,pe,hdx-rng,hdx+rng,hdy-rng,hdy+rng,ps_shape_ellipse,ps_distr_invgaussian)
                part_emitter_burst(partSystem,pe,global.partStatic,5)
                
                draw_light(hndx,hndy,rng,rng,color_mix(image_blend ,c_aqua),image_alpha)
                draw_light(hdx,hdy,rng,rng,color_mix(image_blend ,c_aqua),image_alpha)
            }
        break;
        case 3:
            frank_action_jump(speedModifier)
            
        break;
        case 4:
            frank_action_rocket(speedModifier)
        break;
        case 5:
            frank_action_short_out(speedModifier)
        break;
        case 6:
            frank_action_death(speedModifier)
            
                
                var pe;
                pe=part_emitter_create(partSystem)
                part_emitter_region(partSystem,pe,head_x-20,head_x+20,head_y-40,head_y,ps_shape_ellipse,ps_distr_invgaussian)
                part_type_color1(global.partDotGravity,c_orange)
                part_type_size(global.partDotGravity,0.5,0.5,0,0)
                part_type_speed(global.partDotGravity,1,3,0,0)
                part_type_direction(global.partDotGravity,0,360,0,0)
                part_emitter_burst(partSystem,pe,global.partDotGravity,5)
                part_type_color1(global.partDotGravity,c_white)
                part_type_size(global.partDotGravity,1,1,0,0)
                part_type_speed(global.partDotGravity,0,0,0,0)
                part_type_direction(global.partDotGravity,0,0,0,0)
                part_emitter_destroy(partSystem,pe)
        break;
    }
}



if action!=6 explosiontimer=150
else if actionFrame<90 explosiontimer=150
explosiontimer=alarm_go(explosiontimer)

if alarm_triggered(explosiontimer){
    var Expl;
    Expl=part_emitter_create(partSystem)
    part_emitter_region(partSystem,Expl,x-120,x+120,ground-120,ground+120,ps_shape_ellipse,ps_distr_linear)
    part_emitter_burst(partSystem,Expl,global.partExplosion,64)
    part_emitter_burst(partSystem,Expl,global.partSmoke,64)
    part_emitter_destroy(partSystem,Expl)
    audio_play_sound(choose(sndExplosion1,sndExplosion2,sndExplosion3,sndExplosion4),10,0)

    instance_destroy()
}

//ʱ
actiontimer=alarm_go_value(actiontimer,speedModifier)
if action!=0 actiontimer=90
if alarm_triggered(actiontimer){
    
    var allow;
    allow=0
    if order=0{
        with Weapon if row=other.row and Mech and !pro_electricity and !invisible and x<=other.x allow=1
        if !allow order+=1
    }
    if order=1{
        if instance_number(Object)>1 allow=1
        if allow{
            var enemy,i;
            enemy = -4
            for (i=0;i<instance_number(Object);i+=1) {
                enemy=instance_find(Object,i)
                if enemy.party!=party and !enemy.invisible{
                    break;
                }else{
                    enemy = -4
                }
            }
            if instance_exists(enemy){
                rocketTargetx=enemy.x
                rocketTargetg=enemy.z
            }else order+=1
        }else order+=1
    }
    
    switch order{
        case 0:frank_action_play(2)
            audio_play_sound(sndTeslaPower,10,0)
        break;
        case 1:frank_action_play(4)
        break;
        case 2:frank_action_play(3)
        break;
    }
    order+=1
    order= order mod 3
    
}


mode=1
if action=2 or action=3 or action=4 mode=2
//۹
eyelight=0
if action!=5 and action!=6{
    eyelighttimer+=1*speedModifier
    if (eyelighttimer>=60 and eyelighttimer<=62) 
    or (eyelighttimer>=70 and eyelighttimer<=72)
    or (eyelighttimer>=100 and eyelighttimer<=110){
    
    }else eyelight=1
    eyelighttimer=eyelighttimer mod 120
}else if action=5 {
    eyelight=0
}else if action=6 {
    eyelighttimer+=1*speedModifier
    if eyelighttimer>1 eyelight=1
    eyelighttimer=eyelighttimer mod 4
}





//·


//ŵ
if discharging{
    var h;
    dx-=7*speedModifier
    h=-get_eheight(dx,z)
    with Weapon if collision_line(other.dx,0,other.dx,room_height,id,1,0) and row=other.row {
        if Mech=1 and !shorted and !pro_electricity {
            shorted=1
            short_timer=240
            if !audio_is_playing(sndPowerOff) audio_play_sound(sndPowerOff,10,0)
        }if object_index=TNT{
            charged=1
        }
    }
    var burst;
    burst=part_emitter_create(partSystem)
    part_emitter_region(partSystem,burst,dx,dx,y-10+h,y+10+h,ps_shape_ellipse,ps_distr_linear)
    part_emitter_burst(partSystem,burst,global.partExplosion,1)
    part_emitter_region(partSystem,burst,dx-20,dx+20,y-20+h,y+20+h,ps_shape_ellipse,ps_distr_gaussian)
    part_emitter_burst(partSystem,burst,global.partStatic,1)
    part_emitter_destroy(partSystem,burst)
    if dx<level_left_border + level_border_width {
        discharging=0
    }
    
    with Pool if other.dx>left_x and other.dx<=right_x and other.z>top_z and other.z<=bottom_z{
		var elec_x,elec_z;
		elec_x = other.dx
		elec_z = other.z
        with Weapon if point_distance(x,z,elec_x,elec_z)<=240{
            if Mech=1 and !shorted and !pro_electricity {
                shorted=1
                short_timer=240
                if !audio_is_playing(sndPowerOff) audio_play_sound(sndPowerOff,10,0)
            }if object_index=TNT{
                charged=1
            }
        }
    }
	draw_electric_water(dx,z,240,240)
}else dx=x

//̬
if HP<=maxHP/2+(maxHP/2*(LevelMain.difficulty==game_difficulty.Hard)){
    if texture=1{
        var flesh,blood;
        flesh=part_emitter_create(partSystem)
        part_emitter_region(partSystem,flesh,x-40,x+40,y-200,y,ps_shape_ellipse,ps_distr_linear)
        part_emitter_burst(partSystem,flesh,global.partFleshPart,20)
        part_emitter_destroy(partSystem,flesh)

        blood=part_emitter_create(partSystem)
        part_emitter_region(partSystem,blood,x-40,x+40,y-200,y,ps_shape_ellipse,ps_distr_linear)
        part_type_life(global.partDotGravity,15,15)
        part_type_gravity(global.partDotGravity,0.5,270)
        part_type_speed(global.partDotGravity,1,5,0,0)
        part_type_color1(global.partDotGravity,c_red)
        part_type_direction(global.partDotGravity,60,120,0,5)
        part_type_alpha2(global.partDotGravity,1,0)
        part_emitter_burst(partSystem,blood,global.partDotGravity,30)
        part_type_alpha1(global.partDotGravity,1)
        part_emitter_destroy(partSystem,blood)
        audio_play_sound(sndVortex,10,0)
    }
    image_index=1
    texture=4
    steel=1
}


//
if inAir=0
{
	if dead
	{
	    mask_index=sprEmpty
	    dead=1
	    shorted=0
	    discharging=0
	    if action!=6 frank_action_play(6)
	    eyelight=choose(0,1)
	}
	else 
	{
	    if shorted=0 shortCountDown=240
	    else {
	        discharging=0
	        shortCountDown-=1
	        if action!=5 frank_action_play(5)
	        if shortCountDown<=0{
	            shorted=0
	            frank_action_play(1)
	            audio_play_sound(sndPowerOn,10,0)
	        }
	    }
	    mask_index=sprFrankImage
	}
}

//ŵЧ
chargeSound=timer_go_value(chargeSound,speedModifier)
if discharging=1 {
    if alarm_triggered(chargeSound) {
        audio_play_sound(sndTeslaAttack,10,0)
        chargeSound=15
    }
    if chargeSound<0 chargeSound=1
    
}

shadow_x=x
shadow_y=ground
shadow_xscale=max((600-height)/400,0)
shadow_yscale=max((600-height)/400,0)

//Ծ
if inAir=1{
    jumptime+=1
    
    height=-156.8*sqr(jumptime/10)+400*(jumptime/10)

    if height<=0{
        position_set_speed(0,0,0)
        height=0
        zspeed=0
        xspeed=0
        var success;
        success=0
        with Weapon{
            if row=other.row and party!=other.party
                if abs(x-other.x)<64 or abs(x-(other.x-64))<64{
                    HP=0
                    success=1
            }
        }with Enemy{
            if row=other.row and party!=other.party
                if abs(x-other.x)<64 or abs(x-(other.x-64))<64
                    HP=0
        }with Obstacle{
            if row=other.row and party!=other.party
                if abs(x-other.x)<64 or abs(x-(other.x-64))<64
                    HP=0
        }
        if success audio_play_sound(sndSmash,10,0)
        audio_play_sound(sndThump,10,0)
        if steel =1 audio_play_sound(sndAnvil,10,0)
        inAir=0
        jumping=0
        Camera.shake=15
    }
}else jumptime=0

if haveHead and eyelight{
    var heada,ex,ey;
    heada=image_angle+body_angle+head_angle
    ex=head_x+image_xscale*lengthdir_x(-20,heada)-image_yscale*lengthdir_y(-21,heada)
    ey=head_y+image_yscale*lengthdir_x(-21,heada)+image_xscale*lengthdir_y(-20,heada)
    draw_light(ex,ey,10,10,color_mix(image_blend ,c_aqua),image_alpha)
    ex=head_x+image_xscale*lengthdir_x(-11,heada)-image_yscale*lengthdir_y(-21,heada)
    ey=head_y+image_yscale*lengthdir_x(-21,heada)+image_xscale*lengthdir_y(-11,heada)
    draw_light(ex,ey,10,10,color_mix(image_blend ,c_aqua),image_alpha)
}



var static;
static=part_emitter_create(partSystem)
if !dead{
    part_emitter_region(partSystem,static,body_x-40,body_x+40,head_y-40,y,ps_shape_ellipse,ps_distr_linear)
    part_emitter_burst(partSystem,static,global.partStatic,1)
    if shorted=1 part_emitter_burst(partSystem,static,global.partStatic,4)
}else{
    part_emitter_region(partSystem,static,body_x-40,body_x+40,head_y,y,ps_shape_ellipse,ps_distr_linear)
    part_emitter_burst(partSystem,static,global.partStatic,5)
}part_emitter_destroy(partSystem,static)

