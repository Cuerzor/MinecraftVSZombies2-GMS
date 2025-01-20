/// @param substr
/// @param str

var substr = argument0,
	str = argument1,
	result = 0;
	
for(var i = 0; i < string_length(str); i++){
	if string_copy(str,i+1,string_length(substr)) == substr{
		if (i>0){
			if (string_copy(str,i,1))!= "/"{
				result +=1
				i += string_length(substr)-1
			}
		}else{
			result +=1
			i += string_length(substr)-1
		}
	}
}
return result;