event_inherited()

with coffinLid 
    depth = other.depth - 1;
	
pausable = 1
if LevelMain.choosing pausable = 0;
    
if LevelMain.pausing or LevelMain.death and pausable exit;


image_index = ((maxHP - HP) div (maxHP * 0.2))
    
    
    
    roomPlace=collision_point(x,y-32,Room,0,1)
    if !dead and instance_exists(roomPlace) roomPlace.weaponType=-1
    if dead and once0 and instance_exists(roomPlace){
        roomPlace.weaponType=0
        once0=0
    }
    
    if rising=1{
        var DirtE;
        DirtE=part_emitter_create(partSystem)
        part_emitter_region(partSystem,DirtE,x-28,x+28,ground-5,ground-5,ps_shape_rectangle,ps_distr_linear)
        part_type_life(global.partDirt,15,15)
        part_type_speed(global.partDirt,2.5,2.5,0,0)
        part_emitter_burst(partSystem,DirtE,global.partDirt,4)
        part_emitter_destroy(partSystem,DirtE)
    }


if dead {
    var stone;
        stone=part_emitter_create(partSystem)
        part_emitter_region(partSystem,stone,x-sprite_width/2,x+sprite_width/2,y,y-sprite_height,ps_shape_rectangle,ps_distr_linear)
        part_type_color1(global.partCrack,c_dkgray)
        part_emitter_burst(partSystem,stone,global.partCrack,100)
        part_emitter_destroy(partSystem,stone)
        weapon_play_sound(1,1)
        instance_destroy()
}
shadow_x=x

if rising=1 and height<0{
    height = lerp(-109,0, ease_out(risingtime / 30))
    risingtime += 1
}
if height >= 0 rising=0



if instance_exists(coffinLid){
        if !dead and coffinLid.mode=1{
            coffinLid.x=x
            coffinLid.y=y
        }
    }
with coffinLid{
    height = other.height
	position_update(0)
}