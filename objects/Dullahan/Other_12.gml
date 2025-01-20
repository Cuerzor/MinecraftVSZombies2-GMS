/// @description 绘制马上方的部分
// You can write your code in this editor

var f,imga,ilega,hnda,olega,xsc,ysc;

xsc=image_xscale
ysc=image_yscale
f = sign(xsc)*sign(ysc);

imga= image_angle*f
hnda= imga+hand_angle*f
ilega= imga+(ileg_angle)*f
olega= imga+(oleg_angle)*f

shader_set_enemy(hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);

var ax,ay;
ax=rotary_x(13,-33,imga,xsc,ysc)
ay=rotary_y(13,-33,imga,xsc,ysc)
draw_sprite_ext(sprWitherSkeletonBody,body_index,x+ax,y+ay,image_xscale,image_yscale,imga,image_blend,image_alpha)
if head_holding == 1{
	ax=rotary_x(17,-38,imga,xsc,ysc)
	ay=rotary_y(17,-38,imga,xsc,ysc)
	draw_sprite_ext(sprDullahanHead,1,x+ax,y+ay,image_xscale,image_yscale,imga,image_blend,image_alpha)
	ax=rotary_x(16,-65,imga,xsc,ysc)
	ay=rotary_y(16,-65,imga,xsc,ysc)
	draw_sprite_ext(sprDullahanArm,0,x+ax,y+ay,image_xscale,image_yscale,imga,image_blend,image_alpha)
}else{
	ax=rotary_x(14,-62,imga,xsc,ysc)
	ay=rotary_y(14,-62,imga,xsc,ysc)
	draw_sprite_ext(sprWitherSkeletonArm,1,x+ax,y+ay,image_xscale,image_yscale,hnda,image_blend,image_alpha)
}

shader_reset();