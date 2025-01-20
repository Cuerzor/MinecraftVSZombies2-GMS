/// @params save
/// @params default_value
var save = argument0,
	default_value = argument1,
	pos = users_save_get_pos(save),
	value = default_value;
if (pos < 1)
{
	show_error("save_write_user("+string(save)+","+string(value)+")\n参数错误。",1)
}

if (file_exists(usersPath))
{
	var file = file_bin_open(usersPath, fm_reading);
	
	var not_null = false;
	if (pos < file_bin_size(file))
	{
		file_bin_seek(file, pos - 1);
		not_null = file_bin_read_byte(file)
		if (not_null)
		{
			file_bin_seek(file, pos);
			value = file_bin_read_byte(file);
		}
	}
	file_bin_close(file);
	return value;
}
else
{
	return value;
}