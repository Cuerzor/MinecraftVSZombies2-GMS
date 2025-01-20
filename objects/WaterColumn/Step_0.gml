event_inherited();

if pausing {
	audio_stop_sound(water_sound)
	exit;
}
if !audio_is_playing(water_sound) 
	water_sound = audio_play_sound(sndWaterGun,10,1)
partSystem = ps_create(partSystem,depth-0.01)

position += 13
position = position mod 64


position_set(0,0)
depth = -z
row = get_row(z)

var pe_water;
pe_water=part_emitter_create(partSystem)
part_emitter_region(partSystem,pe_water,x-32,x+32,y-length-20,y-length+20,ps_shape_ellipse,ps_distr_gaussian)
part_type_color1(global.partDotGravity,c_white)
part_type_direction(global.partDotGravity,0,360,0,0)
part_type_speed(global.partDotGravity,3,9,0,0)
part_type_life(global.partDotGravity,10,15)
part_emitter_burst(partSystem,pe_water,global.partDotGravity,20*ParticleModifier)
part_type_direction(global.partDotGravity,0,0,0,0)
part_type_speed(global.partDotGravity,0,0,0,0)
part_emitter_destroy(partSystem,pe_water)
part_type_life(global.partDotGravity,30,30)

with Weapon {
    if party != other.party and x<other.x+32 and x>=other.x-32 and row = other.row and Theight<=other.Theight+other.length
        HP = 0
}
if Wakasagihime.column != id or Wakasagihime.HP <= 0 or short{
    expand_speed -=2
    if length < 0 instance_destroy()
}length+=expand_speed


