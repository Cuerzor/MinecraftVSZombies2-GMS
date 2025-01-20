#region	初始化变量
var f,imga,hnda,lega,lega2,xsc,ysc;

xsc=image_xscale
ysc=image_yscale
f = sign(xsc)*sign(ysc);
imga= image_angle*f
hnda= imga+hand_angle*f
lega= imga+leg_angle*f
lega2= imga-leg_angle*f

var rl_width = 0, ll_width = 0, robea = robe_angle;
if (f == -1)
{
	robea = 540 - robe_angle;
}
if (robea > 270)
{
	rl_width = rotary_x(51,0, robe_angle,xsc,ysc);
}
else
{
	ll_width = rotary_x(51,0, robe_angle,xsc,ysc);
}
#endregion

shader_set_enemy(hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);

var ax,ay;
ax=rotary_x(10,-66,imga,xsc,ysc)+rotary_x(-30,0,hnda,xsc,ysc)
ay=rotary_y(10,-66,imga,xsc,ysc)+rotary_y(-30,0,hnda,xsc,ysc)
draw_sprite_ext(sprShovel,0,x+ax,y+ay,xsc,ysc,hnda+45*f,image_blend,image_alpha)
ax=rotary_x(10,-70,imga,xsc,ysc)
ay=rotary_y(10,-70,imga,xsc,ysc)
draw_sprite_ext(sprWickedHermitZombieArm,0,x+ax,y+ay,xsc,ysc,hnda,image_blend,image_alpha)

#region 内部长袍
ax=x + rotary_x(-1,-71,imga,xsc,ysc)
ay=y + rotary_y(-1,-71,imga,xsc,ysc)
var ru_x = x + rotary_x(11,-71,imga,xsc,ysc),
	ru_y = y + rotary_y(11,-71,imga,xsc,ysc),
	rl_x = x + rotary_x(11 + rl_width,-25,imga,xsc,ysc),
	rl_y = y + rotary_y(11 + rl_width,-25,imga,xsc,ysc),
	ll_x = x + rotary_x(-1 + ll_width,-25,imga,xsc,ysc),
	ll_y = y + rotary_y(-1 + ll_width,-25,imga,xsc,ysc);
	
var tex = sprite_get_texture(sprWickedHermitZombieRobeSide,body_index)
draw_primitive_begin_texture(pr_trianglestrip,tex)
{
	draw_vertex_texture_color(ax,ay,0,0,image_blend,image_alpha)
	draw_vertex_texture_color(ru_x,ru_y,1,0,image_blend,image_alpha)
	draw_vertex_texture_color(ll_x,ll_y,0,1,image_blend,image_alpha)
	draw_vertex_texture_color(rl_x,rl_y,1,1,image_blend,image_alpha)
}
draw_primitive_end()
#endregion



ax=rotary_x(7,-40,imga,xsc,ysc)
ay=rotary_y(7,-40,imga,xsc,ysc)
draw_sprite_ext(sprWickedHermitZombieLeg,0,x+ax,y+ay,xsc,ysc,lega,image_blend,image_alpha)
ax=rotary_x(10,-36,imga,xsc,ysc)
ay=rotary_y(10,-36,imga,xsc,ysc)
draw_sprite_ext(sprWickedHermitZombieLeg,0,x+ax,y+ay,xsc,ysc,lega2,image_blend,image_alpha)
ax=rotary_x(8,-36,imga,xsc,ysc)
ay=rotary_y(8,-36,imga,xsc,ysc)
draw_sprite_ext(sprWickedHermitZombieBody,0,x+ax,y+ay,xsc,ysc,imga,image_blend,image_alpha)

