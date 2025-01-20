/// @description Insert description here
// You can write your code in this editor
if (type == 0)
{
	if audio_sound_get_track_position(audio)>=audio_sound_length(audio)-1/game_get_speed(gamespeed_fps) or audio_sound_get_track_position(audio)<=1/game_get_speed(gamespeed_fps) {
	    audio_stop_sound(audio)
	    instance_destroy()
	}
}
if (type == 1)
{
	audio_sound_pitch(audio,audio_sound_get_pitch(audio) - pitch_fall_speed)
	audio_sound_gain(audio,0,time/30*1000)
	if audio_sound_get_gain(audio)<=0{
	    audio_stop_sound(audio)
	    instance_destroy()
	}
}