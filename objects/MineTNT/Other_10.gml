audio_play_sound(sndMineExplosion,10,0)
instance_create_depth(x,y,depth+2,ExplodedDirt)
explode(x,y,z,party,40,1800,0,2)
var DirtE;
DirtE=part_emitter_create(partSystem)
    
part_emitter_region(partSystem,DirtE,x-28,x+28,y+28,y+28,ps_shape_rectangle,ps_distr_linear)
part_type_life(global.partDirt,30,30)
part_type_speed(global.partDirt,5,10,0,0)
part_emitter_burst(partSystem,DirtE,global.partDirt,64)

part_emitter_destroy(partSystem,DirtE)
instance_create_depth(x,y,depth-1,SpudowImage)
deathReason = 2
Camera.shake= 15
dead = 1
instance_destroy()
