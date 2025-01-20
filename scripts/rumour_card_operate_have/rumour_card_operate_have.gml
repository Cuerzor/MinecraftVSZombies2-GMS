/// @param action
with (RumourCrusher)
{
	for (var i = 0;i < card_max_number;i++)
	{
		if (have_card[i])
		{
			rumour_card_operate(i,argument0);
		}
	}
}