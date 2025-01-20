event_inherited()
    highlight = 0
    for(var i=1;i<=min(29,global.MusicCount);i+=1){
		if (i + page * 29 <= global.MusicCount){
	        if global.UnlockedMusic[i + page * 29]{
		        if mouse_x>15 && mouse_x<225 && mouse_y>24+(i-1)*18 && mouse_y<23+i*18{
		            highlight = i + page * 29
		            if mouse_check_button_pressed(mb_left) {
		                type=i + page * 29
		            }
		        }
            
		        bottom_y=23+i*18
		        bottom_y=min(bottom_y,540)
        
		        handed=0
		        if mouse_x>15 && mouse_x<225 && mouse_y>24 && mouse_y<bottom_y handed=1
			}
		}
    }

    
bgm = number_get_music(type)

var mouse_on_play_button,mouse_on_bar,mouse_on_bar_point;
mouse_on_play_button = point_in_ellipse(mouse_x,mouse_y,266,316,16,16) and global.UnlockedMusic[type]
mouse_on_bar = point_in_rectangle(mouse_x,mouse_y,320,315,320+376,315+10) and global.UnlockedMusic[type] 
mouse_on_bar_point = point_in_ellipse(mouse_x,mouse_y,320+mm_get_position(bgm)/mm_get_length(bgm)*376,320,8,8) and global.UnlockedMusic[type]

if mouse_on_play_button{    
    handed = 1
    if mouse_check_button_released(mb_left){
        if music_playing == 0 or playing_music != bgm{
            if playing_music != bgm mm_stop(playing_music)
            mm_resume(bgm)
            playing_music = bgm
            music_playing = 1
        }else{
            mm_pause(bgm)
            music_playing = 0
        }
        
    }
}
if mouse_on_bar_point{    
    handed = 1
    if mouse_check_button_pressed(mb_left){
        point_dragging = 1
    }
    
}else if mouse_on_bar{
	handed = 1
    if mouse_check_button_pressed(mb_left){
        bar_length = min(max(0,mouse_x-320),376)
		if playing_music != bgm{
            mm_stop(playing_music)
            playing_music = bgm
            music_playing = 0
        }
        mm_set_position(playing_music,bar_length/376*mm_get_length(playing_music))
    }
}


if !point_dragging {
    bar_length = mm_get_position(bgm)/mm_get_length(bgm)*376
}else{
    bar_length = min(max(0,mouse_x-320),376)
    if mouse_check_button_released(mb_left){
        point_dragging = 0
        if playing_music != bgm{
            mm_stop(playing_music)
            playing_music = bgm
            music_playing = 0
        }
        mm_set_position(playing_music,bar_length/376*mm_get_length(playing_music))
    }
}


mm_set_volume(playing_music,1)