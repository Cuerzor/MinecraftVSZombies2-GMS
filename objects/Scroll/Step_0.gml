event_inherited()

var xsc = image_xscale;
image_index=0
if (mouse_x>x + scrollx*xsc && mouse_x<(scrollx+ 18)*xsc +x && mouse_y>y && mouse_y<y+ 40*image_yscale)
	imgindex=2 
else 
	imgindex=1

value=round((scrollx)/(200-18)*100)
if inited = 0{
	if type = 0 {
		value=global.MusicVolume
		scrollx=(global.MusicVolume)/100*(200-18)
		oscrollx=scrollx
	}if type = 1 {
		value=global.SoundVolume
		scrollx=(global.SoundVolume)/100*(200-18)
		oscrollx=scrollx
	}
	inited = 1
}

if type = 0 {
    global.MusicVolume=value
    if music>0 mm_set_volume(music,global.MusicVolume/100)
    save_write_users(UsersSave.MusicVolume,global.MusicVolume)
}if type = 1 {
    global.SoundVolume=value
    audio_master_gain(global.SoundVolume/100)
    save_write_users(UsersSave.SoundVolume,global.SoundVolume)
}
if emptyPressed=0 and pressed=1{
	if mouse_x<=x+sprite_width-9*xsc and mouse_x>=x+9*xsc
	{
	    scrollx=(mouse_x-x-9)/xsc
	}
	else 
	{
		if mouse_x>x+sprite_width-9*xsc 
			scrollx=(sprite_width)/xsc -18
		else if mouse_x<x+9*xsc 
			scrollx=0
	}
}

