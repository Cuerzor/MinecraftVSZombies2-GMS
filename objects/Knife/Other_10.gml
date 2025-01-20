/// @description Insert description here
// You can write your code in this editor
if energized{
	audio_play_sound(sndDischarge,10,0)
	with Object{
        if party!=other.party and other.row=row and isblown(other.x,other.y,other.z,other.party,30){
            behurt(20,1,4,0)
        }
    }
	var emitter=part_emitter_create(partSystem);
	part_emitter_region(partSystem,emitter,x-30,x+30,y-30,y+30,ps_shape_ellipse,ps_distr_gaussian)
	part_emitter_burst(partSystem,emitter,global.partStatic,30)
	part_emitter_destroy(partSystem,emitter)
}