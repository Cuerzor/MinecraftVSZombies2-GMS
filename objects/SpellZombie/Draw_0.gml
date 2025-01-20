#region	初始化变量
var f,imga,hnda,lega,lega2,xsc,ysc;

xsc=image_xscale
ysc=image_yscale
f = sign(xsc)*sign(ysc);
imga= image_angle*f
hnda= imga+hand_angle*f
lega= imga+leg_angle*f
lega2= imga-leg_angle*f
#endregion

shader_set_enemy(hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);

var ax,ay;
ax=rotary_x(10,-70,imga,xsc,ysc)
ay=rotary_y(10,-70,imga,xsc,ysc)
draw_sprite_ext(sprSpellZombieArm,1,x+ax,y+ay,xsc,ysc,hnda,image_blend,image_alpha)
ax=rotary_x(7,-40,imga,xsc,ysc)
ay=rotary_y(7,-40,imga,xsc,ysc)
draw_sprite_ext(sprSpellZombieLeg,1,x+ax,y+ay,xsc,ysc,lega,image_blend,image_alpha)
ax=rotary_x(10,-36,imga,xsc,ysc)
ay=rotary_y(10,-36,imga,xsc,ysc)
draw_sprite_ext(sprSpellZombieLeg,1,x+ax,y+ay,xsc,ysc,lega2,image_blend,image_alpha)
ax=rotary_x(8,-36,imga,xsc,ysc)
ay=rotary_y(8,-36,imga,xsc,ysc)
draw_sprite_ext(sprSpellZombieBody,body_index,x+ax,y+ay,xsc,ysc,imga,image_blend,image_alpha)
ax=rotary_x(10,-73,imga,xsc,ysc)
ay=rotary_y(10,-73,imga,xsc,ysc)
draw_sprite_ext(sprSpellZombieHead,0,x+ax,y+ay,xsc,ysc,imga,image_blend,image_alpha)
ax=rotary_x(14,-66,imga,xsc,ysc)
ay=rotary_y(14,-66,imga,xsc,ysc)
draw_sprite_ext(sprSpellZombieArm,1,x+ax,y+ay,xsc,ysc,hnda,image_blend,image_alpha)

shader_reset();

event_inherited()

