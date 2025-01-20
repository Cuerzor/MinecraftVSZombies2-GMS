if !dead{

var ax,ay,f,imga,FIlega,FOlega,HIlega,HOlega,bodya,heada,necka,xsc,ysc,taila;

var body_x,FIleg_x,FOleg_x,HIleg_x,HOleg_x,head_x,neck_x,tail_x,
    body_y,FIleg_y,FOleg_y,HIleg_y,HOleg_y,head_y,neck_y,tail_y,;

ax = x
ay = y
xsc=image_xscale
ysc=image_yscale
f = sign(xsc)*sign(ysc);
imga= image_angle*f
bodya = imga+0*f
FIlega = imga+FIleg_angle*f
FOlega = imga+FOleg_angle*f
HIlega = imga+HIleg_angle*f
HOlega = imga+HOleg_angle*f

taila = bodya+0*f
necka = bodya+neck_angle*f

heada = necka+head_angle*f

body_x = ax+rotary_x(6,-42,imga,xsc,ysc)
body_y = ay+rotary_y(6,-42,imga,xsc,ysc)
FIleg_x = ax+rotary_x(-20,-39,imga,xsc,ysc)
FIleg_y = ay+rotary_y(-20,-39,imga,xsc,ysc)
FOleg_x = ax+rotary_x(-12,-31,imga,xsc,ysc)
FOleg_y = ay+rotary_y(-12,-31,imga,xsc,ysc)
HIleg_x = ax+rotary_x(23,-42,imga,xsc,ysc)
HIleg_y = ay+rotary_y(23,-42,imga,xsc,ysc)
HOleg_x = ax+rotary_x(34,-32,imga,xsc,ysc)
HOleg_y = ay+rotary_y(34,-32,imga,xsc,ysc)

tail_x = body_x+rotary_x(23,-7,bodya,xsc,ysc)
tail_y = body_y+rotary_y(23,-7,bodya,xsc,ysc)
neck_x = body_x+rotary_x(-17,-8,bodya,xsc,ysc)
neck_y = body_y+rotary_y(-17,-8,bodya,xsc,ysc)

head_x = neck_x+rotary_x(0,-26,necka,xsc,ysc)
head_y = neck_y+rotary_y(0,-26,necka,xsc,ysc)

shader_set_enemy(hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);

draw_sprite_ext(sprSkeletonHorseHindInnerLeg,0,HIleg_x,HIleg_y,xsc,ysc,HIlega,image_blend,image_alpha)
draw_sprite_ext(sprSkeletonHorseForeLeg,0,FIleg_x,FIleg_y,xsc,ysc,FIlega,image_blend,image_alpha)
draw_sprite_ext(sprSkeletonHorseTail,0,tail_x,tail_y,xsc,ysc,taila,image_blend,image_alpha)
draw_sprite_ext(sprSkeletonHorseForeLeg,0,FOleg_x,FOleg_y,xsc,ysc,FOlega,image_blend,image_alpha)
draw_sprite_ext(sprSkeletonHorseBody,body_index,body_x,body_y,xsc,ysc,bodya,image_blend,image_alpha)
draw_sprite_ext(sprSkeletonHorseHindOuterLeg,0,HOleg_x,HOleg_y,xsc,ysc,HOlega,image_blend,image_alpha)

shader_reset();

with owner{
	if riding event_user(1)
}
shader_set_enemy(hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);

draw_sprite_ext(sprSkeletonHorseNeck,0,neck_x,neck_y,xsc,ysc,necka,image_blend,image_alpha)
draw_sprite_ext(sprSkeletonHorseHead,0,head_x,head_y,xsc,ysc,heada,image_blend,image_alpha)

shader_reset();
with owner{
	if riding event_user(2)
}
}
else 
{
	shader_set_enemy(hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);
	draw_self()
	shader_reset();
}
event_inherited()

