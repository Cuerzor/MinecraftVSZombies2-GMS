/// @param room
/// @param level
var loader = instance_create_depth(0,0,0,LevelLoader)
global.level = argument1;

var lvl = global.level,
	load = false;
if file_exists(get_save_path(lvl)) 
{
	var file,read,ver;
	file = file_text_open_read_crypt(get_save_path(lvl))
	read = file_text_read_string(file)
	file_text_close_crypt(file,get_save_path(lvl))
	load = true;
	ver = "";
	if string_pos("version=",read) > 0
	{
		ver = string_delete(read,1,8)
	}
	
	if ver != global.Version  
	{
		file_delete(get_save_path(lvl))
		load = false;
	}
}
loader.load = load;


room_goto(argument0);