/// @description Insert description here
// You can write your code in this editor
surface_set_target(global.darkSurface)
gpu_set_blendmode_ext(bm_one,bm_one)
draw_sprite_ext(sprite_index,0,x,y,image_xscale*1.5,image_yscale*1.5,image_angle,c_black,image_alpha)
gpu_set_blendmode(bm_normal)
surface_reset_target()