gpu_set_tex_filter(0)

draw_self()
draw_set_alpha(image_alpha)

draw_set_halign(fa_center)
draw_set_valign(fa_middle)
draw_set_font(fntArial12)
draw_set_color(c_white)

var drwx,drwy;
if !(type == 15){
    drwx=round(x+sprite_width/2)//-string_length(txt)*4
    drwy=round(y+sprite_height/2)//-string_height(txt)/9*4
	
    draw_text_transformed(drwx,drwy,txt,image_xscale,image_yscale,image_angle)
}else {
    drwx=round(x+sprite_width/2)//-string_length(txt+"：是")*4
    drwy=round(y+sprite_height/2)//-string_height(string_hash_to_newline(txt+"：是"))/9*4
    
    if type == 15{
        if option == 1{
            if global.InstantActivation draw_text_transformed(drwx,drwy,txt+ strColon +strYes,image_xscale,image_yscale,image_angle)
            if !global.InstantActivation draw_text_transformed(drwx,drwy,txt+ strColon +strNo,image_xscale,image_yscale,image_angle)
        }if option == 2{
            if global.AllowLighting draw_text_transformed(drwx,drwy,txt+ strColon +strYes,image_xscale,image_yscale,image_angle)
            else draw_text_transformed(drwx,drwy,txt+ strColon +strNo,image_xscale,image_yscale,image_angle)
        }if option == 3{
            if global.Fullscreen draw_text_transformed(drwx,drwy,txt+ strColon +strYes,image_xscale,image_yscale,image_angle)
            if !global.Fullscreen draw_text_transformed(drwx,drwy,txt+ strColon +strNo,image_xscale,image_yscale,image_angle)
        }if option == 4{
            if global.DynamicEffect draw_text_transformed(drwx,drwy,txt+ strColon +strYes,image_xscale,image_yscale,image_angle)
            if !global.DynamicEffect draw_text_transformed(drwx,drwy,txt+ strColon +strNo,image_xscale,image_yscale,image_angle)
        }if option == 5{
            if global.Difficulty == game_difficulty.Easy draw_text_transformed(drwx,drwy,txt+ strColon +strEasy,image_xscale,image_yscale,image_angle)
            else if global.Difficulty == game_difficulty.Normal draw_text_transformed(drwx,drwy,txt+ strColon +strNormal,image_xscale,image_yscale,image_angle)
			else if global.Difficulty == game_difficulty.Hard draw_text_transformed(drwx,drwy,txt+ strColon +strHard,image_xscale,image_yscale,image_angle)
        }
    }
}
draw_set_alpha(1)
draw_set_halign(fa_left)
draw_set_valign(fa_top)
draw_set_color(c_white)
gpu_set_tex_filter(global.Texfilter)