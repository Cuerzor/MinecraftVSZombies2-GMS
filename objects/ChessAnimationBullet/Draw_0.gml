/// @description Insert description here
// You can write your code in this editor
if (sprite_index == sprFireBall)
	draw_sprite_ext(sprFire,passed_time,x+lengthdir_x(-24*image_xscale,point_direction(origin_x,origin_y,target_x,target_y)),y+lengthdir_y(-24*image_yscale,point_direction(origin_x,origin_y,target_x,target_y)),image_xscale*1.5,image_yscale*1.5*2,image_angle+90,image_blend,image_alpha);
draw_self()