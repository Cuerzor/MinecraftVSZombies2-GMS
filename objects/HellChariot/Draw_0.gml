var ax,ay,f,imga,wheela,xsc,ysc;

var chassis_x,furnace_x,baffle_x,small_wheel_x,wheel_x,coffin_x,engine_x,head_x,axis_x,tail_x,
    chassis_y,furnace_y,baffle_y,small_wheel_y,wheel_y,coffin_y,engine_y,head_y,axis_y,tail_y;

ax = x+shake_x
ay = y+shake_y+float_y
xsc=image_xscale
ysc=image_yscale
f = sign(xsc)*sign(ysc);
imga= image_angle*f

wheela = imga+wheel_angle*f

chassis_x = ax+rotary_x(-3,-22,imga,xsc,ysc)
chassis_y = ay+rotary_y(-3,-22,imga,xsc,ysc)
furnace_x = ax+rotary_x(-46,-27,imga,xsc,ysc)
furnace_y = ay+rotary_y(-46,-27,imga,xsc,ysc)
baffle_x = ax+rotary_x(-55,-37,imga,xsc,ysc)
baffle_y = ay+rotary_y(-55,-37,imga,xsc,ysc)
coffin_x = ax+rotary_x(42,-26,imga,xsc,ysc)
coffin_y = ay+rotary_y(42,-26,imga,xsc,ysc)
engine_x = ax+rotary_x(-38,-14,imga,xsc,ysc)
engine_y = ay+rotary_y(-38,-14,imga,xsc,ysc)
wheel_x = ax+rotary_x(-17,-12,imga,xsc,ysc)
wheel_y = ay+rotary_y(-17,-12,imga,xsc,ysc)
axis_x = ax+rotary_x(38,-12,imga,xsc,ysc)+rotary_x(7,0,wheela,xsc,ysc)
axis_y = ay+rotary_y(38,-12,imga,xsc,ysc)+rotary_y(7,0,wheela,xsc,ysc)
small_wheel_x = ax+rotary_x(-50,-9,imga,xsc,ysc)
small_wheel_y = ay+rotary_y(-50,-9,imga,xsc,ysc)

//head_x = neck_x+rotary_x(0,-26,necka,xsc,ysc)
//head_y = neck_y+rotary_y(0,-26,necka,xsc,ysc)

shader_set_enemy(hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);

draw_sprite_ext(sprHellChariotChassis,damage_index,chassis_x,chassis_y,xsc,ysc,imga,image_blend,image_alpha)

var ox,oy,sx,sy;
ox = ax+rotary_x(-12,-2,imga,xsc,ysc)
oy = ay+rotary_y(-12,-2,imga,xsc,ysc)
sx=rotary_x(10,-66,imga,xsc,ysc)
sy=rotary_y(10,-66,imga,xsc,ysc)
draw_sprite_ext(sprWitherSkeletonArm,0,ox+sx,oy+sy,image_xscale,image_yscale,imga,image_blend,image_alpha)
sx=rotary_x(13,-40,imga,xsc,ysc)
sy=rotary_y(13,-40,imga,xsc,ysc)
draw_sprite_ext(sprWitherSkeletonLeg,0,ox+sx,oy+sy,image_xscale,image_yscale,imga-105*f,image_blend,image_alpha)

draw_sprite_ext(sprHellChariotFurnace,damage_index,furnace_x,furnace_y,xsc,ysc,imga,image_blend,image_alpha)
draw_sprite_ext(sprHellChariotBaffle,damage_index,baffle_x,baffle_y,xsc,ysc,imga,image_blend,image_alpha)
draw_sprite_ext(sprHellChariotCoffin,damage_index,coffin_x,coffin_y,xsc,ysc,imga,image_blend,image_alpha)
for (var i = 0;i<4;i++){
	if i == 0 or i == 3{
		draw_sprite_ext(sprHellChariotNormalWheel,1,wheel_x+rotary_x(-2+i*27,-2,imga,xsc,ysc),wheel_y+rotary_y(-2+i*27,-2,imga,xsc,ysc),xsc,ysc,wheela,image_blend,image_alpha)
		draw_sprite_ext(sprHellChariotNormalWheel,0,wheel_x+rotary_x(i*27,0,imga,xsc,ysc),wheel_y+rotary_y(i*27,0,imga,xsc,ysc),xsc,ysc,wheela,image_blend,image_alpha)
	}else{
		draw_sprite_ext(sprHellChariotLargeWheel,1,wheel_x+rotary_x(-2+i*27,-2,imga,xsc,ysc),wheel_y+rotary_y(-2+i*27,-2,imga,xsc,ysc),xsc,ysc,wheela,image_blend,image_alpha)
		draw_sprite_ext(sprHellChariotLargeWheel,0,wheel_x+rotary_x(i*27,0,imga,xsc,ysc),wheel_y+rotary_y(i*27,0,imga,xsc,ysc),xsc,ysc,wheela,image_blend,image_alpha)
	}
}
draw_sprite_ext(sprHellChariotAxis,0,axis_x,axis_y,xsc,ysc,imga,image_blend,image_alpha)
draw_sprite_ext(sprHellChariotEngine,0,engine_x,engine_y,xsc,ysc,imga,image_blend,image_alpha)
draw_sprite_ext(sprHellChariotSmallWheel,0,small_wheel_x+rotary_x(-2,-2,imga,xsc,ysc),small_wheel_y+rotary_y(-2,-2,imga,xsc,ysc),xsc,ysc,wheela,image_blend,image_alpha)
draw_sprite_ext(sprHellChariotSmallWheel,0,small_wheel_x,small_wheel_y,xsc,ysc,wheela,image_blend,image_alpha)


sx=rotary_x(17,-36,imga,xsc,ysc)
sy=rotary_y(17,-36,imga,xsc,ysc)
draw_sprite_ext(sprWitherSkeletonLeg,0,ox+sx,oy+sy,image_xscale,image_yscale,imga-75*f,image_blend,image_alpha)
sx=rotary_x(13,-33,imga,xsc,ysc)
sy=rotary_y(13,-33,imga,xsc,ysc)
draw_sprite_ext(sprWitherSkeletonBody,0,ox+sx,oy+sy,image_xscale,image_yscale,imga,image_blend,image_alpha)
sx=rotary_x(15,-68,imga,xsc,ysc)
sy=rotary_y(15,-68,imga,xsc,ysc)
draw_sprite_ext(sprHellChariotDriverHead,0,ox+sx,oy+sy,image_xscale,image_yscale,imga,image_blend,image_alpha)
sx=rotary_x(14,-62,imga,xsc,ysc)
sy=rotary_y(14,-62,imga,xsc,ysc)
draw_sprite_ext(sprWitherSkeletonArm,0,ox+sx,oy+sy,image_xscale,image_yscale,imga,image_blend,image_alpha)

shader_reset();

event_inherited()

