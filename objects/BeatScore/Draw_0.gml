draw_set_halign(fa_center)
draw_set_alpha(image_alpha)
var sc;
sc = string(beat_score)
if beat_score = 50 sc += "\nPerfect!"
else if beat_score > 40 sc += "\nNice!"
else if beat_score > 35 sc += "\nGood!"
draw_text_outline_ext(x,y,sc,c_white,1,c_black)
draw_set_alpha(1)
draw_set_halign(fa_left)

