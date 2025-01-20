event_inherited()

if stopped exit;

attack_confirm()

shoot_timer = alarm_go(shoot_timer);
if (alarm_triggered(shoot_timer))
{
	var max_number = 16,note_number = 0;

	with (Note)
	{
		if (owner == other.id)
			note_number ++;
	}


	if(attacking=1) and !unable and note_number < max_number{
	    var arrow,pitch = choose(random_range(1,3), 1/random_range(1,3));
	    arrow=instance_create_depth(x+10*image_xscale,y,0,Note)
	    arrow.xspeed=10*image_xscale
	    arrow.row=row
	    arrow.basic_damage=5
		arrow.damage=5
	    arrow.able=1
	    arrow.owner=id
    
	    arrow.height=(32+irandom(8)-4)*image_yscale+height
	    arrow.z=z
	    arrow.ground=ground
    
	    arrow.party=party
	    arrow.basic_xscale=image_xscale
	    arrow.basic_yscale=image_yscale
	    audio_sound_pitch(audio_play_sound(sndHarp,10,0),pitch);
		arrow.attacked_obj = id;
		var hue;
		if (pitch >= 1)
		{
			hue = 127 + (pitch - 1)/2 * 128
		}
		else
		{
			hue = 127 - (1/pitch - 1)/2 * 127
		}
		arrow. image_blend = make_color_hsv(hue,255,255);
		basic_xscale = 1.1;
		basic_yscale = 1.1;
	}
	shoot_timer = 42;
}

if (basic_xscale > 1)
{
	basic_xscale -= 0.02
}
if (basic_yscale > 1)
{
	basic_yscale -= 0.02
}
basic_xscale = max(1,basic_xscale);
basic_yscale = max(1,basic_yscale);

if (bean == 1)
{
	bean = 0;
	var exploded = 0, explosion_range = 120;
	with (Bullet)
	{
		if (party == other.party)
		{
			explode(x,y,z,party,explosion_range,damage * 5, 0, 1)
			exploded = 1;
			var pe;
			pe=part_emitter_create(global.ps_above)
			part_emitter_region(global.ps_above,pe,x-explosion_range,x+explosion_range,y-explosion_range,y+explosion_range,ps_shape_ellipse,ps_distr_gaussian)
			part_emitter_burst(global.ps_above,pe,global.partExplosion,64)
		}
	}
	if (exploded == false)
	{
		explode(x,y,z,party,explosion_range,300, 0, 1)
		var pe;
		pe=part_emitter_create(global.ps_above)
		part_emitter_region(global.ps_above,pe,x-explosion_range,x+explosion_range,y-explosion_range,y+explosion_range,ps_shape_ellipse,ps_distr_gaussian)
		part_emitter_burst(global.ps_above,pe,global.partExplosion,64)
	}
	audio_play_sound(choose(sndExplosion1,sndExplosion2,sndExplosion3,sndExplosion4),10,0)
}