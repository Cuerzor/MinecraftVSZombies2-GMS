event_inherited()
if dark=1 {
   b=4
   NoPlaying=1
}
part_system_clear(ps)
if audio_is_playing(sndLoseMusic) alarm[0]=30

stop = instance_exists(FirstDialog) or  instance_exists(SecondDialog) or dark
with Adventure stop=other.stop

if stop {
	exit;
}
if stop_previous != stop {
	keyboard_string = ""
}

stop_previous = stop
if keyboard_check_pressed(vk_up){
	input+= "u";
}if keyboard_check_pressed(vk_down){
	input += "d";
}if keyboard_check_pressed(vk_left){
	input += "l";
}if keyboard_check_pressed(vk_right){
	input += "r";
}


if keyboard_string!=""{
	keyboard_string = string_upper(keyboard_string)
	input += keyboard_string;
	keyboard_string = "";
	
}

if (string_pos("uuddlrlrBA",input)>0 and global.AllCleared) or (debug_mode and string_pos("S",input)>0){
	input = ""
	room_goto(roomSandbox2)
	global.level = -1;
}
if (string_pos("C",input)>0 and debug_mode){
	input = ""
	room_goto(roomMausoleumChess)
	global.level = 4.06;
}
if (debug_mode and string_pos("D",input)>0){
	input = ""
	room_goto(roomSandbox3)
	global.level = -1;
}
if (debug_mode and string_pos("F",input)>0){
	input = ""
	room_goto(roomSandbox4)
	global.level = -1;
}
if (string_pos("W",input)>0 and get_next_level(1)>=12){
	input = ""
	music_stop_all()
	level_goto(roomHalloween, 13.01)
	
}
if (string_pos("E",input)>0 and get_next_level(2)>=12){
	input = ""
	music_stop_all()
	level_goto(roomDreamland,13.02)
}
if (string_pos("R",input)>0 and get_next_level(3)>=12){
	input = ""
	music_stop_all()
	level_goto(roomTeruharijou,13.03)
}