x=camera_get_view_x(view_camera[0])+16
y=camera_get_view_y(view_camera[0])+560


draw_self()
draw_set_alpha(image_alpha)
draw_set_halign(fa_right)
draw_set_color(c_black)
if instance_exists(LevelMain) {
    if !instance_exists(Blindness){
        if FMoney>=1000 draw_text(x+100,y+8,string_hash_to_newline(string_insert(",",string(FMoney),string_length(string(FMoney))-2)))
        else draw_text(x+100,y+8,string_hash_to_newline(string(FMoney)))
    }
}else {
    if FMoney>=1000 draw_text(x+100,y+8,string_hash_to_newline(string_insert(",",string(FMoney),string_length(string(FMoney))-2)))
    else draw_text(x+100,y+8,string_hash_to_newline(string(FMoney)))
}
draw_set_alpha(1)
draw_set_halign(fa_left)
