PartSurface=sur_create(PartSurface,34,34)
hoffset = -sprite_height/2
event_inherited()
if pausing exit;

image_angle-=4*xspeed



if aboveWater {
    if height<=-sprite_height {
        instance_destroy()
        audio_play_sound(sndSplash,10,0)
        var ps,water;
        ps=part_system_create()
        part_system_depth(ps,depth)
        water=part_emitter_create(ps)
        part_emitter_region(ps,water,other.x,other.x,other.ground,other.ground,ps_shape_ellipse,ps_distr_linear)
        part_type_life(global.partDotOutlineGravity,15,15)
        part_type_gravity(global.partDotOutlineGravity,0.5,270)
        part_type_speed(global.partDotOutlineGravity,1*image_xscale,5*image_xscale,0,0)
        part_type_color1(global.partDotOutlineGravity,c_aqua)
        part_type_direction(global.partDotOutlineGravity,60,120,0,5)
        part_emitter_burst(ps,water,global.partDotOutlineGravity,15*image_xscale)
        part_emitter_destroy(ps,water)
        ps_destroy(ps)
    }
    
}
if height<=0{
if get_eheight(x+1,z)>get_eheight(x,z){
    xspeed-=get_eheight(x+1,z)-get_eheight(x,z)
}
else if get_eheight(x-1,z)>get_eheight(x,z){
    xspeed+=get_eheight(x-1,z)-get_eheight(x,z)
}
}


