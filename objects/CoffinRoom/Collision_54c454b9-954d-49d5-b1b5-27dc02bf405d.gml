if row=other.row and object_index=CoffinRoom and HP>0 and party == other.party{
var z;
z=instance_create_depth(x-16,y+8,depth,Gargoyle)
z.row=row
z.mode=1
z.type=7
z.party=party
var stone;
stone=part_emitter_create(partSystem)
part_emitter_region(partSystem,stone,x-sprite_width/2,x+sprite_width/2,y,y-sprite_height,ps_shape_rectangle,ps_distr_linear)
part_type_color1(global.partCrack,c_dkgray)
part_emitter_burst(partSystem,stone,global.partCrack,100)
part_emitter_destroy(partSystem,stone)
audio_play_sound(sndLightningAttack,10,0)
instance_destroy()
with coffinLid instance_destroy()
}

