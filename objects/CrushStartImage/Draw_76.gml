/// @description Insert description here
// You can write your code in this editor

text_surface = sur_create(text_surface, 285, 89);

var sur1 = surface_create(285, 89),
	sur2 = surface_create(285, 89);

surface_set_target(sur1);
draw_clear_alpha(c_white,0)
draw_sprite(sprLight, 0, light_x, 45)
surface_reset_target();

surface_set_target(text_surface);
draw_clear_alpha(c_white,0)
draw_sprite_ext(sprite_index, 0, 127+phantom_x, 45, 1, 1, 0, c_white, 0.33)
draw_sprite_ext(sprite_index, 0, 127+phantom_x/2, 45, 1, 1, 0, c_white, 0.67)
draw_sprite_ext(sprite_index, 0, 127, 45, 1, 1, 0, c_white, 1)
surface_reset_target();

surface_set_target(sur2);
draw_clear_alpha(c_black,1)
gpu_set_blendmode(bm_subtract)
draw_surface(text_surface, 0, 0);
gpu_set_blendmode(bm_normal)
surface_reset_target();

surface_set_target(sur1);
gpu_set_blendmode(bm_subtract)
draw_surface(sur2, 0, 0);
gpu_set_blendmode(bm_normal)
surface_reset_target();

surface_set_target(text_surface);
draw_surface(sur1, 0, 0);
surface_reset_target();

surface_free(sur1);
surface_free(sur2);