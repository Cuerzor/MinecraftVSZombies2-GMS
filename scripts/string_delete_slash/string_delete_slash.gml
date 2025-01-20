/// @param str

var str = argument0;

str = string_replace(str,"//","/")
str = string_replace(str,"/{","{")
str = string_replace(str,"/}","}")
str = string_replace(str,"/,",",")

return str;