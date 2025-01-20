//draw_self()
if arw draw_sprite_ext(sprPointArrow,0,arwx+arwdx,arwy+arwdy,arwxsc,arwysc,0,image_blend,image_alpha)
    
draw_set_alpha(0.5)
draw_set_color(c_black)
draw_rectangle(x,y,x+800,y+60,0)
draw_set_color(c_white)
draw_set_alpha(1)

draw_set_halign(fa_center)
draw_set_valign(fa_middle)
draw_set_font(fntYahei28)
var drwx,drwy;
drwx=x+400
drwy=y+30



draw_set_color(c_black)
draw_text(drwx+3,drwy+3,txt)

draw_set_color(make_color_rgb(165,120,20))
draw_text(drwx,drwy,txt)

draw_set_color(c_white)
draw_set_font(fntArial12)
draw_set_halign(fa_left)
draw_set_valign(fa_top)