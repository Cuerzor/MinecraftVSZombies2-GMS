event_inherited();
if pausing exit;

destroy_timer = timer_go(destroy_timer);
if (alarm_triggered(destroy_timer))
{
	var PS,Expl;
	PS=part_system_create()
	part_system_depth(PS,depth)
	Expl=part_emitter_create(PS)
	part_emitter_region(PS,Expl,x-20,x+20,y-40,y,ps_shape_ellipse,ps_distr_linear)
	part_emitter_burst(PS,Expl,global.partExplosion,3)
	part_emitter_burst(PS,Expl,global.partSmoke,3)
	part_emitter_destroy(PS,Expl)
	audio_play_sound(choose(sndExplosion1,sndExplosion2,sndExplosion3,sndExplosion4),10,0)
	ps_destroy(PS)
	instance_destroy()
}


droptime+=1
xspeed+=0.1
xspeed=min(0,xspeed)
image_angle+=angle_speed
angle_speed-=0.1
angle_speed=max(0,angle_speed)
if !stop yspeed-=0.5
else height=0
if height<=0{
    height=0
    yspeed=-yspeed/5*2
    if yspeed<=0.6{
        stop=1
    }
}
position_set(1,-21)

