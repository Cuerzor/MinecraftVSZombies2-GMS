/// @params file
/// @params int
/// @params length
var file = argument0,
	value = argument1,
	length = argument2;
for (var i = 0; i < length; i++)
{
	file_bin_write_byte(file,value >> (i*8))
}