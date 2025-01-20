var f,imga,hnda,lega,lega2,xsc,ysc;

xsc=image_xscale
ysc=image_yscale
f = sign(xsc)*sign(ysc);
imga= image_angle*f
hnda= imga+hand_angle*f
lega= imga+leg_angle*f
lega2= imga-leg_angle*f

shader_set_enemy(hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);

var ax,ay;
ax=xsc*lengthdir_x(10,imga)-ysc*lengthdir_y(-70,imga)
ay=ysc*lengthdir_x(-70,imga)+xsc*lengthdir_y(10,imga)
draw_sprite_ext(sprGargoyleArm,1,x+ax,y+ay,xsc,ysc,hnda,image_blend,image_alpha)
ax=xsc*lengthdir_x(6,imga)-ysc*lengthdir_y(-40,imga)
ay=ysc*lengthdir_x(-40,imga)+xsc*lengthdir_y(6,imga)
draw_sprite_ext(sprGargoyleLeg,1,x+ax,y+ay,xsc,ysc,lega,image_blend,image_alpha)
ax=xsc*lengthdir_x(10,imga)-ysc*lengthdir_y(-36,imga)
ay=ysc*lengthdir_x(-36,imga)+xsc*lengthdir_y(10,imga)
draw_sprite_ext(sprGargoyleLeg,1,x+ax,y+ay,xsc,ysc,lega2,image_blend,image_alpha)
ax=xsc*lengthdir_x(10,imga)-ysc*lengthdir_y(-36,imga)
ay=ysc*lengthdir_x(-36,imga)+xsc*lengthdir_y(10,imga)
draw_sprite_ext(sprGargoyleBody,body_index,x+ax,y+ay,xsc,ysc,imga,image_blend,image_alpha)
ax=xsc*lengthdir_x(14,imga)-ysc*lengthdir_y(-66,imga)
ay=ysc*lengthdir_x(-66,imga)+xsc*lengthdir_y(14,imga)
draw_sprite_ext(sprGargoyleArm,1,x+ax,y+ay,xsc,ysc,hnda,image_blend,image_alpha)

shader_reset();

event_inherited()

