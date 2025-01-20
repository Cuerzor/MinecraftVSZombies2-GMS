/// @param color
/// @param size
/// @param texture_width
/// @param texture_height

shader_set(shdrOutline)
var size = shader_get_uniform(shdrOutline,"outlineSize"),
	color = shader_get_uniform(shdrOutline,"outlineColor"),
	texSize = shader_get_uniform(shdrOutline,"textureSize");
shader_set_uniform_f(size,argument1)
shader_set_uniform_f(color,color_get_red(argument0)/255,color_get_green(argument0)/255,color_get_blue(argument0)/255)
shader_set_uniform_f(texSize,argument2, argument3)