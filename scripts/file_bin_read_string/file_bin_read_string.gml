/// @params file
/// @params length
var file = argument0,
	length = argument1,
	val = 0,
	str = "";
for (var i = 1;i <= length; i++)
{
	val = 0;
	for (var j = 0; j <= 1; j++)
	{
		val += file_bin_read_byte(file) << (j*8);
	}
	str += chr(val);
}
return str;