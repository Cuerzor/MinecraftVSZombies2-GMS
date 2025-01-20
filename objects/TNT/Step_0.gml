event_inherited()

if stopped exit;

if charmed == 1 {
    if !ready event_user(0)
}


if ready{
    shinning_timer +=1
	shinning_timer = shinning_timer mod 20
	CountDown= alarm_go(CountDown)
	private_white_alpha = (sin(degtorad(shinning_timer*18-90)))/2+0.5;
}

if (CountDown<=5 and !is_time_stopping())
{
	basic_xscale+=0.1
	basic_yscale+=0.1
}

if CountDown=0{
    var pe;
    audio_play_sound(choose(sndExplosion1,sndExplosion2,sndExplosion3,sndExplosion4),10,0)
    pe=part_emitter_create(global.ps_above)
    part_emitter_region(global.ps_above,pe,x-range,x+range,y-range,y+range,ps_shape_ellipse,ps_distr_gaussian)
    part_emitter_burst(global.ps_above,pe,global.partExplosion,64)
    if charged=1 part_emitter_burst(global.ps_above,pe,global.partStatic,64)
    part_emitter_region(global.ps_above,pe,x-range,x+range,y-range,y+range,ps_shape_ellipse,ps_distr_invgaussian)
    part_emitter_burst(global.ps_above,pe,global.partSmoke,64)
        
    //ps_destroy(global.ps_above)
    
    explode(x,y,z,party,range,1800,0,1)
	if charged explode(x,y,z,party,range,900,4,1)
    
    
    if bean=1 {
	for (var i = 0;i<= 3;i++) {
        var tnt;
        tnt=instance_create_depth(x,y,depth,FlyingTNT)
		
		with(tnt)
		{
			position_init(other.z, other.height)
		}
        tnt.image_speed=1/10
        if (i==0){
			tnt.zspeed = -5
		}else if (i==1){
			tnt.xspeed = 5
		}else if (i==2){
			tnt.zspeed = 5
		}else if (i==3){
			tnt.xspeed = -5
		}
        tnt.height=1
        tnt.charged=charged
        tnt.range=range
        tnt.party=party
    }
	if global.OverwatchSoundOpen{
		audio_play_sound(sndFireInTheHole,1000,0)
	}
	}
	dead = 1
	deathReason = 2;
    instance_destroy()
}
if bean=1 {
    CountDown= min(30,CountDown)
    if ready=0 event_user(0)
	
}
depth=-z

if charged=1 
{
	
    var static;
    static=part_emitter_create(global.ps_above)
    part_emitter_region(global.ps_above,static,x-40,x+40,y-40,y+40,ps_shape_ellipse,ps_distr_linear)
    part_emitter_burst(global.ps_above,static,global.partStatic,3)
    part_emitter_destroy(global.ps_above,static)
}

