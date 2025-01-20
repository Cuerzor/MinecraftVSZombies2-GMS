if !pausing {
	basic_xscale += 1/10
	basic_yscale += 1/10
	basic_xscale = min(basic_xscale,1)
	basic_yscale = min(basic_yscale,1)
}

event_inherited()

if x >1084 instance_destroy()

if pausing exit;

if (HP> maxHP*2/3) image_index = 0
if (HP<=maxHP*2/3 and HP>maxHP/3) image_index = 1
if (HP<=maxHP/3) image_index = 2


shadow_xscale = image_xscale
shadow_yscale = image_yscale

if fallSpeed!=0{
	var stone;
    stone=part_emitter_create(partSystem)
    part_emitter_region(partSystem,stone,x-sprite_width/2,x+sprite_width/2,y,y-sprite_height,ps_shape_rectangle,ps_distr_linear)
    part_type_color1(global.partCrack,make_color_rgb(70,53,41))
    part_emitter_burst(partSystem,stone,global.partCrack,sqrt(abs(image_xscale*image_yscale))*30 * global.ParticleModifier)
    part_emitter_destroy(partSystem,stone)
}

if(dead){
    if(deathReason=1){
		var stone;
        stone=part_emitter_create(partSystem)
        part_emitter_region(partSystem,stone,x-sprite_width/2,x+sprite_width/2,y,y-sprite_height,ps_shape_rectangle,ps_distr_linear)
        part_type_color1(global.partCrack,make_color_rgb(70,53,41))
        part_emitter_burst(partSystem,stone,global.partCrack,100)
        part_emitter_destroy(partSystem,stone)
        instance_destroy()
    }
}