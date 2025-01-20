event_inherited()

position_update(-28*basic_yscale)

if stopped exit;


prick_timer = alarm_go(prick_timer);
if (alarm_triggered(prick_timer))
{
	var success;
	success = false;
	with Weapon if row=other.row and party!=other.party and !NoGravity and height<= 0  and HP>0{
	    if place_meeting(x,y,other.id) or other.bean{
	        behurt(20,1,0,0)
	        weapon_play_sound(sound,2)
	        success = true;
	    }
	}
	with Enemy if row=other.row and party!=other.party and !NoGravity and height<= 0 and HP>0{
	    if place_meeting(x,y,other.id) or other.bean{
	        behurt(20,1,0,0)
	        if armor_type and armor_type!=3 hurt_sound_play(armor_texture,0,0)
	        else hurt_sound_play(texture,0,0)
	        success = true;
	    }
	}with Obstacle if row=other.row and party!=other.party and !NoGravity and height<= 0 and HP>0{
	    if place_meeting(x,y,other.id) or other.bean{
	        behurt(20,1,0,0)
	        if armor_type and armor_type!=3 hurt_sound_play(armor_texture,0,0)
	        else hurt_sound_play(texture,0,0)
	        success = true;
	    }
	}with Boss if row=other.row and party!=other.party and !NoGravity and height<= 0  and HP>0{
	    if place_meeting(x,y,other.id) or other.bean{
	        behurt(20,1,0,0)
	        if armor_type and armor_type!=3 hurt_sound_play(armor_texture,0,0)
	        else hurt_sound_play(texture,0,0)
	        success = true;
	    }
	}
	prick_timer = 15;
	if (success or bean) {
	    basic_yscale = 1.5
		position_update(-28*basic_yscale)
	}
}

ultimate_timer = timer_go(ultimate_timer);
if (alarm_triggered(ultimate_timer))
{
	bean = false;
}

mending_timer = timer_go(mending_timer);
if (alarm_triggered(mending_timer))
{
	fixing = 1
	fix_over_timer = 15
	var sndPlay;
	sndPlay = false;
	with Weapon {
	    if (row == other. row and party == other.party and id != other.id and HP<maxHP)
	        sndPlay = true
	}
	if(sndPlay) audio_play_sound(sndFix,10,0)
}

depth=11
fix_over_timer = timer_go(fix_over_timer)

if bean {
    if alarm_triggered(fix_over_timer){
        mending_timer = 15;
        fixing = 0;
    }
    
    if fixing{
        with Weapon{
            if row == other. row and party == other.party and id != other.id and HP<maxHP{
                    HP+=5
                    part_type_direction(global.partDotGravity,0,360,0,0)
                    part_type_speed(global.partDotGravity,3,3,0,0)
                    part_type_color1(global.partDotGravity,c_orange)
                    part_type_size(global.partDotGravity,0.5,0.5,0,0)
                    part_type_life(global.partDotGravity,7,7)
                    part_particles_create(partSystem,x,y,global.partDotGravity,10)
                    part_particles_create(partSystem,x,y,global.partWeldingFlash,10)
                    part_type_color1(global.partDotGravity,c_white)
                    part_type_size(global.partDotGravity,1,1,0,0)
                    part_type_life(global.partDotGravity,30,30)
                    part_type_direction(global.partDotGravity,0,0,0,0)
                    part_type_speed(global.partDotGravity,0,0,0,0)
            }
        }
    }
    with Enemy{
        if row = other. row and party != other.party and height <= 0{
            x+= sign(other.x-x)*10
        }
    }
    var partx;
    repeat(5){
        partx=random_range(level_left_border,level_left_border+800)
        part_particles_create(partSystem,partx,z-get_eheight(partx,z),global.partDiamondSpike,1)
    }
    prick_timer = min(prick_timer,2)
}else {
    ultimate_timer = 120;
    mending_timer = 2;
}

if basic_yscale> 1{
    if (!bean)
		basic_yscale -= 0.05
    else 
		basic_yscale -= 0.2
}
basic_yscale = max(1,basic_yscale)

position_update(-28*basic_yscale)

