var xsc = image_xscale;
if !stop{
	if mouse_x>scrollx*xsc+x && mouse_x<(scrollx + 18)*xsc + x{
	    emptyPressed=0
	    if mouse_x<=x+sprite_width-9*xsc and mouse_x>=x+9*xsc{
	        scrollx=(mouse_x-x-9)/xsc
	    } 
	        if mouse_x>x+sprite_width-9*xsc scrollx=(sprite_width)/xsc-18*xsc
	        if mouse_x<x+9*xsc scrollx=0
	}else {
	    emptyPressed=1
	    if mouse_x<=x+sprite_width-9*xsc and mouse_x>=x+9*xsc{
	        scrollx=(mouse_x-x-9)/xsc
	    } 
	        if mouse_x>x+sprite_width-9*xsc scrollx=(sprite_width)/xsc-18*xsc
	        if mouse_x<x+9*xsc scrollx=0
	}
	pressed=1
	audio_play_sound(sndClick,10,0)

}