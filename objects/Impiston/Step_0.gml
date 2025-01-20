event_inherited()

if stopped exit;

restore_timer = alarm_go(restore_timer);
if (alarm_triggered(restore_timer))
{
	isAttacked = false;
	hand_angle = 0;
	hand_alpha = 1;
	arm_x = 12;
	arm_y = 0;
	hand_y = 0;
	hand_x = 0;
	mask_index = -1;
	damagetimer = -1;
}

var inRange,xsc,ysc;
inRange = false;
xsc = image_xscale;
ysc = image_yscale;

retractiontimer = alarm_go(retractiontimer)
if retractiontimer == 0{
    elongation = -1
}

damagetimer = alarm_go(damagetimer)
if damagetimer == 0{
    attacking = 0;
    hand_angle -= 3;
    hand_alpha -= 1/30;
    arm_x -= 3;
    hand_y += 2;
    damagetimer = 1;
}

//Attack Confirm

attacking = false;

if (bean == false and !isAttacked) {

    with Enemy{
        
        if (!other.isAttacked and Theight<=other.ShootHeight*ysc+other.Theight and other.party!=party and !special){
            switch (sign(xsc)){
                case -1:inRange = (x < other.x-5*xsc and bbox_right>=other.x+30*xsc and row == other.row and x<level_right_border);break;
                case 0:inRange = false;break;
                case 1:inRange = (x > other.x-5*xsc and bbox_left<=other.x+30*xsc  and row == other.row and x<level_right_border);break;
            }
            if (inRange and invisible == 0){
                other.attacking = 1;
            }
        }
    }
    
    with CoffinRoom{
        if (!other.isAttacked and Theight<=other.ShootHeight*ysc+other.Theight and other.party!=party){
        switch (sign(xsc)){
            case -1:inRange = (x < other.x-5*xsc and bbox_right>=other.x+80*xsc and row == other.row and x<level_right_border);break;
            case 0:inRange = false;break;
            case 1:inRange = (x > other.x-5*xsc and bbox_left<=other.x+80*xsc and row == other.row and x<level_right_border);break;
        }
    
        if (inRange and other.isAttacked=0 and object_index=CoffinRoom)
            other.attacking = 1;
        }
    }
    
    with Weapon{
        
        if (!other.isAttacked and Theight<=other.ShootHeight*ysc+other.Theight and other.party!=party){
            switch (sign(xsc)){
                case -1:inRange = (x < other.x-5*xsc and bbox_right>=other.x+80*xsc and row == other.row and x<level_right_border);break;
                case 0:inRange = false;break;
                case 1:inRange = (x > other.x-5*xsc and bbox_left<=other.x+80*xsc and row == other.row and x<level_right_border);break;
            }
            if (inRange){
                other.attacking = 1;
            }
        }
    }

}

var pushSpeed;
pushSpeed=21.9*xsc

//Attack
if (attacking == true and isAttacked == false and bean == false) {
    mask_index = sprImpistonBody;
    arm_x = 64;
    hand_x = 48;
    isAttacked = true;
    damagetimer = 30;
	restore_timer = 600;
    audio_play_sound(sndImpact,10,0);
    
    with Enemy{
        switch (sign(xsc)){
            case -1:
                inRange = (bbox_left < other.bbox_left+8*xsc and bbox_left <= other.x+80*xsc and row == other.row);
            break;
            case 0:
                inRange = false;
            break;
            case 1:
                inRange = (bbox_left > other.bbox_left+8*xsc and bbox_left <= other.x+80*xsc and row == other.row);
            break;
        }
        if (inRange and party!=other.party and Theight<=other.ShootHeight+other.Theight and !special and !dead){
           if spectral=0{
               behurt(100,1,3,1);
               knockback_speed += pushSpeed
           }
        }
    }
    
    with Obstacle{
		if object_index == CoffinRoom or object_index == CoffinLid{
        switch (sign(xsc)){
            case -1:
                inRange = (bbox_left < other.bbox_left+12*xsc and bbox_left <= other.x+80*xsc and row == other.row);
            break;
            case 0:
                inRange = false;
            break;
            case 1:
                inRange = (bbox_left > other.bbox_left+12*xsc and bbox_left <= other.x+80*xsc and row == other.row);
            break;
        }
        
        if (inRange and (texture == 3 or texture == 6) and party != other.party){
            HP = 0
            deathReason = 1
			destroyed = 1
        }
		}
    }
    
    with Weapon{
        switch (sign(xsc)){
            case -1:
                inRange = (bbox_left < other.bbox_left+12*xsc and bbox_left >= other.x+80*xsc and row == other.row);
            break;
            case 0:
                inRange = false;
            break;
            case 1:
                inRange = (bbox_left > other.bbox_left+12*xsc and bbox_left <= other.x+80*xsc and row == other.row);
            break;
        }
        if (inRange and party!=other.party and Theight<=other.ShootHeight+other.Theight){
            behurt(100,1,3,1);
            weapon_play_sound(sound,2)
            if texture == 3 or texture == 6 HP = 0
        }
    }
}

