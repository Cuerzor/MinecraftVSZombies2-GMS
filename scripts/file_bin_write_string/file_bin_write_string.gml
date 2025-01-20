/// @param file
/// @param string
/// @param length
var file = argument0,
	str = argument1,
	length = argument2;
for (var i = 1;i <= length; i++)
{
	var int = ord(string_char_at(str,i));
	for (var j = 0; j <= 1; j++)
	{
		file_bin_write_byte(file,int >> (j*8))
	}
}