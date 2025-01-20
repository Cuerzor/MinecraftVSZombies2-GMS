event_inherited()

if stopped exit;

attack_confirm()

shoot_timer = alarm_go(shoot_timer);
if (alarm_triggered(shoot_timer))
{
	if (attacking=1 and !unable and !bean){
		if (shot_count = 0)
			shot_count = power_level;
	    var a;
	    a=instance_create_depth(x+10*image_xscale,y,depth,Arrow)
	    a.xspeed=10*image_xscale
	    a.row=row
	    a.damage=20
	    a.owner=id
	    a.party = party
    
	    a.ground=ground
	    a.z=z
	    a.height=(32+irandom(8)-4)*image_yscale+height
    
    
	    a.image_xscale=image_xscale
	    a.image_yscale=image_yscale
	    audio_play_sound(sndShot,10,0)
	    headx=-9.8
	    var peflash;
	    peflash=part_emitter_create(partSystem);
	    part_emitter_region(partSystem,peflash,x+16*image_xscale,x+16*image_xscale,y-1*image_yscale,y-1*image_yscale,ps_shape_rectangle,ps_distr_linear)
	    part_emitter_burst(partSystem,peflash,global.partFlash,1)
	    part_emitter_destroy(partSystem,peflash)
	    shot_count -= 1;
	    if shot_count == 0 {
	        shoot_timer = 42;
	    }
		else 
			shoot_timer = round(7/power_level);
	}
	else
	{
		shoot_timer = 42;
	}
}

large_shoot_timer = alarm_go(large_shoot_timer);
if (alarm_triggered(large_shoot_timer))
{
	var ay = y-irandom(8)-4,
	a = instance_create_depth(x+10,ay,depth,LargeArrow);
	a.xspeed=3
	a.row=row
	a.damage=350

	a.height=32+height
	a.z=z


	audio_play_sound(sndSpellCard,10,0)
	headx=-10
	var peflash;
	peflash=part_emitter_create(partSystem)
	part_emitter_region(partSystem,peflash,x+16,x+16,y-1,y-1,ps_shape_rectangle,ps_distr_linear)
	part_emitter_burst(partSystem,peflash,global.partFlash,1)
	part_emitter_destroy(partSystem,peflash)
	large_shot_count -= 1;
	if (large_shot_count > 0) 
		large_shoot_timer = 42;
	if (large_shot_count == 0) 
	{
	    bean = false;
	}
}

if (bean) {
    if large_shot_count == 0 {
        large_shot_count = 5;
        large_shoot_timer = 42;
    }
}
if headx<0 headx+=0.7
gear-= power_level * 3
gear = gear mod 360

if (lever_height < (power_level - 1) * 3)
{
	lever_height ++;
}