if (!bean) isStatsReseted = false;
if (bean == true and elongation == 0 and !isStatsReseted){
    isStatsReseted = true;
    isAttacked = false;
    attacking = false ;
    elongation = 1;
    hand_angle = 0;
    hand_alpha = 1;
    arm_x = 12;
    hand_y = 0;
    hand_x = 0;
    restore_timer = -1;
    damagetimer = -1;
}



if elongation == 1{
    hand_alpha=1
    
    if (hand_x+x < camera_get_view_x(view_camera[0])+camera_get_view_width(view_camera[0])) {
        arm_x += 16;
        hand_x += 16;
    }else elongation = 0;
    
    retractiontimer=30
    
    with Enemy{
        switch (sign(xsc)){
            case -1:
                inRange = (bbox_left < other.x+(other.hand_x-3)*xsc and bbox_left >= other.x+(other.hand_x+30)*xsc and row == other.row);
            break;
            case 0:
                inRange = false;
            break;
            case 1:
                inRange = (bbox_left > other.x+(other.hand_x-3)*xsc and bbox_left <= other.x+(other.hand_x+30)*xsc and row == other.row);
            break;
        }
        if (inRange and party!=other.party and Theight<=other.ShootHeight+other.Theight and !special and !dead){
            
            if spectral=0{
                if !NoGravity and height<= 0{
                    var dirt;
                    dirt=part_emitter_create(partSystem)
                    part_emitter_region(partSystem,dirt,x-sprite_width/2,x+sprite_width/2,y,y-5,ps_shape_rectangle,ps_distr_linear)
                    part_type_life(global.partDirt,15,15)
                    part_type_speed(global.partDirt,2.5,2.5,0,0)
                    part_emitter_burst(partSystem,dirt,global.partDirt,10)
                    part_emitter_destroy(partSystem,dirt)
                }
                behurt(10,1,3,1);
                knockback_speed = max(knockback_speed,16)
            }
        }
    }
    
    with Obstacle{
		if object_index == CoffinRoom or object_index == CoffinLid{
        switch (sign(xsc)){
            case -1:
                inRange = (bbox_left < other.x+(other.hand_x+12)*xsc and bbox_left >= other.x+(other.hand_x+30)*xsc and row == other.row);
            break;
            case 0:
                inRange = false;
            break;
            case 1:
                inRange = (bbox_left > other.x+(other.hand_x+12)*xsc and bbox_left <= other.x+(other.hand_x+30)*xsc and row == other.row);
            break;
        }
        if (inRange and party!=other.party and Theight<=other.ShootHeight+other.Theight and !dead){
            HP = 0
            deathReason  =1
			destroyed = 1
        }
		}
    }
    
    with Weapon{
        switch (sign(xsc)){
            case -1:
                inRange = (bbox_left < other.x+(other.hand_x+12)*xsc and bbox_left >= other.x+(other.hand_x+30)*xsc and row == other.row);
            break;
            case 0:
                inRange = false;
            break;
            case 1:
                inRange = (bbox_left > other.x+(other.hand_x+12)*xsc and bbox_left <= other.x+(other.hand_x+30)*xsc and row == other.row);
            break;
        }
        if (inRange and party!=other.party and Theight<=other.ShootHeight+other.Theight and !dead){
            behurt(10,1,3,1);
            weapon_play_sound(sound,2)
        }
    }
}

else 
if elongation == -1{
    if hand_x>0 {
        hand_x -= 12;
        arm_x -= 12;
    }
    isAttacked=0
    if hand_x<=0 {
        bean=0
        elongation=0
    }
}

hand_x = max(0,hand_x);
arm_x = max(12,arm_x);

