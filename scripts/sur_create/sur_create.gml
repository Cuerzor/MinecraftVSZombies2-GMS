/// @param variable
/// @param width
/// @param height

if !surface_exists(argument0){
    return surface_create(argument1,argument2)
}else 
	return argument0;
