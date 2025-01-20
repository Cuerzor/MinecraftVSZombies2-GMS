event_inherited();
if pausing exit;

position_set(1,-32)
row=get_row(z)
depth=-z
height+=10
height-=h/3
h+=1

shinning_timer +=1
shinning_timer = shinning_timer mod 20

walp = (sin(degtorad(shinning_timer*18-90)))/2+0.5

    
if height<0 {
        audio_play_sound(choose(sndExplosion1,sndExplosion2,sndExplosion3,sndExplosion4),10,0)
        var pe;
		pe=part_emitter_create(global.ps_above)
        part_emitter_region(global.ps_above,pe,x-range,x+range,y-range,y+range,ps_shape_ellipse,ps_distr_gaussian)
        part_emitter_burst(global.ps_above,pe,global.partExplosion,64)
        part_emitter_region(global.ps_above,pe,x-range,x+range,y-range,y+range,ps_shape_ellipse,ps_distr_invgaussian)
        part_emitter_burst(global.ps_above,pe,global.partSmoke,64)
        explode(x,y,z,party,range,1800,0,1)
		if charged explode(x,y,z,party,range,900,4,1)
        instance_destroy()
    }


if charged=1 {
    var static;
    static=part_emitter_create(global.ps_above)
    part_emitter_region(global.ps_above,static,x-range,x+range,y-range,y+range,ps_shape_ellipse,ps_distr_linear)
    part_emitter_burst(global.ps_above,static,global.partStatic,64)
    part_emitter_destroy(global.ps_above,static)
}


