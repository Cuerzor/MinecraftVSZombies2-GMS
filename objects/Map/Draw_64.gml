/// @description 绘制过渡
// 你可以在此编辑器中写入代码



draw_set_alpha(1)
gpu_set_texfilter(false);
draw_sprite_ext(sprPortal,Map.image_index,0,0,display_get_gui_width()/800*40,display_get_gui_height()/600*30,0,-1,Map.warp_alpha)
gpu_set_texfilter(global.Texfilter);

draw_set_color(c_white)
draw_circle(ResolutionWidth /2 , ResolutionHeight / 2 , circle_radius,0)
draw_sprite_ext(sprSpinningSouls,0,ResolutionWidth /2 , ResolutionHeight / 2, circle_radius/64, circle_radius/64, spinning_souls_angle, c_white, 1)
draw_set_color(c_white)
draw_set_color(c_black)
draw_set_alpha(black_alpha)
draw_rectangle(0,0,display_get_gui_width(),display_get_gui_height(),0)
draw_set_color(c_white)
draw_set_alpha(1)