event_inherited()

if pausing exit;
if type=1{
    if flying=1{
        if y<=camera_get_view_y(view_camera)-400 flying=0
        height+=30
        image_angle=90
        
    }
    if flying=0{
        z=targetg
        x=target
        height-=30
        image_angle=270
        if height<=48{
            explodable=1
        }
    }
    
}

if explodable{
    audio_play_sound(choose(sndExplosion1,sndExplosion2,sndExplosion3,sndExplosion4),10,0)
    var burst,exp_x,exp_y;
    exp_x=x+lengthdir_x(48,image_angle)
    exp_y=y+lengthdir_y(48,image_angle)
    burst=part_emitter_create(global.ps_above)
    part_emitter_region(global.ps_above,burst,exp_x-range,exp_x+range,exp_y-range,exp_y+range,ps_shape_ellipse,ps_distr_linear)
    part_emitter_burst(global.ps_above,burst,global.partExplosion,48)
    part_emitter_burst(global.ps_above,burst,global.partSmoke,48)
    part_emitter_destroy(global.ps_above,burst)
    explode(exp_x,exp_y,z,party,range,damage,0,1)
    //with image instance_destroy()
    instance_destroy()
}


shadow_y=ground
shadow_xscale=(400-height)/400
shadow_yscale=(400-height)/400
if height>400 {
shadow_xscale=0
shadow_yscale=0
}

var Smk;
Smk=part_emitter_create(partSystem)
part_emitter_region(partSystem,Smk,x-5,x-5,y,y,ps_shape_ellipse,ps_distr_linear)
part_emitter_burst(partSystem,Smk,global.partSmoke,1)
part_emitter_destroy(partSystem,Smk)

