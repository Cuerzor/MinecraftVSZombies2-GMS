event_inherited()

if instance_exists(owner) {
	depth=owner.depth+1
	if (owner.mode == 0) {
		deathReason = 2
	}
}

if (HP> maxHP*2/3) image_index = 0
if (HP<=maxHP*2/3 and HP>maxHP/3) image_index = 1
if (HP<=maxHP/3) image_index = 2

if pausing exit;

NoGravity = hold;

if (mode != 0 ) 
{
	if (x >1084)
		instance_destroy()
	

	if dead {
	    if deathReason = 1{
	        var stone;
	        stone=part_emitter_create(partSystem)
	        part_emitter_region(partSystem,stone,x-sprite_width/2,x+sprite_width/2,y,y-sprite_height,ps_shape_rectangle,ps_distr_linear)
	        part_type_color1(global.partCrack,make_color_rgb(106,76,56));
	        part_emitter_burst(partSystem,stone,global.partCrack,50 * global.ParticleModifier)
	        part_emitter_destroy(partSystem,stone)
	        weapon_play_sound(1,3)
	        instance_destroy()
	    }if deathReason = 2{
	        instance_destroy()
	    }
	}

	if (!dead)
	{
		var revive = false;
		if instance_exists(owner) {
			charmed = owner.charmed
			controller = owner.controller
			mind_clearable = owner.mind_clearable
			charmer_party = owner.charmer_party
		    if owner.dead 
			{
				revive = true;
			}
		}
		else 
		{
			revive = true;
		}
		if (revive)
		{
			event_user(0);
		}
	}
}

