/// @param str
/// @param len

var str = argument0;
while (string_length(str) < argument1)
{
	str = "0" + str;
}
return str;