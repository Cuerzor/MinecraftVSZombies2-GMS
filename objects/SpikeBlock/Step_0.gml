event_inherited()

position_update(-28*basic_yscale)
if stopped exit;

prick_timer = alarm_go(prick_timer);
if (prick_timer <= 0)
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
	}with Obstacle if row=other.row  and party!=other.party and !NoGravity and height<= 0 and HP>0{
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
	prick_timer = 30;
	if (success or bean) {
	    basic_yscale = 1.5
		position_update(-28*basic_yscale)
	}
}

ultimate_timer = alarm_go(ultimate_timer);
if (alarm_triggered(ultimate_timer))
{
	bean = false;
}

depth=11

if bean {
    with Enemy{
        if row = other. row and party != other.party and height <= 0{
            x+= sign(other.x-x)*10
        }
    }
    var partx;
    repeat(5){
        partx=random_range(level_left_border,level_right_border)
        part_particles_create(partSystem,partx,z-get_eheight(partx,z),global.partSpike,1)
    }
    prick_timer = min(prick_timer,4)
}else 
	ultimate_timer = 120;

if basic_yscale> 1{
    if (!bean)
		basic_yscale -= 0.05
    else 
		basic_yscale -= 0.2
}
basic_yscale = max(1,basic_yscale)

position_update(-28*basic_yscale)

