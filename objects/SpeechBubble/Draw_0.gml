draw_set_color(c_black)

with Character{
	var text;
	text = txt;
	if (text_gradual == 1)
	{
		text = string_copy(txt, 0, round(text_length));
	}

	if (showBubble == true){
	    if bubble_position == 0 or bubble_position == 2 or bubble_position == 3{
	        if bubble_position == 0
	            draw_sprite_ext(sprSpeechBubbleCenter,bubble_image,bubble_x,bubble_y,bubble_xscale,bubble_yscale,0,c_white,1)
	        if bubble_position == 2 or bubble_position == 3
	            draw_sprite_ext(sprSpeechBubbleTop,bubble_image,bubble_x,bubble_y,bubble_xscale,bubble_yscale,0,c_white,1)
	        if bubble_xscale>=1 and bubble_yscale>=1{	
				draw_set_font(fntArial12)
	            draw_text(bubble_x+16-140,bubble_y+16-160-22,text)
				if click_to_continue{
					draw_set_font(fntArial9)
					draw_text(bubble_x+116-140,bubble_y+140-160-22,"点击继续")
				}
	        }
	    }
	    else{
	        draw_sprite_ext(sprSpeechBubble,bubble_image,bubble_x,bubble_y,bubble_xscale,bubble_yscale,0,c_white,1)
	        if abs(bubble_xscale)>=1 and bubble_yscale>=1{
	            if bubble_xscale>0{
					draw_set_font(fntArial12)
	                draw_text(bubble_x+16,bubble_y+16-160,text)
					if Character.click_to_continue{
						draw_set_font(fntArial9)
						draw_text(bubble_x+116,bubble_y+140-160,"点击继续")
					}
	            }if bubble_xscale<0{
					draw_set_font(fntArial12)
	                draw_text(bubble_x-264,bubble_y+16-160,text)
					if click_to_continue{
						draw_set_font(fntArial9)
						draw_text(bubble_x-159,bubble_y+140-160,"点击继续")
					}
	            }
	        }
	    }
	}
}draw_set_font(fntArial12)
draw_set_color(c_white)
