var file = file_text_open_read_crypt(argument0),
	//file = file_text_open_read(argument0),
	read = "",
	tag = "",
	new_ins = -4,
	loading_type = 0,
	ins_num = 0,
	id_array,
	ins_id = -4,
	var_type = 0,
	value = 0,

do {
	read = file_text_read_string(file)
	if read != ""{
		if read == "[Instances]"
		{
			loading_type = 0;
		}
		else 
		if read == "[Variables]"
		{
			loading_type = 1;
		}
		else
		if read == "[LevelBackstages]"
		{
			loading_type = 2;
		}
		else
		{
			#region 实例
			if loading_type == 0
			{
				tag = string_copy(read,0,string_pos("=",read)-1)
				if (tag == "id"){
					new_ins = instance_create_depth(0,0,0,Substitute)
					id_array[ins_num,0] = real(string_delete(read,1,string_pos("=",read)))
					id_array[ins_num,1] = new_ins
					ins_num += 1;
				}else if (tag == "object_index"){
					with new_ins instance_change(real(string_delete(read,1,string_pos("=",read))),0)
				}else if (tag == "x"){
					new_ins.x = real(string_delete(read,1,string_pos("=",read)))
				}else if (tag == "y")
				{
					new_ins.y = real(string_delete(read,1,string_pos("=",read)))
				}
				else if (tag == "depth")
				{
					new_ins.depth = real(string_delete(read,1,string_pos("=",read)))
				}else
				{
					built_in_variables_load(new_ins,tag,real(string_delete(read,1,string_pos("=",read))))
				}
			}
			#endregion
			
			#region 变量
			else if loading_type == 1
			{
				if (string_char_at(read,1) == "["){
					for(var i = 0;i<array_height_2d(id_array);i++){
						if (id_array[i,0] == real(string_digits(read))){
							ins_id = id_array[i,1];
							break;
						}
					}
					
				}else { 
					tag = string_copy(read,0,string_pos("=",read)-1)
					switch (string_copy(read,string_pos("(",read)+1,string_pos(")",read)-(string_pos("(",read)+1))){
						case "number":case "bool":
							var_type = 0
						break;
						case "string":
							var_type = 1
						break;
						case "array":
							var_type = 2
						break;
					}
					value = string_delete(read,1,string_pos(")",read))
					
					if (var_type == 0){
						if (value < 100000){
							variable_instance_set(ins_id,tag,real(value))
						}else{
							for (var i = 0;i < array_height_2d(id_array);i++){
								if id_array[i,0] == real(value){
									value = id_array[i,1] 
									break;
								}
							}
							variable_instance_set(ins_id,tag,real(value))
						}
					}else if (var_type == 1){
						variable_instance_set(ins_id,tag,value)
						
					}else if (var_type == 2){
						variable_instance_set(ins_id,tag,string_to_array(value))
					}
				}
			}
			#endregion
			
			#region 后台实例
			else if loading_type == 2
			{
				tag = string_copy(read,0,string_pos("=",read)-1)
				if (tag == "object_index")
				{
					new_ins = instance_find(real(string_delete(read,1,string_pos("=",read))), 0);
				}
				else if (tag == "x")
				{
					new_ins.x = real(string_delete(read,1,string_pos("=",read)))
				}
				else if (tag == "y")
				{
					new_ins.y = real(string_delete(read,1,string_pos("=",read)))
				}
				else if (tag == "depth")
				{
					new_ins.depth = real(string_delete(read,1,string_pos("=",read)))
				}
				else
				{
					var is_built_in = built_in_variables_load(new_ins,tag,real(string_delete(read,1,string_pos("=",read))))
					if (!is_built_in)
					{
						switch (string_copy(read,string_pos("(",read)+1,string_pos(")",read)-(string_pos("(",read)+1))){
							case "number": case "bool":
								var_type = 0
							break;
							case "string":
								var_type = 1
							break;
							case "array":
								var_type = 2
							break;
						}
						value = string_delete(read,1,string_pos(")",read))
					
						if (var_type == 0)
						{
							if (value < 100000)
							{
								variable_instance_set(new_ins,tag,real(value))
							}
							else
							{
								for (var i = 0;i < array_height_2d(id_array);i++){
									if id_array[i,0] == real(value){
										value = id_array[i,1] 
										break;
									}
								}
								variable_instance_set(new_ins,tag,real(value))
							}
						}
						else if (var_type == 1)
						{
							variable_instance_set(new_ins,tag,value)
						
						}
						else if (var_type == 2)
						{
							variable_instance_set(new_ins,tag,string_to_array(value))
						}
					}
				}
			}
			#endregion
			
			
			
		}
		
	}
	file_text_readln(file)

}until (file_text_eof(file));

//MenuButton
if !instance_exists(Button4){
    instance_create_depth(920,0,-780,Button4)
}
//file_text_close(file);
file_text_close_crypt(file,argument0)