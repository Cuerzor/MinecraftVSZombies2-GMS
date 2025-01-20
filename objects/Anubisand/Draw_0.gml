var ax,ay,f,imga,holea,xsc,ysc;

var body_x,head_x,OArm_x,ILArm_x,IUArm_x,OLeg_x,ILeg_x,
    body_y,head_y,OArm_y,ILArm_y,IUArm_y,OLeg_y,ILeg_y;

ax = x
ay = y
xsc=image_xscale
ysc=image_yscale
f = sign(xsc)*sign(ysc);
imga= image_angle*f
holea = imga+black_hole_angle*f

body_x = ax+rotary_x(4,-30,imga,xsc,ysc)
body_y = ay+rotary_y(4,-30,imga,xsc,ysc)
staff_x = ax+rotary_x(-29,-40,imga,xsc,ysc)
staff_y = ay+rotary_y(-29,-40,imga,xsc,ysc)-sin(float_a)*4

head_x = body_x+rotary_x(-4,-35,imga,xsc,ysc)
head_y = body_y+rotary_y(-4,-35,imga,xsc,ysc)
OArm_x = body_x+rotary_x(6,-32,imga,xsc,ysc)
OArm_y = body_y+rotary_y(6,-32,imga,xsc,ysc)
IUArm_x = body_x+rotary_x(-5,-33,imga,xsc,ysc)
IUArm_y = body_y+rotary_y(-5,-33,imga,xsc,ysc)
OLeg_x = body_x+rotary_x(4,-2,imga,xsc,ysc)
OLeg_y = body_y+rotary_y(4,-2,imga,xsc,ysc)
ILeg_x = body_x+rotary_x(0,-6,imga,xsc,ysc)
ILeg_y = body_y+rotary_y(0,-6,imga,xsc,ysc)


ILArm_x = IUArm_x+rotary_x(-9,12,imga,xsc,ysc)
ILArm_y = IUArm_y+rotary_y(-9,12,imga,xsc,ysc)

shader_set_enemy(hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);

draw_sprite_ext(sprAnubisandLeg,0,ILeg_x,ILeg_y,xsc,ysc,imga,image_blend,image_alpha)
draw_sprite_ext(sprAnubisandInnerUpperArm,0,IUArm_x,IUArm_y,xsc,ysc,imga,image_blend,image_alpha)
draw_sprite_ext(sprAnubisandLeg,0,OLeg_x,OLeg_y,xsc,ysc,imga,image_blend,image_alpha)
draw_sprite_ext(sprAnubisandBody,body_index,body_x,body_y,xsc,ysc,imga,image_blend,image_alpha)
draw_sprite_ext(sprAnubisandOuterArm,0,OArm_x,OArm_y,xsc,ysc,imga,image_blend,image_alpha)
draw_sprite_ext(sprAnubisandInnerLowerArm,0,ILArm_x,ILArm_y,xsc,ysc,imga,image_blend,image_alpha)
draw_sprite_ext(sprAnubisandHead,0,head_x,head_y,xsc,ysc,imga,image_blend,image_alpha)
draw_sprite_ext(sprAnubisandStaff,0,staff_x,staff_y,xsc,ysc,imga,image_blend,image_alpha)
draw_sprite_ext(sprAnubisandBlackHole,0,staff_x+rotary_x(0,-39,imga,xsc,ysc),staff_y+rotary_y(0,-39,imga,xsc,ysc),xsc,ysc,holea,image_blend,image_alpha*black_hole_alpha)

shader_reset();

event_inherited()