/// @params save
/// @params default_value
var save = argument0,
	value = argument1,
	pos = users_save_get_pos(save);
if (pos < 1)
{
	show_error("save_write_user("+string(save)+","+string(value)+")\n参数错误。",1)
}

var file = noone;
/*
//判断是否是空
var not_null = false;
if (file_exists(usersPath))
{
	file = file_bin_open(usersPath, fm_reading);
	if (pos < file_bin_size(file))
	{
		file_bin_seek(file, pos-1);
		not_null = file_bin_read_byte(file);
	}
	file_bin_close(file)
}*/

//写入数据
file = file_bin_open(usersPath, fm_both);
//若为空，则变为非空
//if (!not_null)
//{
	file_bin_seek(file, pos-1);
	file_bin_write_byte(file,true);
//}
file_bin_seek(file, pos);
file_bin_write_byte(file,value);
file_bin_close(file);