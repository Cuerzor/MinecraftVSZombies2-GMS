/// @param file
/// @param length
var file = argument0,
	length = argument1,
	val = 0,
for (var i = 0; i < length; i++)
{
	val += file_bin_read_byte(file) << (i*8)
}
return val;