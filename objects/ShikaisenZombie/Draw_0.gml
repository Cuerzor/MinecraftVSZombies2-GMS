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

var ox = x, oy = y;

#region 壶位置调整
if (instance_exists(pot))
{	
	if (pot.hold)
	{
		pot.image_angle = imga;
		pot.x = ox + rotary_x(30,-37,imga,xsc,ysc);
		pot.height = height + rotary_y(30,37,imga,xsc,ysc);
		pot.z = z;
		with(pot)
		{
			position_update(0);
		}
		with (pot)
		{
			event_perform_object(Enemy, ev_draw, 0)
		}
	}
}

#endregion



var inner_arm_x = ox + rotary_x(10,-69,imga,xsc,ysc),
	outer_arm_x = ox + rotary_x(14,-65,imga,xsc,ysc),
	inner_leg_x = ox + rotary_x(7,-40,imga,xsc,ysc),
	outer_leg_x = ox + rotary_x(10,-36,imga,xsc,ysc),
	body_x = ox + rotary_x(8,-36,imga,xsc,ysc),
	head_x = ox + rotary_x(10,-72,imga,xsc,ysc);
	
var inner_arm_y = oy + rotary_y(10,-69,imga,xsc,ysc),
	outer_arm_y = oy + rotary_y(14,-65,imga,xsc,ysc),
	inner_leg_y = oy + rotary_y(7,-40,imga,xsc,ysc),
	outer_leg_y = oy + rotary_y(10,-36,imga,xsc,ysc),
	body_y = oy + rotary_y(8,-36,imga,xsc,ysc),
	head_y = oy + rotary_y(10,-72,imga,xsc,ysc);

shader_set_enemy(hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);

draw_sprite_ext(sprShikaisenZombieArm,1, inner_arm_x, inner_arm_y, xsc,ysc,hnda,image_blend,image_alpha)
draw_sprite_ext(sprShikaisenZombieLeg,1, inner_leg_x, inner_leg_y, xsc,ysc,lega,image_blend,image_alpha)
draw_sprite_ext(sprShikaisenZombieLeg,1, outer_leg_x, outer_leg_y, xsc,ysc,lega2,image_blend,image_alpha)
draw_sprite_ext(sprShikaisenZombieBody, body_index, body_x, body_y, xsc,ysc,imga,image_blend,image_alpha)
draw_sprite_ext(sprZombieHead,0, head_x, head_y, xsc,ysc,imga,image_blend,image_alpha)
draw_sprite_ext(sprShikaisenZombieArm,1, outer_arm_x, outer_arm_y, xsc,ysc,hnda,image_blend,image_alpha)

shader_reset();

event_inherited()

