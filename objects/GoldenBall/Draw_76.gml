/// @description Insert description here
// You can write your code in this editor
event_inherited()
surface_set_target(PartSurface)
draw_clear_alpha(c_black,0)
draw_sprite_ext(sprite_index,image_index,
17,17,1,1//x+xspeed,y+zspeed,image_xscale,image_yscale
,image_angle,image_blend,image_alpha)
surface_reset_target()
