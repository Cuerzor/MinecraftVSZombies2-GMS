/// @params character
/// @params image
/// @params character_position

var i;
i= argument0
with Character{
    chr_exists[i]=1
    chr_image[i]=argument1
    chr_position[i]=argument2
    chr_stat[i]=0

    if chr_position[i]=-1 chr_relative_x[i]=-168
    else chr_relative_x[i]=camera_get_view_width(view_camera[0])+168

    chr_relative_y[i]=337
    chr_alpha[i]=0
    chr_saying[i]=false
    
    alarm[0]=15
    
    character_replace_order(argument0)
    
}
