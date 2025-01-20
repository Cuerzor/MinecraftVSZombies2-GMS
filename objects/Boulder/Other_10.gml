/// @description Insert description here
// You can write your code in this editor
repeat(3){
	var a;
    a = instance_create_depth(x+random(sprite_width)-sprite_width/2,y+random(sprite_height)-sprite_height/2,0,Cobble)
    a.yspeed = random(10)
    a.zspeed = random(3)-1.5
    a.xspeed = random_range(-18,18)
    a.damage=10
    a.row=row
    a.owner=owner
    
    a.z=z
    a.ground=ground
    a.height=ground-a.y
        
    a.party=party
}
audio_play_sound(choose(sndStone1,sndStone2,sndStone3,sndStone4),10,0)
instance_destroy()

var pe;
pe=part_emitter_create(other.partSystem)
part_emitter_region(other.partSystem,pe,other.x+10,other.x+10,y-10,y+10,ps_shape_ellipse,ps_distr_gaussian)
part_type_color_rgb(global.partDot,255,255,127,127,127,127)
part_type_life(global.partDot,5,5)
part_type_direction(global.partDot,0,360,0,0)
part_type_speed(global.partDot,1,5,0,0)
part_emitter_burst(partSystem,pe,global.partDot,30*ParticleModifier)
part_type_color1(global.partDot,c_white)
part_type_life(global.partDot,30,30)
part_type_direction(global.partDot,0,0,0,0)
part_type_speed(global.partDot,0,0,0,0)
audio_play_sound(sndBash,10,0)