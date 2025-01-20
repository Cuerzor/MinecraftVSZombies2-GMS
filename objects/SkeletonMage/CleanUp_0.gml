/// @description Insert description here
// You can write your code in this editor
if (surface_exists(part_surface))
{
	surface_free(part_surface);
}
if (audio_exists(rise_sound))
{
	audio_stop_sound(rise_sound);
}