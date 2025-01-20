/// @param layer

var color_layer = argument0;
	
with (ColorScreen)
{
	color[color_layer] = c_white;
	alpha[color_layer] = 0;
	alpha_speed[color_layer] = 0;
	constant[color_layer] = false;
	time[color_layer] = 0;
}