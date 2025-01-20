/// @param str

var str = argument0,
	content = string_copy(str,3,string_length(str)-3),
	remain = content,
	length_string = "",
	length_remain = "",
	var_string = "",
	array,
	length = 0;


var height = string_count_except_slash("},",content);

for (var i = 0;i < height;i++){
	length_string = string_copy(remain,1,string_pos_except_slash("},",remain)-2)
	if (length_string != "{  }"){
		
		length_remain = string_copy(length_string,3,string_length(length_string)-2)+","
		length = string_count_except_slash(",",length_remain);
		for (var j = 0;j < length;j++){
			var_string = string_copy(length_remain,1,string_pos_except_slash(",",length_remain)-1)
			if string_real(var_string) == var_string{
				array[i,j] = real(var_string)
			}else{
				array[i,j] = string_delete_slash(var_string)
			}
			length_remain = string_delete(length_remain,1,string_pos_except_slash(",",length_remain))
		}
	}
	remain = string_delete(remain,1,string_pos_except_slash("},",remain)+2)
}

return array;