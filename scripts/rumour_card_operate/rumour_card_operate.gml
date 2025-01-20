/// @param card
/// @param action
with (RumourCrusher)
{
	var i = argument0;
	if (argument1 == 1 or argument1 == 2)
		audio_play_sound(sndCard,10,0);
	card_action[i] = argument1;
	action_frame[i] = 0;
	card_original_x[i] = card_x[i];
	card_original_y[i] = card_y[i];
	card_original_perspective[i] = card_perspective[i];
	card_original_xangle[i] = card_xangle[i];
	if (argument1 == 2 and obtained_card == i) 
		obtained_card = noone;
}