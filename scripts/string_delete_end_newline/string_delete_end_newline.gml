/// @param str
var explaination = argument0,
	char = string_char_at(explaination,string_length(explaination));
while (char == "\n")	
{
	explaination = string_delete(explaination,string_length(explaination),1);
	char = string_char_at(explaination,string_length(explaination));
}
return explaination;