/// @params is_command
/// @params white_alpha
/// @params magenta_alpha
/// @params black_alpha
var handle1 = shader_get_uniform(shdrWeapon,"Command"),
	handle2 = shader_get_uniform(shdrWeapon,"WhiteAlpha"),
	handle3 = shader_get_uniform(shdrWeapon,"MagentaAlpha"),
	handle4 = shader_get_uniform(shdrWeapon,"BlackAlpha");
shader_set(shdrWeapon);
shader_set_uniform_f(handle1,argument0);
shader_set_uniform_f(handle2,argument1);
shader_set_uniform_f(handle3,argument2);
shader_set_uniform_f(handle4,argument3);