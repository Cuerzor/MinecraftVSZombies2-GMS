with (Character)
{
	if (is_showing_item == true)
	{
		audio_play_sound(sndStopShowingCharacterItem, 10, 0);
	}
	is_showing_item = false;
}