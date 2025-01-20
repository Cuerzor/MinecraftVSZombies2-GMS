event_inherited()
    if instance_exists(owner) {
        depth=owner.depth-1
		if (owner.mode == 0) {
			deathReason = 2
		}
    }


if pausing  exit;

image_index = ((maxHP - HP) div (maxHP / 4))

if dead {
    if deathReason = 1{
        var stone;
        stone=part_emitter_create(partSystem)
        part_emitter_region(partSystem,stone,x-sprite_width/2,x+sprite_width/2,y,y-sprite_height,ps_shape_rectangle,ps_distr_linear)
        part_type_color1(global.partCrack,make_color_rgb(188,224,44));
        part_emitter_burst(partSystem,stone,global.partCrack,100 - global.ParticleModifier)
        part_emitter_destroy(partSystem,stone)
        weapon_play_sound(3,3)
        instance_destroy()
    }if deathReason = 2{
        instance_destroy()
    }
}


if instance_exists(owner) {
    //x=owner.x-10*owner.image_xscale
    z=owner.z
	height = owner.height
	charmed = owner.charmed
	controller = owner.controller
	mind_clearable = owner.mind_clearable
	charmer_party = owner.charmer_party
    if owner.dead 
	{
		dead = 1
	}
}else dead = 1

NoShadow = true;