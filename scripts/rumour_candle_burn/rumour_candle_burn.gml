/// @param length
with (RumourCrusher)
{
	var length = min(candle_length,argument0)
	audio_play_sound(sndFlame,10,0)
	var emit = part_emitter_create(part_system);
	part_emitter_region(part_system,emit,80-15,80+15,500-candle_length-15,500-(candle_length - length) +15, ps_shape_rectangle, ps_distr_gaussian)
	part_emitter_burst(part_system, emit, global.partEmber, 30*(length+30)/10 * global.ParticleModifier)
	part_emitter_destroy(part_system, emit)
	candle_length -= length;

}