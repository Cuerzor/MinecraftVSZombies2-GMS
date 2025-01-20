var f,imga,hnda,lega,lega2,xsc,ysc;

xsc=image_xscale
ysc=image_yscale
f = sign(xsc)*sign(ysc);
imga= image_angle*f
hnda= imga+hand_angle*f
lega= imga+leg_angle*f
lega2= imga-leg_angle*f

var head_x,body_x,Larm_x,Rarm_x,Lleg_x,Rleg_x,
    head_y,body_y,Larm_y,Rarm_y,Lleg_y,Rleg_y;
    
    
body_x = x+rotary_x(4,-20,imga,xsc,ysc)
body_y = y+rotary_y(4,-20,imga,xsc,ysc)
Lleg_x = x+rotary_x(5,-21,imga,xsc,ysc)
Lleg_y = y+rotary_y(5,-21,imga,xsc,ysc)
Rleg_x = x+rotary_x(2,-24,imga,xsc,ysc)
Rleg_y = y+rotary_y(2,-24,imga,xsc,ysc)

head_x = body_x+rotary_x(0,-24,imga,xsc,ysc)
head_y = body_y+rotary_y(0,-24,imga,xsc,ysc)
Larm_x = body_x+rotary_x(2,-19,imga,xsc,ysc)
Larm_y = body_y+rotary_y(2,-19,imga,xsc,ysc)
Rarm_x = body_x+rotary_x(-3,-24,imga,xsc,ysc)
Rarm_y = body_y+rotary_y(-3,-24,imga,xsc,ysc)


shader_set_enemy(hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);

draw_sprite_ext(sprImpArm,0,Rarm_x,Rarm_y,xsc,ysc,hnda,image_blend,image_alpha)
draw_sprite_ext(sprImpLeg,0,Rleg_x,Rleg_y,xsc,ysc,lega,image_blend,image_alpha)
draw_sprite_ext(sprImpLeg,0,Lleg_x,Lleg_y,xsc,ysc,lega2,image_blend,image_alpha)
draw_sprite_ext(sprImpBody,body_index,body_x,body_y,xsc,ysc,imga,image_blend,image_alpha)
draw_sprite_ext(sprImpHead,0,head_x,head_y,xsc,ysc,imga,image_blend,image_alpha)
draw_sprite_ext(sprImpArm,0,Larm_x,Larm_y,xsc,ysc,hnda,image_blend,image_alpha)

shader_reset();

event_inherited()

