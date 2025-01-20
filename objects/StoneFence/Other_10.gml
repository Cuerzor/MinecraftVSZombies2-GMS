/// @description 绘制盖
// You can write your code in this editor
shader_set_weapon(command, white_alpha, magenta_alpha, curtain_alpha);
draw_sprite_ext(sprStoneFenceCover,image_index,x,y,image_xscale,image_yscale,image_angle,image_blend,image_alpha);
shader_reset();