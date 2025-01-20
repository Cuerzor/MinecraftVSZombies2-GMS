if instance_exists(roomPlace) roomPlace.weaponType=0
if deathReason=1{
    weapon_crack(object_index,1,64,command)
        //if sound == 3 play_sound(3,1)
    if object_index == Magichest 
	{
		if swallowing=0 weapon_play_sound(sound,3)
	}
    else if object_index == VortexHopper 
	{
		if !spinning weapon_play_sound(sound,3)
	}
	else if object_index == GunpowderBarrel
	{
		weapon_play_sound(sound,3)
		
		var explode_range = 120,
			explode_damage = 300;
			
		if (LevelMain.difficulty == game_difficulty.Easy)
		{
			explode_damage = 150;
		}

		explode(x,y,z, 2, explode_range, explode_damage, DamageType.Normal, 1);
		
		audio_play_sound(choose(sndExplosion1,sndExplosion2,sndExplosion3,sndExplosion4),10,0)
	
		var pe;
	    pe=part_emitter_create(global.ps_above)
	    part_emitter_region(global.ps_above,pe,x-explode_range,x+explode_range,y-explode_range,y+explode_range,ps_shape_ellipse,ps_distr_gaussian)
	    part_emitter_burst(global.ps_above,pe,global.partExplosion,explode_range / 2 * global.ParticleModifier)
	    part_emitter_region(global.ps_above,pe,x-explode_range,x+explode_range,y-explode_range,y+explode_range,ps_shape_ellipse,ps_distr_invgaussian)
	    part_emitter_burst(global.ps_above,pe,global.partSmoke,explode_range / 2 * global.ParticleModifier)
	}
	else
	{
		weapon_play_sound(sound,3)
	}
}
if instance_exists(curse_bound) with curse_bound instance_destroy()


