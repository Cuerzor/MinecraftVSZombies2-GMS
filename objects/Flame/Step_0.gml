event_inherited();

if pausing exit;

var xsc,ysc;
xsc=image_xscale
ysc=image_yscale


position_set(1,0)
row=get_row(z)
depth = -z-6


var Success,i,obj;
Success=0
damage=originalDamage
damageCountDown-=1
if damageCountDown=0{
    damageCountDown=15
    with Object{
        if place_meeting(x,y,other.id) and party!=other.party and row=other.row{
            behurt(other.damage,1,1,0)
            
            Success=1
            var pe;
            pe=part_emitter_create(global.ps_above)
            part_emitter_region(global.ps_above,pe,x,x,other.y,other.y,ps_shape_ellipse,ps_distr_linear)
            part_emitter_burst(global.ps_above,pe,global.partFire,1)
            part_emitter_destroy(global.ps_above,pe)
        }
    }
    
    if Success audio_play_sound(sndFire,10,0)
}

if !flameout{
    scale+=0.3
    scale=min(scale,1)
    image_xscale = scale *facing
    image_yscale = scale
}else{
    scale-=0.3
    image_xscale = scale *facing
    image_yscale = scale
    if scale<=0 instance_destroy()
}
if !instance_exists(totem){
    instance_destroy()
}else if totem.party!=party or totem.unable instance_destroy()

