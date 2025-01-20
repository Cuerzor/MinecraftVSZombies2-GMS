/// @param character
/// @param image_index
with Character{
	if (sprite_get_number(chr_sprite[argument0])<argument1)
		show_error("Character " + string(argument0) + " has not enough images.",0)
    chr_image[argument0] = argument1
}
