event_inherited()

if stopped exit;

var xsc,ysc,open,ready;
xsc=image_xscale
ysc=image_yscale
open = 0;
ready = 0;

if (flash_shake == 1) 
    flash_shake = 0.95;
else if (flash_shake == 0.95) 
    flash_shake = 1;

if (absorbtimer > -1) absorbtimer -= 1;
if (absorbtimer == 0) {
    absorbtime = 0;
    absorbing = true;
    heightDif = y - flash_y;
    originFlash_x = flash_x;
}

if (absorbing ){
    
    if (absorbtime<20){
        absorbtime += 1;
        flash_y += 1.28*absorbtime-(268.8-heightDif)/20;
        flash_x = originFlash_x+(x-originFlash_x)*absorbtime/20
    }else {
        flash_x = x;
        flash_y = y;
        flash_xscale = 0.5*image_xscale;
        flash_yscale = 0.5*image_yscale;
        if (absorbtime == 20) ps_destroy(psFall)
    }
    
}

if ((absorbing and absorbtime < 20) or absorbtimer>0){
    var peFall;
    psFall = ps_create(psFall,depth);
    peFall = part_emitter_create(psFall);
    part_emitter_region(psFall,peFall,flash_x-24,flash_x+24,flash_y-24,flash_y+24,ps_shape_ellipse,ps_distr_gaussian)
    part_type_color1(global.partMagicFall,c_aqua)
    part_emitter_burst(psFall,peFall,global.partMagicFall,1)
    part_type_color1(global.partMagicFall,c_white)
    part_emitter_destroy(psFall,peFall)
}

if (flash_xscale > 0.5) flash_xscale -= (flash_xscale-0.5)*0.3
if (flash_yscale > 0.5) flash_yscale -= (flash_yscale-0.5)*0.3

if swallowing == false {
    
    atkobj = -4
    with Enemy{
        if row=other.row and x>other.x-32*xsc and bbox_left<=other.x+120*xsc and other.party!=party and !special{
            if !instance_exists(other.atkobj){
                if invisible=0 other.atkobj=id
            }else if bbox_left<other.atkobj.bbox_left {
                if invisible=0 other.atkobj=id
            }
        }
    }
    
    if instance_exists(atkobj) {
        if atkobj.row=row and atkobj.x>x-32*xsc and atkobj.bbox_left<=x+120*xsc and atkobj.HP>0 and !atkobj.special and atkobj.Theight<=ShootHeight*ysc+Theight and atkobj.party!=party{
            if atkobj.invisible=0 
                open = 1;
        }
    }
    if (bean) open = 1

    if (open == true){
        if (opening == 0){
            audio_play_sound(sndChestOpen,10,0);
            opening = 1;
        }
    }else{
        if (opening == 1){
            audio_play_sound(sndChestClose,10,0)
            opening = 0 ;
        }
    }
    
    //ظ
    if (opening == true){
        if (cover_index < 5)
            cover_index += 0.5;
        if (cover_index >= 5) 
            ready = 1;
    }else{
        if cover_index>0
            cover_index-=0.5
    }
}

if (ready){
    if (bean and loms_stage = 0)
	{
        loms_stage = 1;
	}
	else if (!bean)
	{
	    if instance_exists(atkobj) 
		{
	        if (atkobj.bbox_left<=x+40 and atkobj.HP>0 and !atkobj.special)
			{
	            nobean = true;
	            audio_play_sound(sndMagical,10,0);
	            HP = maximum;
	            maxHP = maximum
				invincible = 1
	            swallowing = true;
	            showFlash = true;
	            flash_x = atkobj.x;
	            flash_y = atkobj.y-atkobj.sprite_height/2;
	            flash_xscale = atkobj.sprite_width/48
	            flash_yscale = atkobj.sprite_height/48
	            absorbtimer = 30;
	            atkobj.HP=0
	            atkobj.deathReason=2
			}
	    }
	}
}

if swallowing == true{
        with curse_bound 
		{
			dead = true;
		}
        //ChestClose
        if absorbtime == 20 and cover_index>0{
            if cover_index>4 audio_play_sound(sndChestClose,10,0)
                cover_index-=1
            }if cover_index=0{
                basic_xscale-=0.05
                basic_yscale-=0.05
                shadow_xscale = basic_xscale * xscale_modifier
                shadow_yscale = basic_yscale * yscale_modifier
            if basic_xscale<=0 {
                instance_create_depth(x,y,-720,StarShard)
                instance_destroy()
        }
    }
}

if (loms_stage > 0 and bean){
    
	switch (loms_stage)
	{
		case 1: case 3: case 5:
			loms_timer = timer_go(loms_timer);
			if (alarm_triggered(loms_timer))
			{
				loms_stage += 1;
				loms_timer = 30;
			}
			break;
		
		case 2:
			
			if (loms_y > -15)
				loms_y -= 1.5;
			else
			{
				loms_stage = 3;
				loms_timer = 30;
			}
			break;
		
	    case 4:
			loms_timer = 30;
	        if (loms_y < 6)
	            loms_y += 1.5;
	        else
	        {
				loms_stage = 5;
				loms_timer = 30;
			}
			break;

	    case 6: 
			if (ghast_summoned == false)
			{
		        var ghast = enemy_create(x,ground,12);
				with (ghast)
				{
					position_init(other.z, other.height + 16);
				}
		        ghast.charmed = 1;
		        ghast.mind_clearable = 0;
				ghast.party = party;
		        ghast.basic_xscale = 0;
		        ghast.basic_yscale = 0;
				ghast.image_xscale = 0;
				ghast.image_yscale = 0;
				ghast.largening = true;
		        audio_play_sound(sndFireBall,10,0);
				
				ghast_summoned = true;
			}
			loms_timer = timer_go(loms_timer);
			if (alarm_triggered(loms_timer))
			{
				loms_stage += 1;
				loms_timer = 30;
			}
			break;
		case 7:
			sprite_index=sprMagichest;
	        ready=0;
	        bean=false;
	        open=0;
	        ghast=-4;
	        loms_stage = 0;
			loms_timer = 30;
			ghast_summoned = false;
			break;
	}
    
}

