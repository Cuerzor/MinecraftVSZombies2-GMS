event_inherited()

if stopped exit;

attack_confirm()

shoot_timer = alarm_go(shoot_timer);
if(alarm_triggered(shoot_timer))
{
	if(attacking=1) or bean=1 and !unable{
	    headx=-9.8
    
	    var arrow;
	    arrow=instance_create_depth(x+10*image_xscale,y,0,Arrow)
	    if bean=0 arrow.xspeed=10*image_xscale
	    if bean=1 arrow.xspeed=20*image_xscale
	    arrow.row=row
	    arrow.damage=20
	    arrow.able=1
	    arrow.owner=id
    
	    arrow.height=(32+irandom(8)-4)*image_yscale+height
	    arrow.z=z
	    arrow.ground=ground
    
	    arrow.party=party
	    arrow.image_xscale=image_xscale
	    arrow.image_yscale=image_yscale
	    audio_play_sound(sndShot,10,0)
	    image_index=1
	    var peflash;
	    peflash=part_emitter_create(partSystem)
	    part_emitter_region(partSystem,peflash,x+16*image_xscale,x+16*image_xscale,y-1*image_yscale,y-1*image_yscale,ps_shape_rectangle,ps_distr_linear)
	    part_emitter_burst(partSystem,peflash,global.partFlash,1)
	    part_emitter_destroy(partSystem,peflash)
	}
	shoot_timer = 42;
}

ultimate_interval_timer = alarm_go(ultimate_interval_timer);
if(alarm_triggered(ultimate_interval_timer))
{
	ultimate_interval_timer = 2;
	shoot_timer = 1;
}

ultimate_timer = alarm_go(ultimate_timer);
if(alarm_triggered(ultimate_timer))
{
	ultimate_interval_timer = 0;
	bean = false;
}

if bean!=1 {
    ultimate_timer = 120;
	ultimate_interval_timer = 2;
	ultimated = 0
}else{
	if ultimated == 0 and global.OverwatchSoundOpen{
		audio_play_sound(sndMoltenCore,1000,0)
		ultimated = 1
	}
}
if headx<0 headx+=0.7



