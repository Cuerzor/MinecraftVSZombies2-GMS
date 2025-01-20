/// @param open
/// @param speed
var open,spd;
open = 1;
spd = 1/3;
if (argument_count > 0)
{
	open = argument[0];
}
if (argument_count > 1)
{
	spd = argument[1];
}

with (Character)
{
	text_length = 0;
	if (open == 1)
	{
		text_gradual = 1;
		text_gradual_speed = spd;
	}
	else
	{
		text_gradual = 0;
		text_gradual_speed = 0;
	}
}