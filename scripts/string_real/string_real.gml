/// @param str

var str = argument0,
	newstr = "";
	
for(var i = 0; i < string_length(str); i++){
	if string_char_at(str,i+1) == string_digits(string_char_at(str,i+1)) or string_char_at(str,i+1) == "." or string_char_at(str,i+1) == "-"{
		newstr+=string_char_at(str,i+1)
	}
}
return newstr;