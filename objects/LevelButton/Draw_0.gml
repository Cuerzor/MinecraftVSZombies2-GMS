draw_self()
draw_set_font(fntYahei18)
draw_set_halign(fa_center)

draw_set_color(c_dkgray)
draw_text(x+sprite_width/2+3,y+3,string(level))

draw_set_color(c_white)
draw_text(x+sprite_width/2,y,string(level))

draw_set_font(fntArial12)
draw_set_halign(fa_left)