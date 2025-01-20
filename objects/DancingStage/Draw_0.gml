var xv,yv;
xv = 5;//camera_get_view_x(view_camera[0]);
yv = 5;//camera_get_view_y(view_camera[0]);

draw_set_color(c_black)
draw_rectangle(xv+248,yv+7,xv+554,yv+118,0)
draw_set_color(c_white)
draw_set_font(fntArial12)
draw_text(xv+255,yv+21,strCurrentScore+string(LevelMain.dancing_score))
draw_text(xv+420,yv+21,strTargetScore+string(LevelMain.dancing_target_score))

var i,px,pw,ph,py;
px = xv+248
py = yv+118
pw = 1 
ph = 400 
draw_set_color(c_white)

for(i = 0;i < 110;i += 1) {
    var dy;
    dy = py-ph*data[i];
    if(dy < py - 270) dy = py - 270
    draw_line_width(px,py,px,dy,pw)
    px += (pw + 2)
    if(px > xv+554) break;
}
if show_light = 1{
    draw_sprite_ext(sprDancingLight,0,xv+10,yv+light_y,1,1,sin(light_a)*30,c_white,light_alpha)
    draw_sprite_ext(sprDancingLight,0,xv+80,yv+light_y,1,1,sin(light_a)*30,c_white,light_alpha)
    draw_sprite_ext(sprDancingLight,0,xv+150,yv+light_y,1,1,sin(light_a)*30,c_white,light_alpha)
    
    draw_sprite_ext(sprDancingLight,0,xv+790,yv+light_y,1,1,sin(light_a)*30,c_white,light_alpha)
    draw_sprite_ext(sprDancingLight,0,xv+720,yv+light_y,1,1,sin(light_a)*30,c_white,light_alpha)
    draw_sprite_ext(sprDancingLight,0,xv+650,yv+light_y,1,1,sin(light_a)*30,c_white,light_alpha)
}

draw_sprite_ext(sprLoudspeaker,0,xv+240,yv+166,1+loudspeaker_left_size,1+loudspeaker_left_size,0,c_white,1)
draw_sprite_ext(sprLoudspeaker,0,xv+560,yv+166,-1-loudspeaker_right_size,1+loudspeaker_right_size,0,c_white,1)
