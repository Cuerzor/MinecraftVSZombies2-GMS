/// @param item
/// @param hpos
/// @param vpos
with (Character)
{
	is_showing_item = true;
	item_showing = argument0;
	item_hpos = argument1;
	item_vpos = argument2;
	item_scale = 0;
	audio_play_sound(sndShowCharacterItem, 10, 0);
}