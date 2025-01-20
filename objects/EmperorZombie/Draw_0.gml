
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
draw_sprite_ext(sprEmperorZombieArm,1,x+ax,y+ay,xsc,ysc,hnda,image_blend,image_alpha)
ax=rotary_x(7,-40,imga,xsc,ysc)
ay=rotary_y(7,-40,imga,xsc,ysc)
draw_sprite_ext(sprEmperorZombieLeg,1,x+ax,y+ay,xsc,ysc,lega,image_blend,image_alpha)
ax=rotary_x(10,-36,imga,xsc,ysc)
ay=rotary_y(10,-36,imga,xsc,ysc)
draw_sprite_ext(sprEmperorZombieLeg,1,x+ax,y+ay,xsc,ysc,lega2,image_blend,image_alpha)
ax=rotary_x(8,-36,imga,xsc,ysc)
ay=rotary_y(8,-36,imga,xsc,ysc)
draw_sprite_ext(sprEmperorZombieBody,body_index,x+ax,y+ay,xsc,ysc,imga,image_blend,image_alpha)


var inner_lega = real_to_angle(leg_angle),
	outer_lega = real_to_angle(-leg_angle);

var robe_left_angle = imga,
	robe_right_angle = imga,
	robe_back_angle = imga;

	if (inner_lega >= 180)
	{
		robe_left_angle = lega;
	}
	if (outer_lega >= 180)
	{
		robe_right_angle = lega2;
	}
	if (outer_lega <= 180)
	{
		robe_back_angle = lega2;
	}

var robe_front_x1 = x + rotary_x(-1,-45,imga,xsc,ysc), 
	robe_front_y1 = y + rotary_y(-1,-45,imga,xsc,ysc), 
	
	robe_front_x2 = x + rotary_x(6,-38,imga,xsc,ysc), 
	robe_front_y2 = y + rotary_y(6,-38,imga,xsc,ysc),
	
	robe_front_x3 = robe_front_x1 + rotary_x(0,28,robe_left_angle,xsc,ysc), 
	robe_front_y3 = robe_front_y1 + rotary_y(0,28,robe_left_angle,xsc,ysc), 
	
	robe_front_x4 = robe_front_x2 + rotary_x(0,28,robe_right_angle,xsc,ysc), 
	robe_front_y4 = robe_front_y2 + rotary_y(0,28,robe_right_angle,xsc,ysc),
	
	robe_front_x5 = robe_front_x2 + rotary_x(12,0,imga,xsc,ysc), 
	robe_front_y5 = robe_front_y2 + rotary_y(12,0,imga,xsc,ysc), 
	
	robe_front_x6 = robe_front_x5 + rotary_x(0,28,robe_back_angle,xsc,ysc), 
	robe_front_y6 = robe_front_y5 + rotary_y(0,28,robe_back_angle,xsc,ysc);

draw_set_color(image_blend)
draw_primitive_begin_texture(pr_trianglestrip,sprite_get_texture(sprEmperorZombieRobeFront,0))
{
	draw_vertex_texture(robe_front_x1, robe_front_y1, 0, 0);
	draw_vertex_texture(robe_front_x2, robe_front_y2, 1, 0);
	draw_vertex_texture(robe_front_x3, robe_front_y3, 0, 1);
	draw_vertex_texture(robe_front_x4, robe_front_y4, 1, 1);
}
draw_primitive_end()

draw_primitive_begin_texture(pr_trianglestrip,sprite_get_texture(sprEmperorZombieRobeSide,0))
{
	draw_vertex_texture(robe_front_x2, robe_front_y2, 0, 0);
	draw_vertex_texture(robe_front_x5, robe_front_y5, 1, 0);
	draw_vertex_texture(robe_front_x4, robe_front_y4, 0, 1);
	draw_vertex_texture(robe_front_x6, robe_front_y6, 1, 1);
}
draw_primitive_end()

draw_set_color(c_white)

ax=rotary_x(10,-73,imga,xsc,ysc)
ay=rotary_y(10,-73,imga,xsc,ysc)
draw_sprite_ext(sprEmperorZombieHead,0,x+ax,y+ay,xsc,ysc,imga,image_blend,image_alpha)
ax=rotary_x(14,-66,imga,xsc,ysc)
ay=rotary_y(14,-66,imga,xsc,ysc)
draw_sprite_ext(sprEmperorZombieArm,1,x+ax,y+ay,xsc,ysc,hnda,image_blend,image_alpha)

shader_reset();

if (mode != 0 and !dead and linked_number > 0)
{
	draw_sprite_ext(sprEmperorZombieShield,0, x, y - sprite_height / 2, 1, 1, 0, c_white, 0.5);
	draw_sprite_ext(sprEmperorZombieShieldWord,min(9, linked_number - 1), x, y - sprite_height / 2, 0.8, 0.8, 0, c_white, 1);
}



event_inherited()

