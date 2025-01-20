
var in_box;
in_box = mouse_x>x+24 and mouse_x < x+232 and mouse_y > y+65 and mouse_y < y+83

if mouse_check_button_pressed(mb_left){
    inputing = in_box
    show_end_line_timer = 0
}

show_end_line_timer += 1
show_end_line_timer = show_end_line_timer mod 30

if inputing{
input = string_insert(keyboard_string,input,inputing_index)
inputing_index += string_length(keyboard_string)

if keyboard_lastkey = vk_backspace{
    show_end_line_timer = 0
	input=string_delete(input,inputing_index-1,1)
    inputing_index-=1
    keyboard_lastkey = 0
    
}

if keyboard_lastkey = vk_delete{
    show_end_line_timer = 0
	input=string_delete(input,inputing_index,1)
    keyboard_lastkey = 0
    
}

if keyboard_lastkey = vk_left{
    show_end_line_timer = 0  
    inputing_index-=1
    keyboard_lastkey = 0
    
}

if keyboard_lastkey = vk_right{
    show_end_line_timer = 0
    inputing_index+=1
    keyboard_lastkey = 0
    
}

}

keyboard_string = "";

while (string_width(input)>80){
	input = string_copy(input,0,string_length(input)-1)
}

inputing_index = max(1,min(string_length(input)+1,inputing_index))