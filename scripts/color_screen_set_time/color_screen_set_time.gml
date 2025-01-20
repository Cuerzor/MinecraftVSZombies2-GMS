/// @param layer
/// @param constant
/// @param time

with (ColorScreen)
{
	var color_layer = argument0,
		no_time = argument1,
		total_time = argument2;

	constant[color_layer] = no_time;
	time[color_layer] = total_time;
}