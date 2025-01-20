/// @param audio
/// @param pitch
/// @param time

with (instance_create_depth(0,0,0,AudioStopper))
{
	audio = argument0;
	type = 1;
	time = argument2;
	pitch_fall_speed = (audio_sound_get_pitch(audio) - argument1) / time;
	return id;
}