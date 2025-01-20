event_inherited()

if stopped exit;

attack_confirm()


if bean!=1 {
	ultimate_timer=120;
	ultimated = 0
}else{
	if ultimated == 0 and global.OverwatchSoundOpen{
		audio_play_sound(sndMoltenCore,1000,0)
		ultimated = 1
	}
}

#region 调整头位置
if headx<0{
	if (headx + 0.7 > 0)
	{
		headx = 0;
	}
	else
	{
		headx+=0.7
	}
}if headx>0{
	if (headx - 0.7 < 0)
	{
		headx = 0;
	}
	else
	{
		headx-=0.7
	}
}
#endregion

if (bean == 1)
{
	fire_timer = min(fire_timer,2);
	back_fire_timer = min(back_fire_timer, 30);
	back_fire_again_timer = max(1,min(back_fire_again_timer, 6));
}

fire_timer = alarm_go(fire_timer);
back_fire_timer = alarm_go(back_fire_timer);
back_fire_again_timer = timer_go(back_fire_again_timer)
ultimate_timer = timer_go(ultimate_timer);

if (alarm_triggered(ultimate_timer)){
	bean=0
}

#region 前方攻击
if (alarm_triggered(fire_timer)){
	if(attacking=1) or bean=1 and !unable{
	    headx+=-9.8
    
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
	fire_timer=42
}
#endregion

#region 后方攻击
if (alarm_triggered(back_fire_timer) or alarm_triggered(back_fire_again_timer) and !unable){
	if (bean == 0)
	{
		#region 不开大状况下
		if (back_attacking=1) and !unable{
		    headx+=9.8
    
		    var arrow;
		    arrow=instance_create_depth(x-15*image_xscale,y,0,Arrow)
		    arrow.xspeed=-10*image_xscale
		    arrow.row=row
		    arrow.damage=20
		    arrow.able=1
		    arrow.owner=id
    
		    arrow.height=(32+irandom(8)-4)*image_yscale+height
		    arrow.z=z
		    arrow.ground=ground
    
		    arrow.party=party
		    arrow.image_xscale=-image_xscale
		    arrow.image_yscale=image_yscale
		    audio_play_sound(sndShot,10,0)
		    var peflash;
		    peflash=part_emitter_create(partSystem)
		    part_emitter_region(partSystem,peflash,x-24*image_xscale,x-24*image_xscale,y-1*image_yscale,y-1*image_yscale,ps_shape_rectangle,ps_distr_linear)
		    part_emitter_burst(partSystem,peflash,global.partFlash,1)
		    part_emitter_destroy(partSystem,peflash)
		}
		back_fire_timer = 42
		if (back_fire_times > 0)
		{
			back_fire_again_timer=6
			back_fire_times --;
		}
		else
		{
			back_fire_times = 1;		
		}
		#endregion
	}
	else if (bean == 1)
	{
		
		#region 开大状况下
		
		if (alarm_triggered(back_fire_timer)){
		    headx+=9.8
    
		    var arrow;
		    arrow=instance_create_depth(x-15*image_xscale,y-16,0,SmallRocket)
		    arrow.xspeed=-5*image_xscale
		    arrow.row=row
		    arrow.damage=300
		    arrow.able=1
		    arrow.owner=id
    
		    arrow.height=(48+irandom(8)-4)*image_yscale+height
		    arrow.z=z
		    arrow.ground=ground
    
		    arrow.party=party
		    arrow.image_xscale=-image_xscale
		    arrow.image_yscale=image_yscale
		    audio_play_sound(sndMissile,10,0)
			
			back_fire_timer = 30
		}
		if (alarm_triggered(back_fire_again_timer)){
		    headx+=9.8
    
		    var arrow;
		    arrow=instance_create_depth(x-15*image_xscale,y,0,Arrow)
		    arrow.xspeed=-20*image_xscale
		    arrow.row=row
		    arrow.damage=80
		    arrow.able=1
		    arrow.owner=id
    
		    arrow.height=(32+irandom(8)-4)*image_yscale+height
		    arrow.z=z
		    arrow.ground=ground
    
		    arrow.party=party
		    arrow.image_xscale=-image_xscale
		    arrow.image_yscale=image_yscale
		    audio_play_sound(choose(sndTurretFire1, sndTurretFire2, sndTurretFire3, sndTurretFire4),10,0)
		    var peflash;
		    peflash=part_emitter_create(partSystem)
		    part_emitter_region(partSystem,peflash,x-24*image_xscale,x-24*image_xscale,y-1*image_yscale,y-1*image_yscale,ps_shape_rectangle,ps_distr_linear)
		    part_emitter_burst(partSystem,peflash,global.partFlash,1)
		    part_emitter_destroy(partSystem,peflash)
			back_fire_again_timer = 10
		}
		#endregion
	}
}
#endregion

headx = max(-9.8,min(9.8,headx))