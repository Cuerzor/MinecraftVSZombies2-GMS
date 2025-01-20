draw_self()
draw_set_font(fntYahei12)
draw_set_color(c_black)
draw_set_halign(fa_right)
if !instance_exists(Blindness) draw_text(x+46,y+49,max(0,floor(LevelMain.display_energy)))
draw_set_halign(fa_left)
draw_set_font(fntArial12)