#region 内部长袍覆盖
ax = x + rotary_x(-1,-71,imga,xsc,ysc);
ay = y + rotary_y(-1,-71,imga,xsc,ysc);
ru_x = x + rotary_x(2,-71,imga,xsc,ysc);
ru_y = y + rotary_y(2,-71,imga,xsc,ysc);
rl_x = x + rotary_x(2 + ll_width,-25,imga,xsc,ysc);
rl_y = y + rotary_y(2 + ll_width,-25,imga,xsc,ysc);
var tex = sprite_get_texture(sprWickedHermitZombieRobeUnderCover,0)
draw_primitive_begin_texture(pr_trianglestrip,tex)
{
	draw_vertex_texture_color(ax,ay,0,0,image_blend,image_alpha)
	draw_vertex_texture_color(ru_x,ru_y,1,0,image_blend,image_alpha)
	draw_vertex_texture_color(ll_x,ll_y,0,1,image_blend,image_alpha)
	draw_vertex_texture_color(rl_x,rl_y,1,1,image_blend,image_alpha)
}
draw_primitive_end()
#endregion


#region 外部长袍
ax=x + rotary_x(6,-71,imga,xsc,ysc)
ay=y + rotary_y(6,-71,imga,xsc,ysc)
var ru_x = x + rotary_x(18,-71,imga,xsc,ysc),
	ru_y = y + rotary_y(18,-71,imga,xsc,ysc),
	rl_x = x + rotary_x(18 + rl_width,-20,imga,xsc,ysc),
	rl_y = y + rotary_y(18 + rl_width,-20,imga,xsc,ysc),
	ll_x = x + rotary_x(6 + ll_width,-20,imga,xsc,ysc),
	ll_y = y + rotary_y(6 + ll_width,-20,imga,xsc,ysc);
	
var tex = sprite_get_texture(sprWickedHermitZombieRobeSide,body_index)
draw_primitive_begin_texture(pr_trianglestrip,tex)
{
	draw_vertex_texture_color(ax,ay,0,0,image_blend,image_alpha)
	draw_vertex_texture_color(ru_x,ru_y,1,0,image_blend,image_alpha)
	draw_vertex_texture_color(ll_x,ll_y,0,1,image_blend,image_alpha)
	draw_vertex_texture_color(rl_x,rl_y,1,1,image_blend,image_alpha)
}
draw_primitive_end()

ax = x + rotary_x(3,-71,imga,xsc,ysc);
ay = y + rotary_y(3,-71,imga,xsc,ysc);
ru_x = x + rotary_x(6,-71,imga,xsc,ysc);
ru_y = y + rotary_y(6,-71,imga,xsc,ysc);
rl_x = ll_x;
rl_y = ll_y;
ll_x = x + rotary_x(3 + ll_width,-20,imga,xsc,ysc);
ll_y = y + rotary_y(3 + ll_width,-20,imga,xsc,ysc);
var tex = sprite_get_texture(sprWickedHermitZombieRobeCover,0)
draw_primitive_begin_texture(pr_trianglestrip,tex)
{
	draw_vertex_texture_color(ax,ay,0,0,image_blend,image_alpha)
	draw_vertex_texture_color(ru_x,ru_y,1,0,image_blend,image_alpha)
	draw_vertex_texture_color(ll_x,ll_y,0,1,image_blend,image_alpha)
	draw_vertex_texture_color(rl_x,rl_y,1,1,image_blend,image_alpha)
}
draw_primitive_end()

#endregion

ax=rotary_x(10,-73,imga,xsc,ysc)
ay=rotary_y(10,-73,imga,xsc,ysc)
draw_sprite_ext(sprZombieHead,0,x+ax,y+ay,xsc,ysc,imga,image_blend,image_alpha)
ax=rotary_x(14,-66,imga,xsc,ysc)
ay=rotary_y(14,-66,imga,xsc,ysc)
draw_sprite_ext(sprWickedHermitZombieArm,0,x+ax,y+ay,xsc,ysc,hnda,image_blend,image_alpha)

shader_set_enemy(armor_hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);

switch armor_type{
    case 6: draw_sprite_ext(sprWickedHermitZombieHat,0,x+rotary_x(10,-96,imga,xsc,ysc),y+rotary_y(10,-96,imga,xsc,ysc),xsc,ysc,imga,armor_blend,image_alpha)
    break;
}
shader_reset();

event_inherited()