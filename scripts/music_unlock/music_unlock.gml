/// @param musicID

var num;
num = -4
num = music_get_number(argument0)
if num <= 0 show_error("music hasn't been recorded.",0)
else {
	if global.UnlockedMusic[num] == false{
		global.UnlockedMusic[num]=true
		save_write_user(userPath, UserSave.UnlockedMusics + num,true)
	}
}