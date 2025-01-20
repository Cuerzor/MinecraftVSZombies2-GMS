var file ;
file = file_text_open_write_crypt(argument0)
//file = file_text_open_write(argument0);

file_text_write_string(file,"version="+global.Version)
file_text_writeln(file)
file_text_writeln(file)



file_text_write_string(file,"[Instances]")
file_text_writeln(file)
file_text_writeln(file)
with (LevelObject){
	file_text_write_string(file,"id" + "=" + string(id))
	file_text_writeln(file)
	file_text_write_string(file,"object_index" + "=" + string(object_index))
	file_text_writeln(file)
	file_text_write_string(file,"depth" + "=" + string(depth))
	file_text_writeln(file)
	file_text_write_string(file,"x" + "=" + string(x))
	file_text_writeln(file)
	file_text_write_string(file,"y" + "=" + string(y))
	file_text_writeln(file)
	built_in_variables_save(file)
}

file_text_write_string(file,"[Variables]")
file_text_writeln(file)
file_text_writeln(file)

with (LevelObject){
	var array = variable_instance_get_names(id);
	file_text_write_string(file,"[" + string(id) + "]")
	file_text_writeln(file)
		
	for (var i = 0; i < array_length_1d(array); i++;)
	{
		var value = variable_instance_get(id,array[i]);
		var value_type = typeof(value);
			
		if is_array(value){
			for (var j = 0 ;j < array_height_2d(value);j++){
				for (var k = 0 ;k < array_length_2d(value,j);k++){
					if is_string(value[j,k]){
						value[j,k] = string_replace(value[j,k],",","/,")
						value[j,k] = string_replace(value[j,k],"}","/}")
						value[j,k] = string_replace(value[j,k],"{","/{")
					}
				}
			}
		}
			
		file_text_write_string(file,array[i] + "=" + "(" + value_type + ")" +string(value))
		file_text_writeln(file)
	}
	file_text_writeln(file)
}

file_text_write_string(file,"[LevelBackstages]")
file_text_writeln(file)
file_text_writeln(file)
with (LevelBackstage){
	file_text_write_string(file,"object_index" + "=" + string(object_index))
	file_text_writeln(file)
	file_text_write_string(file,"depth" + "=" + string(depth))
	file_text_writeln(file)
	file_text_write_string(file,"x" + "=" + string(x))
	file_text_writeln(file)
	file_text_write_string(file,"y" + "=" + string(y))
	file_text_writeln(file)
	built_in_variables_save(file)
	
	var array = variable_instance_get_names(id);
		
	for (var i = 0; i < array_length_1d(array); i++;)
	{
		var value = variable_instance_get(id,array[i]);
		var value_type = typeof(value);
			
		if is_array(value){
			for (var j = 0 ;j < array_height_2d(value);j++){
				for (var k = 0 ;k < array_length_2d(value,j);k++){
					if is_string(value[j,k]){
						value[j,k] = string_replace(value[j,k],",","/,")
						value[j,k] = string_replace(value[j,k],"}","/}")
						value[j,k] = string_replace(value[j,k],"{","/{")
					}
				}
			}
		}
			
		file_text_write_string(file,array[i] + "=" + "(" + value_type + ")" +string(value))
		file_text_writeln(file)
	}
	file_text_writeln(file)
}
//file_text_close(file);
file_text_close_crypt(file,argument0)