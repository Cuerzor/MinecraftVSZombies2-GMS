draw_sprite(sprMusicFrame,0,10,20)
draw_set_font(fntArial12)
if type > 0{
    var i;
    for(i=1;i<=min(29,global.MusicCount);i+=1){	
		if (i + page * 29 <= global.MusicCount){
			if global.UnlockedMusic[i + page * 29]{
        
		        if highlight = i + page * 29 {
		            draw_set_alpha(0.5)
		            draw_rectangle_color(15,24+(i-1)*18,225,23+i*18,c_white,c_white,c_white,c_white,0)
		            draw_set_alpha(1)
		        }
				var text;
				text = strMusicTitle[i + page * 29]
				do{
					text = string_delete(string_copy(text, 0, string_pos("\n",text)),string_length(text)-1,1)
				}until (string_width(text)<210)
		        draw_text(15,25+(i-1)*18,text)
		        if type = i + page * 29 {
		            draw_rectangle_color(15,24+(i-1)*18,225,23+i*18,c_white,c_white,c_white,c_white,1)
		        }
			}
		}
    }
	if global.UnlockedMusic[type] {
		draw_set_font(fntArial12)
		draw_text(250,25,strMusicTitle[type])
		draw_set_font(fntYahei16)
		draw_text(250,350,strMusicDescription[type])
	}
	
	if global.UnlockedMusic[type]{
		draw_sprite(sprPlayButton,music_playing and playing_music == bgm,250,300)
    
		draw_sprite_part(sprMusicBar,1,0,0,bar_length,10,320,315)
		draw_sprite(sprMusicBar,0,320,315)
		draw_sprite(sprMusicBarPoint,0,320+bar_length,320)
	
    
    var current_min,current_sec,total_min,total_sec;
        current_min = string(bar_length/376*mm_get_length(bgm)div 60);
        current_sec = string(floor(bar_length/376*mm_get_length(bgm)mod 60));
        if string_length(current_sec)<2 current_sec = string_insert("0",current_sec,0)
        total_min = string(mm_get_length(bgm)div 60);
        total_sec = string(floor(mm_get_length(bgm)mod 60));
        if string_length(total_sec)<2 total_sec = string_insert("0",total_sec,0)
    
	draw_set_font(fntArial12)
    draw_text(705,312,current_min+":"+current_sec+"/"+total_min+":"+total_sec)
	
	}
}
draw_set_font(fntArial12)


