event_inherited()
position_update(-32)
if pausing exit;

if (!instance_exists(obj))
{
	instance_destroy()
}
else
{
	if (obj.object_index == HellFire)
	{
		instance_destroy();
	}else
	{
		obj.curse_bound = id;
	}
}

if (winding_height<=20){
	winding_length+=40
	if winding_length>240{
		winding_height+=winding_length div 240
		winding_length= winding_length mod 240
	}
}


if oblique_length[0]<240 oblique_length[0] += 20
if oblique_length[1]<240 oblique_length[1] += 20
if dead {
    var hurt;
    hurt=part_emitter_create(partSystem)
    part_emitter_region(partSystem,hurt,x-20,x+20,y-20,y+20,ps_shape_ellipse,ps_distr_linear)
    
    part_type_color_rgb(global.partCrack,196,196,189,189,123,123)
    part_emitter_burst(partSystem,hurt,global.partCrack,32)
    
    part_emitter_destroy(partSystem,hurt)
    audio_play_sound(choose(sndGrass1,sndGrass2,sndGrass3),10,0)
    instance_destroy()
}


if dead mask_index=sprEmpty