/// @param expand_size
/// @param sprite_width
/// @param sprite_height
/// @param sprite_center_x
/// @param sprite_center_y
shader_set(shdrExpand);
var handle = shader_get_uniform(shdrExpand,"expand"),
	handle2 = shader_get_uniform(shdrExpand,"sprite_Size"),
	handle3 = shader_get_uniform(shdrExpand,"sprite_Center");
shader_set_uniform_f(handle, argument0);
shader_set_uniform_f(handle2, argument1, argument2);
shader_set_uniform_f(handle3, argument3, argument4);