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

var file = noone;
//写入数据
file = file_bin_open(path, fm_both);
//若为空，则变为非空
file_bin_seek(file, pos-1);
file_bin_write_byte(file,true);

file_bin_seek(file, pos);
if (save == UserSave.Name)
{
	file_bin_write_string(file,value,10);
}
else
if (save == UserSave.Money)
{
	file_bin_write_int(file,value,3);
}
else
{
	file_bin_write_byte(file,value);
}
file_bin_close(file);