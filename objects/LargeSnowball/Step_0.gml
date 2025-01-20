PartSurface=sur_create(PartSurface,34,34)

if !pausing{
	image_angle-=5

	image_yscale+=0.1
	image_xscale+=0.1
	damage=(image_xscale-1)*5

	shadow_yscale+=0.05
	shadow_xscale+=0.05
	hoffset = -sprite_height/2
}

event_inherited()
if pausing exit;

if aboveWater {
    if height<=-sprite_height {
        instance_destroy()
        if image_xscale>3 audio_play_sound(sndSplashBig,10,0) else audio_play_sound(sndSplash,10,0)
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
    damage=power(image_xscale,4)
    
}

surface_set_target(PartSurface)
draw_clear_alpha(c_black,0)
draw_sprite_ext(sprite_index,image_index,
17,17,1,1//x+xspeed,y-zspeed,image_xscale,image_yscale
,image_angle,image_blend,image_alpha)
surface_reset_target()

