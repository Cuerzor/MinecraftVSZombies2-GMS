/// @params red
/// @params green
/// @params blue
/// @params alpha
var handle = shader_get_uniform(shdrBrighten,"Color")
shader_set(shdrBrighten)
shader_set_uniform_f(handle,argument0/255,argument1/255,argument2/255,argument3)