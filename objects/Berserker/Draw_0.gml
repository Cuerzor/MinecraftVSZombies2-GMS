

var f,imga,lega,hnda,lega2,xsc,ysc;

xsc=image_xscale
ysc=image_yscale
f = sign(xsc)*sign(ysc);
imga= image_angle*f
hnda= imga+hand_angle*f
lega= imga+(leg_angle)*f
lega2= imga-(leg_angle)*f

shader_set_enemy(hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);

var ax,ay;
ax=rotary_x(10,-66,imga,xsc,ysc)
ay=rotary_y(10,-66,imga,xsc,ysc)
draw_sprite_ext(sprWitherSkeletonArm,1,x+ax,y+ay,image_xscale,image_yscale,hnda,image_blend,image_alpha)
ax=rotary_x(10,-66,imga,xsc,ysc)+rotary_x(-30,0,hnda,xsc,ysc)
ay=rotary_y(10,-66,imga,xsc,ysc)+rotary_y(-30,0,hnda,xsc,ysc)
draw_sprite_ext(sprGoldenAxe,1,x+ax,y+ay,image_xscale,image_yscale,hnda+45*f,image_blend,image_alpha)
ax=rotary_x(13,-40,imga,xsc,ysc)
ay=rotary_y(13,-40,imga,xsc,ysc)
draw_sprite_ext(sprWitherSkeletonLeg,1,x+ax,y+ay,image_xscale,image_yscale,lega,image_blend,image_alpha)
ax=rotary_x(17,-36,imga,xsc,ysc)
ay=rotary_y(17,-36,imga,xsc,ysc)
draw_sprite_ext(sprWitherSkeletonLeg,1,x+ax,y+ay,image_xscale,image_yscale,lega2,image_blend,image_alpha)
ax=rotary_x(13,-33,imga,xsc,ysc)
ay=rotary_y(13,-33,imga,xsc,ysc)
draw_sprite_ext(sprWitherSkeletonBody,body_index,x+ax,y+ay,image_xscale,image_yscale,imga,image_blend,image_alpha)
ax=rotary_x(15,-68,imga,xsc,ysc)
ay=rotary_y(15,-68,imga,xsc,ysc)
draw_sprite_ext(sprBerserkerHead,1,x+ax,y+ay,image_xscale,image_yscale,imga,image_blend,image_alpha)
ax=rotary_x(14,-62,imga,xsc,ysc)
ay=rotary_y(14,-62,imga,xsc,ysc)
draw_sprite_ext(sprWitherSkeletonArm,1,x+ax,y+ay,image_xscale,image_yscale,hnda,image_blend,image_alpha)

shader_set_enemy(armor_hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);

//draw armor
switch armor_type{
    case 5:draw_sprite_ext(sprBerserkerHelmet,0,x+15*xsc,y-86*ysc,xsc,ysc,imga,armor_blend,image_alpha)
    break;
}
shader_reset();

event_inherited()