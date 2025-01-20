/// @param card
/// @param destroy_script
/// @param script_argument
with (RumourCrusher)
{
	audio_play_sound(sndRumourCardUpdate,10,0)
	var type = argument0;
	have_card[type] = true;
	card_x[type] = 400-72; 
	card_y[type] = 600; 
	card_perspective[type] = 0; 
	card_xangle[type] = 0; 
	card_original_x[type] = card_x[type]; 
	card_original_y[type] = card_y[type]; 
	card_original_perspective[type] = 0; 
	card_original_xangle[type] = 0; 
	card_action[type] = 1;
	action_frame[type] = 0;
	obtained_card = type;
	tips_text = strNewCardObtained;
	
	if (researching or showing_details)
	{
		with (RumourCrusherDetails)
		{
			card_obtaining = true;
		}
		with (instance_create_depth(800, 300-108, -823, UpdatingRumourCard))
		{
			updating_card = argument0;
			obtained = true;
			delegate = argument1;
			delegate_argument = argument2;
		}
	}
	else
	{
		card_obtain_fuction = argument1;
		card_obtain_fuction_argument = argument2;
	}
}