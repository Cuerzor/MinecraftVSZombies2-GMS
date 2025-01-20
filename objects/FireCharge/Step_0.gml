event_inherited()



if pausing exit;

firesi+=1
if firesi>31 firesi-=31
if height<=16{
    expld=1
}
with Object 
    if other.party!=party and other.row=row and place_meeting(x,y,other.id){
        expld=1
    }



if expld{
    audio_play_sound(choose(sndExplosion1,sndExplosion2,sndExplosion3,sndExplosion4),10,0)
    var burst;
    burst=part_emitter_create(global.ps_above)
    part_emitter_region(global.ps_above,burst,x-40,x+40,y-40,y+40,ps_shape_ellipse,ps_distr_linear)
    part_emitter_burst(global.ps_above,burst,global.partExplosion,12)
    part_emitter_burst(global.ps_above,burst,global.partSmoke,12)
    part_emitter_destroy(global.ps_above,burst)
    explode(x,y,z,party,range,damage,0,1)
    instance_destroy()
}

