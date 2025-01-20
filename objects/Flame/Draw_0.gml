event_inherited();
var dxsc,dysc;

if !pausing {

dxsc=random_range(0.9,1)*image_xscale
dysc=random_range(0.9,1)*image_yscale
flamePS=ps_create(flamePS,depth)
var pe;
pe=part_emitter_create(flamePS)
part_emitter_region(flamePS,pe,x,x+200*dxsc,y-5*dysc,y-5*dysc,ps_shape_ellipse,ps_distr_linear)

part_type_life(global.partDotGravity,10,10)
part_type_color1(global.partDotGravity,c_orange)
part_emitter_burst(flamePS,pe,global.partDotGravity,1)
part_type_color1(global.partDotGravity,c_white)
part_type_life(global.partDotGravity,30,30)

part_type_life(global.partDot,15,15)
part_type_color1(global.partDot,c_orange)
part_type_direction(global.partDot,90,90,0,0)
part_type_speed(global.partDot,2,2,0,0)
part_emitter_burst(flamePS,pe,global.partDot,1)
part_type_direction(global.partDot,0,0,0,0)
part_type_speed(global.partDot,0,0,0,0)
part_type_color1(global.partDot,c_white)
part_type_life(global.partDot,30,30)

part_emitter_burst(flamePS,pe,global.partSmoke,1)

part_emitter_destroy(flamePS,pe)
}else {
    dysc=1
    dxsc=1
}


draw_sprite_ext(sprite_index,-1,x,y,dxsc,dysc,image_angle,image_blend,image_alpha)




