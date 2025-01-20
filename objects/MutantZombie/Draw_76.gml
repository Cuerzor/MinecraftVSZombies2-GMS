/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
event_inherited()

var ax,ay,f,imga,LLarma,LUarma,RLarma,RUarma,LLlega,LUlega,RLlega,RUlega,bodya,heada,xsc,ysc;

var body_x,body_y,imp_x,imp_y,LLarm_x,LLarm_y,LUarm_x,LUarm_y,RLarm_x,RLarm_y,RUarm_x,RUarm_y,LLleg_x,LLleg_y,LUleg_x,LUleg_y,
RLleg_x,RLleg_y,RUleg_x,RUleg_y,head_x,head_y;

ax = 210
ay = 256
xsc=1
ysc=1
f=2*(sign(xsc)==sign(ysc))-1
imga= image_angle*f
bodya = imga+body_angle*f
LUarma = bodya+LUarm_angle*f
LLarma = LUarma+LLarm_angle*f
RUarma = bodya+RUarm_angle*f
RLarma = RUarma+RLarm_angle*f
LUlega = imga+LUleg_angle*f
LLlega = LUlega+LLleg_angle*f
RUlega = imga+RUleg_angle*f
RLlega = RUlega+RLleg_angle*f

if handing_hammer hammera = LLarma+hammer_angle*f
heada = bodya+head_angle*f

body_x = ax+rotary_x(-2,-leg_height,imga,xsc,ysc)
body_y = ay+rotary_y(-2,-leg_height,imga,xsc,ysc)
basket_x = body_x+rotary_x(8,-62,bodya,xsc,ysc)
basket_y = body_y+rotary_y(8,-62,bodya,xsc,ysc)

head_x = body_x+rotary_x(19,-90,bodya,xsc,ysc)
head_y = body_y+rotary_y(19,-90,bodya,xsc,ysc)


LUarm_x = body_x+rotary_x(31,-74,bodya,xsc,ysc)
LUarm_y = body_y+rotary_y(31,-74,bodya,xsc,ysc)
LLarm_x = LUarm_x+rotary_x(0,30,LUarma,xsc,ysc)
LLarm_y = LUarm_y+rotary_y(0,30,LUarma,xsc,ysc)
RUarm_x = body_x+rotary_x(-18,-74,bodya,xsc,ysc)
RUarm_y = body_y+rotary_y(-18,-74,bodya,xsc,ysc)
RLarm_x = RUarm_x+rotary_x(0,30,RUarma,xsc,ysc)
RLarm_y = RUarm_y+rotary_y(0,30,RUarma,xsc,ysc)
if handing_hammer{
    hammer_x = LLarm_x+rotary_x(-7,33,LLarma,xsc,ysc)
    hammer_y = LLarm_y+rotary_y(-7,33,LLarma,xsc,ysc)
}

if catching_imp{
    imp_x = RLarm_x+rotary_x(6,36,RLarma,xsc,ysc)
    imp_y = RLarm_y+rotary_y(6,36,RLarma,xsc,ysc)
}else{
    imp_x = basket_x+rotary_x(9,-47-imp_height,bodya,xsc,ysc)
    imp_y = basket_y+rotary_y(9,-47-imp_height,bodya,xsc,ysc)
}

LUleg_x = ax+rotary_x(14,-leg_height,imga,xsc,ysc)
LUleg_y = ay+rotary_y(14,-leg_height,imga,xsc,ysc)
LLleg_x = LUleg_x+rotary_x(0,30,LUlega,xsc,ysc)
LLleg_y = LUleg_y+rotary_y(0,30,LUlega,xsc,ysc)
RUleg_x = ax+rotary_x(-3,-leg_height,imga,xsc,ysc)
RUleg_y = ay+rotary_y(-3,-leg_height,imga,xsc,ysc)
RLleg_x = RUleg_x+rotary_x(0,30,RUlega,xsc,ysc)
RLleg_y = RUleg_y+rotary_y(0,30,RUlega,xsc,ysc)

part_surface = sur_create(part_surface,420,300)

surface_set_target(part_surface)

draw_clear_alpha(0,c_black)

shader_set_enemy(hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);

if have_imp draw_sprite_general(sprImp,0,0,0,40,66+imp_height,imp_x,imp_y+y_offset,xsc,ysc,bodya,c_white,c_white,c_white,c_white,1)
draw_sprite_ext(sprMutantZombieBasket,0,basket_x,basket_y+y_offset,xsc,ysc,bodya,c_white,1)
draw_sprite_ext(sprMutantZombieUpperArm,0,RUarm_x,RUarm_y+y_offset,xsc,ysc,RUarma,c_white,1)
draw_sprite_ext(sprMutantZombieLowerArm,0,RLarm_x,RLarm_y+y_offset,xsc,ysc,RLarma,c_white,1)

if !swimming{
draw_sprite_ext(sprMutantZombieUpperLeg,leg_index,RUleg_x,RUleg_y+y_offset,xsc,ysc,RUlega,c_white,1)
draw_sprite_ext(sprMutantZombieLowerLeg,leg_index,RLleg_x,RLleg_y+y_offset,xsc,ysc,RLlega,c_white,1)
draw_sprite_ext(sprMutantZombieUpperLeg,leg_index,LUleg_x,LUleg_y+y_offset,xsc,ysc,LUlega,c_white,1)
draw_sprite_ext(sprMutantZombieLowerLeg,leg_index,LLleg_x,LLleg_y+y_offset,xsc,ysc,LLlega,c_white,1)
}
draw_sprite_ext(sprMutantZombieBody,body_index,body_x,body_y+y_offset,xsc,ysc,bodya,c_white,1)
draw_sprite_ext(sprMutantZombieHead,head_index,head_x,head_y+y_offset,xsc,ysc,heada,c_white,1)
draw_sprite_ext(sprMutantZombieUpperArm,arm_index,LUarm_x,LUarm_y+y_offset,xsc,ysc,LUarma,c_white,1)
draw_sprite_ext(sprMutantZombieLowerArm,0,LLarm_x,LLarm_y+y_offset,xsc,ysc,LLarma,c_white,1)
if hammer_type = 0 draw_sprite_ext(sprReinhammer,0,hammer_x,hammer_y,xsc,ysc,hammera,c_white,1)
if hammer_type = 1 draw_sprite_ext(sprZombieInHand,0,hammer_x,hammer_y,xsc,ysc,hammera,c_white,1)
if hammer_type = 2 draw_sprite_ext(sprSukimaAhead,0,hammer_x,hammer_y,xsc,ysc,hammera,c_white,1)

draw_sprite_ext(sprMutantZombieHandCover,0,LLarm_x,LLarm_y+y_offset,xsc,ysc,LLarma,c_white,1)

shader_reset();

surface_reset_target()


