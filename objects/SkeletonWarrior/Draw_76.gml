/// @description 绘制表面
// You can write your code in this editor

// Inherit the parent event
event_inherited();

part_surface = sur_create(part_surface,256,160);

if (surface_exists(part_surface))
{
	
	shader_set_enemy(hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);
	
	var f,imga,lega,lega2,arma,xsc,ysc,i;

	xsc=image_xscale
	ysc=image_yscale
	f = sign(xsc)*sign(ysc);
	imga= image_angle*f
	lega= imga+leg_angle*f
	lega2= imga-leg_angle*f
	arma= imga+arm_angle*f
	
	var ox = 128,oy = 128;

	var inner_arm_x = ox + rotary_x(10,-66,imga,xsc,ysc),
		outer_arm_x = ox + rotary_x(14,-62,imga,xsc,ysc),
		inner_leg_x = ox + rotary_x(11,-40,imga,xsc,ysc),
		outer_leg_x = ox + rotary_x(15,-36,imga,xsc,ysc),
		body_x = ox + rotary_x(13,-33,imga,xsc,ysc),
		head_x = ox + rotary_x(13,-68,imga,xsc,ysc),
		shield_x = inner_arm_x + rotary_x(-37,0,arma,xsc,ysc),
		sickle_x = outer_arm_x + rotary_x(-33,0,arma,xsc,ysc);
	
	var inner_arm_y = oy + rotary_y(10,-66,imga,xsc,ysc),
		outer_arm_y = oy + rotary_y(14,-62,imga,xsc,ysc),
		inner_leg_y = oy + rotary_y(11,-40,imga,xsc,ysc),
		outer_leg_y = oy + rotary_y(15,-36,imga,xsc,ysc),
		body_y = oy + rotary_y(13,-33,imga,xsc,ysc),
		head_y = oy + rotary_y(15,-68,imga,xsc,ysc),
		shield_y = inner_arm_y + rotary_y(-37,0,arma,xsc,ysc),
		sickle_y = outer_arm_y + rotary_y(-33,0,arma,xsc,ysc);

	surface_set_target(part_surface)
	draw_clear_alpha(c_white,0)
	
	draw_sprite_ext(sprSkeletonArm, 0, inner_arm_x, inner_arm_y, image_xscale,image_yscale,arma,image_blend,image_alpha)
	draw_sprite_ext(sprSkeletonLeg, 0, inner_leg_x, inner_leg_y,image_xscale,image_yscale,lega,image_blend,image_alpha)
	draw_sprite_ext(sprSkeletonLeg, 0, outer_leg_x, outer_leg_y,image_xscale,image_yscale,lega2,image_blend,image_alpha)
	draw_sprite_ext(sprSkeletonBody, body_index, body_x, body_y,image_xscale,image_yscale,imga,image_blend,image_alpha)
	draw_sprite_ext(sprSkeletonHead, 0, head_x, head_y,image_xscale,image_yscale,imga,image_blend,image_alpha)

	shader_set_enemy(armor_hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);

	//draw armor
	switch armor_type{
	    case 7: 
			var armor_x = ox + rotary_x(12,-82,imga,xsc,ysc),
				armor_y = oy + rotary_y(12,-82,imga,xsc,ysc);
			draw_sprite_ext(sprSkeletonWarriorHelmet,2-(armor_health*3-1) div 300, armor_x, armor_y,xsc,ysc,imga,armor_blend,image_alpha)
			break;
	}
	shader_set_enemy(hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);

	draw_sprite_ext(sprSkeletonWarriorShield,0, shield_x, shield_y,image_xscale,image_yscale,arma,image_blend,image_alpha)
	draw_sprite_ext(sprSkeletonWarriorSickle,0, sickle_x, sickle_y,image_xscale,image_yscale,arma,image_blend,image_alpha)
	draw_sprite_ext(sprSkeletonArm,0, outer_arm_x, outer_arm_y,image_xscale,image_yscale,arma,image_blend,image_alpha)


	surface_reset_target()
	
	shader_reset();
}