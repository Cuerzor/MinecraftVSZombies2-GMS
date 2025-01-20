/// @description 绘制马下方的部分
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
ax=rotary_x(10,-66,imga,xsc,ysc)+rotary_x(-30,0,hnda,xsc,ysc)
ay=rotary_y(10,-66,imga,xsc,ysc)+rotary_y(-30,0,hnda,xsc,ysc)
draw_sprite_ext(sprStoneSword,0,x+ax,y+ay,image_xscale,image_yscale,hnda+45*f,image_blend,image_alpha)
ax=rotary_x(10,-66,imga,xsc,ysc)
ay=rotary_y(10,-66,imga,xsc,ysc)
draw_sprite_ext(sprWitherSkeletonArm,0,x+ax,y+ay,image_xscale,image_yscale,hnda,image_blend,image_alpha)
ax=rotary_x(13,-40,imga,xsc,ysc)
ay=rotary_y(13,-40,imga,xsc,ysc)
draw_sprite_ext(sprWitherSkeletonLeg,0,x+ax,y+ay,image_xscale,image_yscale,ilega,image_blend,image_alpha)
ax=rotary_x(17,-36,imga,xsc,ysc)
ay=rotary_y(17,-36,imga,xsc,ysc)
draw_sprite_ext(sprWitherSkeletonLeg,0,x+ax,y+ay,image_xscale,image_yscale,olega,image_blend,image_alpha)

shader_reset();