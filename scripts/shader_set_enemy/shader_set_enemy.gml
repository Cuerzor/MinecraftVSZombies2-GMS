/// @params red_alpha
/// @params green_alpha
/// @params blue_alpha
/// @params magenta_alpha
var handle1 = shader_get_uniform(shdrEnemy,"RedAlpha"),
	handle2 = shader_get_uniform(shdrEnemy,"GreenAlpha"),
	handle3 = shader_get_uniform(shdrEnemy,"BlueAlpha"),
	handle4 = shader_get_uniform(shdrEnemy,"MagentaAlpha");
	
shader_set(shdrEnemy);
shader_set_uniform_f(handle1,argument0);
shader_set_uniform_f(handle2,argument1);
shader_set_uniform_f(handle3,argument2);
shader_set_uniform_f(handle4,argument3);