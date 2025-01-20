event_inherited()

if pausing exit;

water_position +=13
    water_position = water_position mod 32

actPausing=0

var controlled;
controlled = 0
with Reverser{
    if summoner = 1 and !dead and party == other.party  controlled = 1
}
if controlled =0 {
    if !dead audio_play_sound(sndMindClear,10,0)
    HP = 0
}

if dead and !LevelMain.clear{
	audio_stop_sound(water_sound)
    if music != mscTeruharijou {
        mm_play(mscTeruharijou)
        music = mscTeruharijou
        musicVolumeModifier = 0
    }
    musicVolumeSpeed = 1/60
    mm_set_volume(mscWakasagihime,mm_get_volume(mscWakasagihime)-1/60)
    if mm_get_volume(mscWakasagihime) <= 0 mm_stop(mscWakasagihime)
    EnemyController.wave = 42
}

var fall;
fall = 1
if instance_exists(column) and !dead{
    if column.short =0 {
        yspeed = 27
        fall = 0
    }
}
if fall{
    if height> 1 {
        yspeed -=2
        if height+yspeed <=0 and yspeed<-10 if !dead wakasagihime_action_play(4)
    }
    else {
        height = 0
        yspeed = max(0,yspeed);
    }
}

if action == 2 and actionFrame >= 43  and actionFrame <= 100{
    water_x = x
    water_length += 27
}else{
    water_x -= 27
    water_length-=27
    
    if water_length<0{
        water_sound_timer = 1
        water_x = x
        water_length =0
        //sound_stop(sndWaterGun)
    }
}

if water_length>0{
    water_contact = 0
    if !audio_is_playing(water_sound) water_sound = audio_play_sound(sndWaterGun,10,1)
    var contact_weapon,judge;
    judge = 0
    contact_weapon = collision_line(min(water_x-water_length,water_x-10),y-38,water_x,y-38,Weapon,1,0)
    with contact_weapon{
        judge=other.Theight+38+32>Theight and other.Theight+38-32<=Theight+(y+32-bbox_top) and other.row = row and party!=other.party
    }
    if judge = 0 contact_weapon = -4

    if Theight+38<get_eheight(water_x-water_length,z) or contact_weapon{
        
        if contact_weapon and judge{
            with contact_weapon{
                if Mech or pro_fire and !pro_water and !waterproof{
                    watered = 1
                    watered_timer = 300
                }
            }
        }
        do{
            water_length-=1
            contact_weapon = collision_line(min(water_x-water_length,water_x-10),y-38,water_x,y-38,Weapon,1,0)
            with contact_weapon{
                judge=other.Theight+38+32>Theight and other.Theight+38-32<=Theight+(y+32-bbox_top) and other.row = row and party!=other.party
            }
            if judge = 0 contact_weapon = -4
        }until Theight+38>=get_eheight(water_x-water_length,z) and !contact_weapon or water_length<=10
        water_contact = 1
        
        if water_contact{
            var pe_water;
            pe_water = part_emitter_create(partSystem)
            part_emitter_region(partSystem,pe_water,water_x-water_length-20,water_x-water_length+20,y-38-20,y-38+20,ps_shape_ellipse,ps_distr_gaussian)
            part_type_color1(global.partDotGravity,c_white)
            part_type_direction(global.partDotGravity,0,360,0,0)
            part_type_speed(global.partDotGravity,3,9,0,0)
            part_type_life(global.partDotGravity,10,15)
            part_emitter_burst(partSystem,pe_water,global.partDotGravity,20*ParticleModifier)
            part_type_direction(global.partDotGravity,0,0,0,0)
            part_type_speed(global.partDotGravity,0,0,0,0)
            part_emitter_destroy(partSystem,pe_water)
            part_type_life(global.partDotGravity,30,30)
        }
    }
}else{
	audio_stop_sound(water_sound)
}
head_index = 0
tail_index = 0

if death actPausing=1

if !actPausing {
    switch action{
        case 0:
            wakasagihime_action_stand(speedModifier)
        break;
        case 1:
            wakasagihime_action_move(speedModifier)
            move_towards(target_x,target_z,1*speedModifier)
            if (point_distance(x,z,target_x,target_z)<=1*speedModifier)
            {
                xspeed = 0
                zspeed = 0
                wakasagihime_action_play(0)
            }
        break;
        case 2:
            wakasagihime_action_shoot(speedModifier)
        break;
        case 3:
            wakasagihime_action_fly(speedModifier)
            if height>=1600{
                height = 1
                wakasagihime_action_play(0)
                var wpn;
                wpn = -4
                with Weapon if party!=other.party wpn = id
                
                if instance_exists(wpn) {
                    x= wpn.x
                    z= wpn.z
                }else{

                    x = irandom(8)*80+432
                    z = irandom(4)*80+200
                    
                }
                with instance_create_depth(x+10,y,depth,WaterColumn){
                    other.column = id
                    audio_play_sound(sndLaunch,10,0)
                    position_init(other.z,other.height)
                    party = other.party
                    short =1
                }
            }
        break;
        case 4:
            wakasagihime_action_buffer(speedModifier)
        break;
        case 5:
            wakasagihime_action_faint(speedModifier)
            head_index = 1
            if actionFrame > 15 tail_index = 1
            xspeed = 0
            zspeed = 0
        break;
        case 6:
            wakasagihime_action_wake(speedModifier)
            if actionFrame < 60 tail_index = 1
            xspeed = 0
            zspeed = 0
            
        break;
    }
}
if dead and action!=5 and action!=6 {
    wakasagihime_action_play(5)
}

//ʱ
actiontimer=alarm_go_value(actiontimer,speedModifier)
if action!=0 or dead actiontimer=90
if alarm_triggered(actiontimer){
    order +=1
    order = order mod 3
    var shootable,waterfallable;
    shootable = 0
    waterfallable = 0;
    with Weapon{
        if party!=other.party{
            waterfallable=1
            if x<=other.x-20 and row = other.row
                shootable = 1
        }
    }
    if !shootable and order =1 order+=1
    if !waterfallable and order =2 order+=1
    order = order mod 3
    switch (order){
        case 0:wakasagihime_action_play(1)
            do{
            target_x = irandom(8)*80+level_left_border + level_border_width + 40
            target_z = irandom(4)*80+200+32
            }until point_distance(x,z,target_x,target_z)<=120 and point_distance(x,z,target_x,target_z)>=40
            
        break;
        case 1:wakasagihime_action_play(2)
        break;
        case 2:wakasagihime_action_play(3)
        break;
    }

}

height = max(0,height)


mode=1
if action=2 or action=3 or action=4 mode=2


shadow_x=x
shadow_y=ground
shadow_xscale=max((600-height)/400,0)
shadow_yscale=max((600-height)/400,0)


