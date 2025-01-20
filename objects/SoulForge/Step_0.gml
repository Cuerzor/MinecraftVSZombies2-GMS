event_inherited()



if unable {
    image_index=0
    shining = 0 
}else{
    image_index=1
    shining = 1
}

if shining{
	draw_light(x,y,120+(LevelMain.difficulty == game_difficulty.Easy)*80,120+(LevelMain.difficulty == game_difficulty.Easy)*80,c_yellow,1)
}

if stopped exit;

attack_confirm()
shoot_timer = alarm_go(shoot_timer);
if (alarm_triggered(shoot_timer))
{
	if(attacking=1) or bean=1 and !unable{
	    var a;
	    a=instance_create_depth(x+10*image_xscale,y,depth,FireBall)
    
		var bullet_dir = 0;
		if bean==1
		{
	        bullet_dir=-cos(dir)*45
	        dir+=0.3
	    }
	    a.party=party
	    a.xspeed=lengthdir_x(14,bullet_dir)*image_xscale
	    a.zspeed=lengthdir_y(14,bullet_dir)*image_yscale
	    a.owner=id
    
	    a.row=row
	    a.damage=40
    
	    a.ground=ground
	    a.z=z
	    a.height=(32+irandom(8)-4)*image_yscale+height
	    a.image_xscale=image_xscale
	    a.image_yscale=image_yscale
    
	    audio_play_sound(sndFire,10,0)
	}
	shoot_timer = 42;
}



var pe;
    pe=part_emitter_create(partSystem)
    
    part_emitter_region(partSystem,pe,x+17*image_xscale,x+29*image_xscale,y-2*image_yscale,y+20*image_yscale,ps_shape_ellipse,ps_distr_linear)
    part_emitter_burst(partSystem,pe,global.partEmber,-2)
    part_emitter_destroy(partSystem,pe)

    
hellfire_timer = timer_go(hellfire_timer)

if hellfire_timer == 0 {
    bean=0
    dir=pi/2
}

if bean=1{
    shoot_timer = 1;
}else {
    hellfire_timer=150
}



