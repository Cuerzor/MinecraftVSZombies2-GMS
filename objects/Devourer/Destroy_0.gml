/// @description Insert description here
// You can write your code in this editor
event_inherited()
if (audio_exists(saw_sound))
{
	audio_destroy_fall(saw_sound,0,30)
}
if (audio_exists(ghost_sound))
{
	audio_stop_sound(ghost_sound)
}