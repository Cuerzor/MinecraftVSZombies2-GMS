/// @param card
/// @param state
/// @param destory_script
/// @param script_argument
Character.showBubble = false;
RumourCrusher.tips_text = strCardUpdated;
if (RumourCrusher.card_state[argument0] == argument1)
{
	Character.showBubble = true;
	if (script_exists(argument2))
	{
		script_execute(argument2, argument3);
	}
	return -4;
}

audio_play_sound(sndRumourCardUpdate, 10, 0);
if (RumourCrusher.researching or RumourCrusher.showing_details)
{
	with (RumourCrusherDetails)
	{
		card_updating = true;
	}
	with (instance_create_depth(800, 300-108, -823, UpdatingRumourCard))
	{
		updating_card = argument0;
		update_from = RumourCrusher.card_state[updating_card];
		update_to = argument1;
		RumourCrusher.card_state[updating_card] = update_to;
		delegate = argument2;
		delegate_argument = argument3;
	}
}
else
{
	with (RumourCrusher)
	{
		var type = argument0;
		card_action[type] = RumourCardAction.Update;
		action_frame[type] = 0;
		obtained_card = type;
		card_updating = true;
		card_update_to = argument1;
		card_update_fuction = argument2;
		card_update_fuction_argument = argument3;
		
	}
}