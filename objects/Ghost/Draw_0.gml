var f,imga,hnda,xsc,ysc;

xsc=image_xscale
ysc=image_yscale
f = sign(xsc)*sign(ysc);
imga= image_angle*f
hnda= imga+hand_angle*f

shader_set_enemy(hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);

var ax,ay;
ax=xsc*lengthdir_x(10,imga)-ysc*lengthdir_y(-66,imga)
ay=ysc*lengthdir_x(-66,imga)+xsc*lengthdir_y(10,imga)
draw_sprite_ext(sprSkeletonArm,1,x+ax,y+ay,xsc,ysc,hnda,image_blend,image_alpha)
ax=xsc*lengthdir_x(13,imga)-ysc*lengthdir_y(-40,imga)
ay=ysc*lengthdir_x(-40,imga)+xsc*lengthdir_y(13,imga)
draw_sprite_ext(sprGhostTail,1,x+ax,y+ay,xsc,ysc,imga,image_blend,image_alpha)
ax=xsc*lengthdir_x(13,imga)-ysc*lengthdir_y(-33,imga)
ay=ysc*lengthdir_x(-33,imga)+xsc*lengthdir_y(13,imga)
draw_sprite_ext(sprSkeletonBody,body_index,x+ax,y+ay,xsc,ysc,imga,image_blend,image_alpha)
ax=xsc*lengthdir_x(13,imga)-ysc*lengthdir_y(-68,imga)
ay=ysc*lengthdir_x(-68,imga)+xsc*lengthdir_y(13,imga)
draw_sprite_ext(sprSkeletonHead,0,x+ax,y+ay,image_xscale,image_yscale,imga,image_blend,image_alpha)
ax=xsc*lengthdir_x(13,imga)-ysc*lengthdir_y(-82,imga)
ay=ysc*lengthdir_x(-82,imga)+xsc*lengthdir_y(13,imga)
draw_sprite_ext(sprGhostHeadwear,1,x+ax,y+ay,xsc,ysc,imga,image_blend,image_alpha)
ax=xsc*lengthdir_x(14,imga)-ysc*lengthdir_y(-62,imga)
ay=ysc*lengthdir_x(-62,imga)+xsc*lengthdir_y(14,imga)
draw_sprite_ext(sprSkeletonArm,1,x+ax,y+ay,xsc,ysc,hnda,image_blend,image_alpha)

shader_reset();

event_inherited()

