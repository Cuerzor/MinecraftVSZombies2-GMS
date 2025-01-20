/// @description 
var f= sign(image_xscale) * sign(image_yscale),
	imga = image_angle*f,
	
	ox = x,
	oy = y,
	xsc = image_xscale,
	ysc = image_yscale,
	clr = image_blend,
	alp = image_alpha;
	
var butt_a = imga + butt_angle * f,
	waist_a = butt_a + waist_angle * f,
	chest_a = waist_a + chest_angle * f,
	neck_a = chest_a + neck_angle * f,
	head_a = neck_a + head_angle * f,
	jaws_a = head_a + jaws_angle * f,
	ouarm_a = chest_a + outer_upper_arm_angle * f,
	olarm_a = ouarm_a + outer_lower_arm_angle * f,
	iuarm_a = chest_a + inner_upper_arm_angle * f,
	ilarm_a = iuarm_a + inner_lower_arm_angle * f,
	ouarm_ysc = ysc * outer_upper_arm_yscale,
	iuarm_ysc = ysc * inner_upper_arm_yscale;
	
var	butt_x = ox + rotary_x(134, 127, imga, xsc, ysc),
	waist_x = butt_x + rotary_x(-24, -59, butt_a, xsc, ysc),
	chest_x = waist_x + rotary_x(-24, -46, waist_a, xsc, ysc),
	neck_x = chest_x + rotary_x(-114, -60, chest_a, xsc, ysc),
	head_x = neck_x + rotary_x(-17, -34, neck_a, xsc, ysc),
	jaws_x = head_x + rotary_x(-22, 6, jaws_a, xsc, ysc),
	mouth_x = head_x + rotary_x(-42, -6, head_a, xsc, ysc),
	ouarm_x = chest_x + rotary_x(-81, -10, chest_a, xsc, ysc),
	olarm_x = ouarm_x + rotary_x(-17, 135, ouarm_a, xsc, ouarm_ysc),
	ohand_x = olarm_x + rotary_x(-116, -3, olarm_a, xsc, ouarm_ysc),
	iuarm_x = chest_x + rotary_x(-121, -44, chest_a, xsc, ysc),
	ilarm_x = iuarm_x + rotary_x(-14, 110, iuarm_a, xsc, iuarm_ysc),
	ihand_x = ilarm_x + rotary_x(-94, -3, ilarm_a, xsc, iuarm_ysc);
	
var	butt_y = oy + rotary_y(134, 127, imga, xsc, ysc),
	waist_y = butt_y + rotary_y(-24, -59, butt_a, xsc, ysc),
	chest_y = waist_y + rotary_y(-24, -46, waist_a, xsc, ysc),
	neck_y = chest_y + rotary_y(-114, -60, chest_a, xsc, ysc),
	head_y = neck_y + rotary_y(-17, -34, neck_a, xsc, ysc),
	mouth_y = head_y + rotary_y(-42, -6, head_a, xsc, ysc),
	jaws_y = head_y + rotary_y(-22, 6, jaws_a, xsc, ysc),
	ouarm_y = chest_y + rotary_y(-81, -10, chest_a, xsc, ysc),
	olarm_y = ouarm_y + rotary_y(-17, 135, ouarm_a, xsc, ouarm_ysc),
	ohand_y = olarm_y + rotary_y(-116, -3, olarm_a, xsc, ouarm_ysc),
	iuarm_y = chest_y + rotary_y(-121, -44, chest_a, xsc, ysc),
	ilarm_y = iuarm_y + rotary_y(-14, 110, iuarm_a, xsc, iuarm_ysc),
	ihand_y = ilarm_y + rotary_y(-94, -3, ilarm_a, xsc, iuarm_ysc);
	
shader_set_enemy(hurt_alpha, 0, frozen_alpha, charm_alpha);
gpu_set_tex_filter(false);

if (!cell_form)
{
	draw_sprite_ext(sprGiantInnerUpperArm, 0, iuarm_x, iuarm_y, xsc, ysc * inner_upper_arm_yscale, iuarm_a, clr, alp);
	draw_sprite_ext(sprGiantInnerLowerArm, 0, ilarm_x, ilarm_y, xsc, ysc, ilarm_a, clr, alp);
	draw_sprite_ext(sprGiantInnerHand, 0, ihand_x, ihand_y, xsc, ysc, ilarm_a, clr, alp);

	draw_sprite_ext(sprGiantButtocks, 0, butt_x, butt_y, xsc, ysc, butt_a, clr, alp);
	draw_sprite_ext(sprGiantWaist, 0, waist_x, waist_y, xsc, ysc, waist_a, clr, alp);
	draw_sprite_ext(sprGiantChest, 0, chest_x, chest_y, xsc, ysc, chest_a, clr, alp);
	draw_sprite_ext(sprGiantNeck, 0, neck_x, neck_y, xsc, ysc, neck_a, clr, alp);
	draw_sprite_ext(sprGiantMouth, 0, mouth_x, mouth_y, xsc, ysc, head_a, clr, alp);
	draw_sprite_ext(sprGiantJaws, 0, jaws_x, jaws_y, xsc, ysc, jaws_a, clr, alp);
	draw_sprite_ext(sprGiantHead, 0, head_x, head_y, xsc, ysc, head_a, clr, alp);

	draw_sprite_ext(sprGiantOuterUpperArm, 0, ouarm_x, ouarm_y, xsc, ysc * outer_upper_arm_yscale, ouarm_a, clr, alp);
	draw_sprite_ext(sprGiantOuterLowerArm, 0, olarm_x, olarm_y, xsc, ysc, olarm_a, clr, alp);
	draw_sprite_ext(sprGiantOuterHand, 0, ohand_x, ohand_y, xsc, ysc, olarm_a, clr, alp);
}
else
{
	draw_sprite_ext(sprGiantCellOrganelle, 0, x, y, xsc, ysc, imga + organello_angle, clr, alp);
	draw_sprite_ext(sprGiantCellEyeball, 0, x, y, xsc, ysc, imga, clr, alp);
	var dis = min(4, point_distance(x, y, mouse_x, mouse_y) / 200),
		dir = point_direction(x, y, mouse_x, mouse_y);
	draw_sprite_ext(sprGiantCellPupil, 0, x + lengthdir_x(dis, dir), y + lengthdir_y(dis, dir), xsc, ysc, imga, clr, alp);
	draw_sprite_ext(sprGiantCellCytoplasm, 0, x, y, xsc, ysc, imga, clr, alp);
}

gpu_set_tex_filter(global.Texfilter);
shader_reset();