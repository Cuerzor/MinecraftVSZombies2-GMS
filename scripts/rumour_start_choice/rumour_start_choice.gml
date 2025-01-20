/// @param choice_type

with (RumourCrusher)
{
	current_choice = argument0;
	choice_alpha = 0;
	choice_overlay = 0;
	choosing_choice = true;
	switch (argument0)
	{
		case RumourChoiceType.WitnessOfConflict:
			choice_count = 3;
			break;
	}
}