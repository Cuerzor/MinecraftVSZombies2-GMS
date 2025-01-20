

var xsc,ysc,imga,imgb,walp;
xsc=image_xscale
ysc=image_yscale
imga=image_angle
imgb=image_blend
white_alpha = choosing_white_alpha + private_white_alpha
choosing_white_alpha =0
walp = image_alpha*white_alpha

//if object_index=Furnace 

//surface = sur_create(surface,sprite_width/image_xscale,sprite_height/image_yscale)


if instance_exists(protector){
	with protector{
		event_user(1)
	}
}


draw_weapon(walp,magenta_alpha)

if !cursed {

	if  unable{
		if sleeping {
	        draw_sprite(sprSleeping,0,x,y)
	    }else if shorted {
	        var static;
	        static=part_emitter_create(partSystem)
	        part_emitter_region(partSystem,static,x-40*xsc,x+40*xsc,y-40*ysc,y+40*ysc,ps_shape_ellipse,ps_distr_linear)
	        part_emitter_burst(partSystem,static,global.partStatic,1)
	        part_emitter_destroy(partSystem,static)
	        draw_sprite(sprShortCircuit,0,x,y)
	    }else if watered {
	        draw_sprite(sprWatered,0,x,y)
	    }else if invalid {
	        draw_sprite(sprNightUse,0,x,y)
	    }
	}

}
with (curse_bound)
{
	if surface_exists(bound_sur){
		var ox,oy;
		ox = 120
		oy = 120
		shader_set_outline(c_black, 1, surface_get_width(bound_sur), surface_get_height(bound_sur));
		draw_surface(bound_sur,x-ox,y-oy)
		shader_reset()
	}
}

/*
if instance_exists(protector){
	with protector{
		if other.depth<=depth{
			event_user(0)
		}
	}
}

