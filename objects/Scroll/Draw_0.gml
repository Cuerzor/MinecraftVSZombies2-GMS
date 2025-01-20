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

gpu_set_tex_filter(0)
draw_self()
draw_sprite_ext(sprScroll,imgindex,x+scrollx*image_xscale,y,image_xscale,image_yscale,image_angle,image_blend,image_alpha)
draw_set_font(fntArial12)
draw_set_halign(fa_center)
draw_set_valign(fa_middle)
draw_text_transformed(round(x+sprite_width/2),
    round(y+sprite_height/2),
    string(txt)+":"+string(value)+"%",image_xscale,image_yscale,image_angle)
draw_set_valign(fa_top)
draw_set_halign(fa_left)
gpu_set_tex_filter(global.Texfilter);