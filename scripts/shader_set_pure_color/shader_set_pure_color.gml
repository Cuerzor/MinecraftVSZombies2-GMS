/// @params color
var handle = shader_get_uniform(shdrPureColor,"PureColor")
shader_set(shdrPureColor)
shader_set_uniform_f(handle,color_get_red(argument0),color_get_green(argument0),color_get_blue(argument0))