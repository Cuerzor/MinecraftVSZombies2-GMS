/// @params save
/// @params default_value
var path = argument0,
	save = argument1,
	value = argument2,
	pos = user_save_get_pos(save);
if (pos < 1)
{
	show_error("save_write_user("+string(save)+","+string(value)+")\n参数错误。",1)
}

if (file_exists(path))
{
	var file = file_bin_open(path, fm_reading);
	
	var not_null = false;
	if (pos < file_bin_size(file))
	{
		file_bin_seek(file, pos - 1);
		not_null = file_bin_read_byte(file)
		if (not_null)
		{
			file_bin_seek(file, pos);
			if (save == UserSave.Name)
			{
				value = file_bin_read_string(file,10);
			}
			else if (save == UserSave.Money)
			{
				value = file_bin_read_int(file,3);
			}
			else
			{
				value = file_bin_read_int(file,1);
			}
		}
	}
	file_bin_close(file);
	return value;
}
else
{
	return value;
}